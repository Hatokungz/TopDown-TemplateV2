using System;
using System.Collections.Generic;
using System.Linq;
using System.Reflection;
using UnityEngine;

public class AnimationController : BaseBehaviour
{

    // =============== Constants ===============
    const float MAXIMUM_ANIMATION_SPEED = 3f;
    const float MINIMUM_ANIMATION_SPEED = 0.75f;
    const float BASE_ANIMATION_SPEED = 1f;
    const string OUTLINE_MATERIAL_PATH = "Materials/Outline";
    private readonly string[] nameList = {
        "idle", "walk", "run", "hurt", "death", "block", "jump", "attack"
    };
    private readonly AnimationState[] flipableAnimations = {
        AnimationState.Idle, AnimationState.Walk, AnimationState.Run, AnimationState.Jump
    };
    private readonly AnimationState[] oneshotAnimations = {
        AnimationState.Hurt, AnimationState.Death, AnimationState.Block, AnimationState.Attack
    };
    private readonly AnimationState[] loopableAnimations ={
        AnimationState.Idle, AnimationState.Walk, AnimationState.Run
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

    private bool IsFlipableAnimation => flipableAnimations.Contains(StateFromHash);
    private bool IsOneShotAnimation => oneshotAnimations.Contains(StateFromHash);
    private bool IsLoopableAnimation => loopableAnimations.Contains(StateFromHash);

    private bool IsPlayingOneShot => IsOneShotAnimation && !IsAnimationFinished;
    private AnimationState StateFromHash => stateHashMap[currentAnimationHash];
    private AnimatorStateInfo StateInfo => anim.GetCurrentAnimatorStateInfo(0);
    private bool IsCurrentAnimation => StateInfo.shortNameHash == currentAnimationHash;
    private bool IsAnimationFinished => IsCurrentAnimation && StateInfo.normalizedTime >= 1;
    private bool HasVariantAnimations(StateConfig stateConfig) => stateConfig.variantCount >= 1;

    private bool CanTriggerEvent => !triggeredEvent;

    public AnimationState CurrentAnimationState => currentAnimationState;
    public AnimationState PreviousAnimationState => previousAnimtionState;
    public event Action<AnimationState> OnAnimationEnd;



    // =============== Unity lifecycle methods ===============
    private void Awake()
    {
        RegisterRequireComponent();
        RegisterOptionalComponent();
        InitialAnimationState();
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

    private void InitialAnimationState()
    {

        foreach (AnimationState state in Enum.GetValues(typeof(AnimationState)))
        {

            if (stateConfigMap.TryGetValue(state, out StateConfig _))
                continue;

            StateConfig stateConfig = InitialStateConfig(state);

            stateConfigMap.Add(state, stateConfig);

            InitialStartHashAnimation(stateConfig.hashName);

            InitialStateHashMap(state, stateConfig);

        }

    }

    private StateConfig InitialStateConfig(AnimationState state)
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
            variantCount = variantCount
        };
    }

    private void InitialStateHashMap(AnimationState state, StateConfig stateConfig)
    {

        string stringName = stateConfig.name;
        int hashName = stateConfig.hashName;
        int variantCount = stateConfig.variantCount;

        bool HasVariantAnimations = variantCount > 0;
        if (HasVariantAnimations)
        {
            for (int i = 0; i < variantCount; i++)
            {

                string variantName = $"{stringName}_{i + 1}";

                int variantHash = Animator.StringToHash(variantName);

                if (!anim.HasState(0, variantHash))
                {
                    Debug.LogWarning($"Unable to find '{variantName}' in animator.");
                    continue;
                }

                if (!stateHashMap.TryGetValue(variantHash, out AnimationState _))
                    stateHashMap.Add(variantHash, state);

                InitialStartHashAnimation(variantHash);

            }
        }
        else
        {

            if (stateHashMap.TryGetValue(hashName, out AnimationState _))
                return;

            if (!anim.HasState(0, hashName))
            {
                Debug.LogWarning($"Unable to find '{hashName}' in animator.");
                return;
            }

            stateHashMap.Add(hashName, state);

        }

    }

    private void InitialStartHashAnimation(int newHash)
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

        if (attack != null)
        {
            attack.OnAttack += HandleOnAttackEvent;
        }

    }

    private void UnsubscribeEvents()
    {
        AttackController attack = root.GetComponent<AttackController>();

        if (attack != null)
        {
            attack.OnAttack -= HandleOnAttackEvent;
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

    private bool ChangeCurrentAnimation(AnimationState state)
    {

        if (CurrentAnimationState == state)
            return false;

        if (!stateConfigMap.TryGetValue(state, out StateConfig stateConfig))
            return false;

        int stateHash = GetStateAnimation(stateConfig);

        anim.Play(stateHash, 0, 0f);

        lastCompletedLoop = 0f;
        triggeredEvent = false;

        currentAnimationHash = stateHash;
        previousAnimtionState = CurrentAnimationState;
        currentAnimationState = state;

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

    private void HandleOnAttackEvent()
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

}
