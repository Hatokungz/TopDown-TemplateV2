using System;
using Newtonsoft.Json;
using System.Collections.Generic;
using System.Reflection;
using UnityEngine;

public class AnimationController : BaseBehaviour
{

    // =============== Constants ===============
    const float MAXIMUM_ANIMATION_SPEED = 1.75f;
    const float MINIMUM_ANIMATION_SPEED = 0.75f;
    const float BASE_ANIMATION_SPEED = 1f;
    const string OUTLINE_MATERIAL_PATH = "Materials/Outline";
    const string STATE_CONFIG_PATH = "animation_state_config";
    private readonly string[] nameList = {
        "idle", "walk", "run", "hurt", "death", "block", "jump", "attack","special"
    };



    // =============== Components ===============
    private Animator anim;
    private SpriteRenderer spr;
    private MovementComponent movement;
    private BaseBehaviour root;



    // =============== Serialized fields ===============
#pragma warning disable CS0414
    [Header("Animation Settings")]
    [SerializeField][Min(0)] private int idleVariantCount = 0;
    [SerializeField][Min(0)] private int walkVariantCount = 0;
    [SerializeField][Min(0)] private int runVariantCount = 0;
    [SerializeField][Min(0)] private int hurtVariantCount = 0;
    [SerializeField][Min(0)] private int deathVariantCount = 0;
    [SerializeField][Min(0)] private int blockVariantCount = 0;
    [SerializeField][Min(0)] private int jumpVariantCount = 0;
    [SerializeField][Min(0)] private int attackVariantCount = 0;
    [SerializeField][Min(0)] private int specialVariantCount = 0;
#pragma warning disable CS0414



    // =============== Private fields ===============
    private Dictionary<AnimationState, StateConfig> stateConfigMap = new();
    private Dictionary<int, AnimationState> stateHashMap = new();
    private AnimationState currentAnimationState = new();
    private AnimationState previousAnimtionState = new();
    private int previousX = 1;
    private int currentAnimationHash;
    private bool triggeredEvent;
    private float lastCompletedLoop;
    private Material outline;
    private Material preservedMaterial;



    // =============== Properties ===============
    private bool ShouldFlip =>
        previousX != movement.CurrentNormalizedVelocityIntX &&
        movement.CurrentNormalizedVelocityIntX != 0;
    private void FlipAnimation() => root.transform.rotation *= new Quaternion(0f, -180f, 0f, 0f);
    private int CurrentStatePriority => stateConfigMap[StateFromHash].priority;
    private bool IsFlipableAnimation => stateConfigMap[StateFromHash].flippable;
    private bool IsOneShotAnimation => stateConfigMap[StateFromHash].playbackMode == PlaybackMode.Once;
    private bool IsLoopableAnimation => stateConfigMap[StateFromHash].playbackMode == PlaybackMode.Loop;
    private bool IsPlayingOneShot => IsOneShotAnimation && !IsAnimationFinished;
    private bool IsCurrentAnimation => StateInfo.shortNameHash == currentAnimationHash;
    private bool IsAnimationFinished => IsCurrentAnimation && StateInfo.normalizedTime >= 0.95f;
    private bool CanBeInterrupted => stateConfigMap[StateFromHash].canBeInterrupted;
    private bool CanTriggerEvent => !triggeredEvent;
    private bool HasVariantAnimations(StateConfig stateConfig) => stateConfig.variantCount >= 1;
    private AnimationState StateFromHash => stateHashMap[currentAnimationHash];
    private AnimatorStateInfo StateInfo => anim.GetCurrentAnimatorStateInfo(0);

    public AnimationState CurrentAnimationState => currentAnimationState;
    public AnimationState PreviousAnimationState => previousAnimtionState;
    public event Action<AnimationState> OnAnimationEnd;




    // =============== Unity lifecycle methods ===============
    private void Awake()
    {
        RegisterRequireComponent();
        RegisterOptionalComponent();
        InitializeAnimationState();
        ApplyOutline();
    }

    private void Update()
    {
        HandleFlipAnimation();
        CalculateAnimationSpeed();
        HandleAnimationEndEvent();
        HandleCyclingAnimation();
    }

    private void OnEnable() => SubscribeEvents();

    private void OnDisable() => UnsubscribeEvents();



    // =============== Public methods ===============
    //



    // =============== Private methods ===============

    private void ApplyOutline()
    {
        if (spr == null || !root.TryGetComponentInChildren<PlayerInputController>(out _))
            return;

        outline ??= Resources.Load<Material>(OUTLINE_MATERIAL_PATH);

        if (outline == null)
        {
            Debug.LogError($"Could not load material at Resources/{OUTLINE_MATERIAL_PATH}", this);
            return;
        }

        preservedMaterial = spr.sharedMaterial;
        spr.sharedMaterial = outline;
    }

    private void InitializeAnimationState()
    {

        Dictionary<string, LoadedStateConfig> loadedFile = LoadStateConfigFile() ?? throw new NullReferenceException();

        foreach (AnimationState state in Enum.GetValues(typeof(AnimationState)))
        {

            if (stateConfigMap.TryGetValue(state, out StateConfig _))
                continue;

            string stateName = nameList[(int)state];

            StateConfig stateConfig = InitializeStateConfig(state, loadedFile[stateName]);

            stateConfigMap.Add(state, stateConfig);

            RegisterAnimationStateHashes(state, stateConfig);

        }

    }

    private StateConfig InitializeStateConfig(AnimationState state, LoadedStateConfig loadedConfig)
    {
        string stringName = nameList[(int)state];

        FieldInfo field = GetType().GetField(
                $"{stringName}VariantCount",
                BindingFlags.NonPublic | BindingFlags.Instance);

        if (field == null || field.FieldType != typeof(int))
            throw new InvalidOperationException($"Missing int field: {stringName}VariantCount");

        int hashName = Animator.StringToHash(stringName);
        int variantCount = (int)field.GetValue(this);

        return new StateConfig
        {
            name = stringName,
            hashName = hashName,
            variantCount = variantCount,
            priority = loadedConfig.priority,
            flippable = loadedConfig.flippable,
            playbackMode = loadedConfig.playbackMode,
            canBeInterrupted = loadedConfig.canBeInterrupted
        };
    }

    private Dictionary<string, LoadedStateConfig> LoadStateConfigFile()
    {

        TextAsset file = Resources.Load<TextAsset>(STATE_CONFIG_PATH);

        if (file == null)
        {
            Debug.LogError($"Unable to load file from '{STATE_CONFIG_PATH}'.", this);
            return null;
        }

        Dictionary<string, LoadedStateConfig> loadedStateConfig =
            JsonConvert.DeserializeObject<Dictionary<string, LoadedStateConfig>>(file.text);

        if (loadedStateConfig == null)
        {
            Debug.LogError($"Unable to parse Json file '{STATE_CONFIG_PATH}'.", this);
        }

        return loadedStateConfig ?? null;

    }

    private void RegisterAnimationStateHashes(AnimationState state, StateConfig stateConfig)
    {

        bool HasVariantAnimations = stateConfig.variantCount > 0;
        if (HasVariantAnimations)
        {
            for (int i = 0; i < stateConfig.variantCount; i++)
            {

                string variantName = $"{stateConfig.name}_{i + 1}";

                int variantHash = Animator.StringToHash(variantName);

                if (TryRegisterAnimationState(variantHash, state))
                    TryInitializeAnimationHash(variantHash);

            }
        }
        else
        {
            if (TryRegisterAnimationState(stateConfig.hashName, state))
                TryInitializeAnimationHash(stateConfig.hashName);
        }

    }

    private bool TryRegisterAnimationState(int hash, AnimationState state)
    {
        if (stateHashMap.ContainsKey(hash))
            return false;

        if (!anim.HasState(0, hash))
        {
            Debug.LogWarning($"Unable to find animation '{hash}' in {state} state.", this);
            return false;
        }

        stateHashMap.Add(hash, state);
        return true;

    }

    private void TryInitializeAnimationHash(int newHash)
    {
        if (anim.HasState(0, currentAnimationHash))
            return;

        if (!anim.HasState(0, newHash))
            return;

        currentAnimationHash = newHash;
    }

    private void RegisterRequireComponent()
    {

        anim = GetRequiredComponent<Animator>();

        spr = GetRequiredComponent<SpriteRenderer>();

        root = GetEntityRoot().GetRequiredComponent<BaseBehaviour>();

    }

    private void RegisterOptionalComponent()
    {

        movement = root.GetOptionalComponent<MovementComponent>();

    }

    private void SubscribeEvents()
    {
        AttackController attack = root.GetComponent<AttackController>();
        HealthComponent health = root.GetComponent<HealthComponent>();

        if (attack != null)
        {
            attack.OnAttack += HandleOnAttack;
        }
        if (health != null)
        {
            health.OnDeath += HandleOnDeath;
            health.OnDamageRecived += HandleOnDamageRecived;
        }

    }

    private void UnsubscribeEvents()
    {
        AttackController attack = root.GetComponent<AttackController>();
        HealthComponent health = root.GetComponent<HealthComponent>();

        if (attack != null)
        {
            attack.OnAttack -= HandleOnAttack;
        }
        if (health != null)
        {
            health.OnDeath -= HandleOnDeath;
            health.OnDamageRecived -= HandleOnDamageRecived;
        }

    }
    private void HandleCyclingAnimation()
    {

        if (IsPlayingOneShot)
            return;

        if (movement != null)
        {
            if (movement.IsMoving)
            {
                if (movement.IsWalking)
                {
                    ChangeCurrentAnimation(AnimationState.Walk);
                    return;
                }
                else
                {
                    ChangeCurrentAnimation(AnimationState.Run);
                    return;
                }
            }
        }

        ChangeCurrentAnimation(AnimationState.Idle);

    }

    private bool ChangeCurrentAnimation(AnimationState nextState)
    {

        if (CurrentAnimationState == nextState)
            return false;

        if (!stateConfigMap.TryGetValue(nextState, out StateConfig nextStateConfig))
            return false;

        if (nextStateConfig.priority < CurrentStatePriority)
        {
            if (!CanBeInterrupted && !IsAnimationFinished)
                return false;
        }

        int nextStateHash = GetStateAnimation(nextStateConfig);

        if (!anim.HasState(0, nextStateHash))
        {
            Debug.LogWarning(
                $"Entity {root.GetEntity().Name} doesn't any have animation for {nextState} state. '{nextStateHash}'.",
                this
            );
            return false;
        }

        anim.Play(nextStateHash, 0, 0f);

        lastCompletedLoop = 0f;
        triggeredEvent = false;

        currentAnimationHash = nextStateHash;
        previousAnimtionState = CurrentAnimationState;
        currentAnimationState = nextState;

        return true;

    }

    private int GetStateAnimation(StateConfig stateConfig)
    {

        if (HasVariantAnimations(stateConfig))
            return GetVariantAnimation(stateConfig);

        return stateConfig.hashName;

    }

    private int GetVariantAnimation(StateConfig stateConfig)
    {

        int variantRandomNumber = UnityEngine.Random.Range(1, stateConfig.variantCount + 1);

        static int GetVariantHashName(string stringName, int variantCount)
        {
            return Animator.StringToHash($"{stringName}_{variantCount}");
        }

        return GetVariantHashName(stateConfig.name, variantRandomNumber);

    }

    private void HandleFlipAnimation()
    {

        if (movement == null || !IsFlipableAnimation)
            return;

        if (!ShouldFlip)
            return;

        FlipAnimation();

        previousX = movement.CurrentNormalizedVelocityIntX;

    }

    private void HandleOnAttack()
    {

        ChangeCurrentAnimation(AnimationState.Attack);

    }

    private void HandleAnimationEndEvent()
    {

        AnimatorStateInfo stateInfo = StateInfo;

        if (!HasAnimationFinished(stateInfo))
            return;

        if (!CanTriggerEvent)
            return;

        TriggerAnimationEndEvent();

    }

    private bool HasAnimationFinished(AnimatorStateInfo stateInfo)
    {

        if (IsLoopableAnimation)
            return HasCompletedNewLoop(stateInfo);

        if (!IsAnimationFinished)
        {

            return false;

        }

        return true;

    }

    private bool HasCompletedNewLoop(AnimatorStateInfo stateInfo)
    {

        int completedLoops = Mathf.FloorToInt(stateInfo.normalizedTime);

        bool CompletedLoop = completedLoops > lastCompletedLoop;
        if (!CompletedLoop)
        {

            return false;

        }

        lastCompletedLoop = completedLoops;
        triggeredEvent = false;
        return true;

    }

    private void TriggerAnimationEndEvent()
    {

        if (OnAnimationEnd == null)
            return;

        OnAnimationEnd.Invoke(CurrentAnimationState);
        triggeredEvent = true;

    }

    private void CalculateAnimationSpeed()
    {
        if (movement == null)
            return;

        if (CurrentAnimationState == AnimationState.Attack)
        {
            anim.speed = BASE_ANIMATION_SPEED;
            return;
        }

        float animationSpeed;
        float baseSpeed = movement.BaseInitialSpeed;
        float maximumSpeed = movement.MaximunSpeedPosible;
        float currentSpeed = movement.CurrentSpeed;

        if (currentSpeed <= baseSpeed)
        {
            animationSpeed = Mathf.Lerp(MINIMUM_ANIMATION_SPEED, 1f, currentSpeed / baseSpeed);
        }
        else
        {
            animationSpeed = Mathf.Lerp(1f, MAXIMUM_ANIMATION_SPEED, (currentSpeed - baseSpeed) / (maximumSpeed - baseSpeed));
        }

        anim.speed = animationSpeed;
    }

    private void HandleOnDeath()
    {
        ChangeCurrentAnimation(AnimationState.Death);

    }

    private void HandleOnDamageRecived()
    {
        ChangeCurrentAnimation(AnimationState.Hurt);
    }

}
