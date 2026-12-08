using System;
using System.Collections.Generic;
using Game.Constants;
using UnityEngine;

public class MovementComponent : BaseBehaviour
{

    const float MAXIMUM_SPEED_POSSIBLE = 6f;
    const float MINIMUM_SPEED_POSSIBLE = 0f;
    const float BASE_MOVE_SPEED = 2f;
    const float FLAT_STAT_DIVISOR = 100f;



    private EffectManager effectManager;


    [Header("Movement Setting")]
    [SerializeField] private float baseSpeed = BASE_MOVE_SPEED;


    private bool triggeredStartMoving;
    private bool triggeredEndMoving;
    private bool toggledWalk;
    private bool toggledSprint;
    private float accelerationRate = 4f;
    private float decelerationRate = 24f;
    private float currentSpeed;
    private float targetSpeed;
    private float speedChangeVelocity;
    private Vector2 movementInput;
    private Vector2 targetVelocity;



    // Properties
    private void HandleDeath() => CanMove = false;
    private void HandleRevive() => CanMove = true;
    private bool IsTurning => Vector2.Dot(CurrentVelocity, targetVelocity) < 0f;

    public int CurrentVelocityIntX => Mathf.RoundToInt(CurrentVelocity.x);
    public int CurrentVelocityIntY => Mathf.RoundToInt(CurrentVelocity.y);
    public int CurrentNormalizedVelocityIntX => Mathf.RoundToInt(CurrentNormalizedVelocity.x);
    public int CurrentNormalizedVelocityIntY => Mathf.RoundToInt(CurrentNormalizedVelocity.y);
    public float BaseInitialSpeed => baseSpeed;
    public float MaximunSpeedPosible => MAXIMUM_SPEED_POSSIBLE;
    public float CurrentSpeed => currentSpeed;
    public float TargetSpeed => targetSpeed;
    public bool IsWalking => CurrentSpeed < BaseInitialSpeed && toggledWalk;
    public bool CanMove { get; private set; } = true;
    public bool IsMoving => CurrentVelocity.sqrMagnitude > 0.1f;
    public Vector2 CurrentVelocity { get; private set; }
    public Vector2 MovementInput => movementInput;
    public Vector2 CurrentNormalizedVelocity => CurrentVelocity.normalized;
    public event Action OnStartMoving;
    public event Action OnEndMoving;




    private void Awake()
    {
        RegisterOptionalComponent();
        CalculateTargetSpeed();
    }
    private void Update()
    {
        TriggerMovementEvents();
    }
    private void FixedUpdate()
    {
        UpdateCurrentSpeed();
        UpdateMovement();
    }
    private void OnEnable() => SubscribeEvents();

    private void OnDisable() => UnsubscribeEvents();




    public bool ApplyEffect(string defId)
    {

        if (effectManager == null)
            return false;

        if (string.IsNullOrEmpty(defId))
            return false;

        return effectManager.CreateEffect(defId);

    }

    public bool RemoveEffect(string defId)
    {

        if (effectManager == null)
            return false;

        if (string.IsNullOrEmpty(defId))
            return false;

        return effectManager.DestroyEffect(defId);

    }

    public void ToggleWalk()
    {

        if (toggledSprint)
        {

            RemoveEffect(EffectDefinitionIds.SprintMode);
            toggledSprint = false;

        }

        if (toggledWalk)
        {

            RemoveEffect(EffectDefinitionIds.WalkMode);
            toggledWalk = false;
            return;

        }
        else
        {

            ApplyEffect(EffectDefinitionIds.WalkMode);
            toggledWalk = true;
            return;

        }

    }

    public void ToggleSprint()
    {

        if (toggledWalk)
        {
            RemoveEffect(EffectDefinitionIds.WalkMode);
            toggledWalk = false;
        }

        if (toggledSprint)
        {

            RemoveEffect(EffectDefinitionIds.SprintMode);
            toggledSprint = false;
            return;

        }
        else
        {

            ApplyEffect(EffectDefinitionIds.SprintMode);
            toggledSprint = true;
            return;

        }

    }




    public void SetMovementInput(Vector2 input)
    {
        movementInput = Vector2.ClampMagnitude(input, 1f);
    }


    private void RegisterOptionalComponent()
    {
        effectManager = GetOptionalComponent<EffectManager>();
    }

    private void SubscribeEvents()
    {

        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath += HandleDeath;
            health.OnRevive += HandleRevive;
        }

        if (TryGetComponentInChildren(out AnimationController anim))
        {
            anim.OnAnimationEnd += HandleOnAnimationEnd;
        }

        if (TryGetComponent(out AttackController attack))
        {
            attack.OnAttack += HandleOnBeginAttack;
        }

        if (effectManager != null)
        {
            effectManager.OnEffectChanges += HandleOnEffectChanges;
        }

    }
    private void UnsubscribeEvents()
    {

        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath -= HandleDeath;
            health.OnRevive -= HandleRevive;
        }

        if (TryGetComponentInChildren(out AnimationController anim))
        {
            anim.OnAnimationEnd -= HandleOnAnimationEnd;
        }

        if (TryGetComponent(out AttackController attack))
        {
            attack.OnAttack -= HandleOnBeginAttack;
        }

        if (effectManager != null)
        {
            effectManager.OnEffectChanges += HandleOnEffectChanges;
        }

    }
    private void UpdateMovement()
    {
        CalculateTargetVelocity();
        ApplyMovement();
    }

    private void UpdateCurrentSpeed()
    {
        if (!CanMove)
            return;

        float desiredSpeed = IsMoving ? targetSpeed : baseSpeed;

        float rate = currentSpeed > desiredSpeed
            ? decelerationRate
            : accelerationRate;

        float smoothTime = 1f / rate;

        currentSpeed = Mathf.SmoothDamp(
            currentSpeed,
            desiredSpeed,
            ref speedChangeVelocity,
            smoothTime,
            MAXIMUM_SPEED_POSSIBLE,
            Time.fixedDeltaTime
        );

    }

    private void CalculateTargetVelocity()
    {
        if (!CanMove)
        {
            targetVelocity = Vector2.zero;
            return;
        }

        targetVelocity = movementInput * CurrentSpeed;
    }
    private void CalculateTargetSpeed()
    {

        if (effectManager == null)
        {
            targetSpeed = baseSpeed;
        }

        float multiplier = 1f;
        float flat = 0f;
        float cap = MAXIMUM_SPEED_POSSIBLE;

        bool hasOverride = false;
        int highestPriority = int.MinValue;
        float overrideValue = 0f;

        foreach ((string _, EffectInstance effect) in effectManager.ActiveEffects)
        {
            if (effect.AffectedStat != AffectedStat.MovementSpeed)
                continue;

            switch (effect.ModifierType)
            {

                case StatModifierType.Multiplier:
                    multiplier *= effect.Value;
                    break;

                case StatModifierType.FlatBonus:
                    flat += effect.Value;
                    break;

                case StatModifierType.Cap:
                    cap = Mathf.Min(cap, effect.Value);
                    break;

                case StatModifierType.Set:
                    if (effect.EffectPriority > highestPriority)
                    {
                        overrideValue = effect.Value;
                        hasOverride = true;
                        highestPriority = effect.EffectPriority;
                    }
                    break;

            }
        }

        if (hasOverride)
            targetSpeed = Mathf.Clamp(overrideValue, MINIMUM_SPEED_POSSIBLE, MAXIMUM_SPEED_POSSIBLE);

        targetSpeed = Mathf.Clamp((baseSpeed * multiplier) + flat / FLAT_STAT_DIVISOR, MINIMUM_SPEED_POSSIBLE, cap);

    }

    private void ApplyMovement()
    {

        bool braking = movementInput == Vector2.zero || IsTurning;

        float rate = braking ? decelerationRate : accelerationRate;

        float factor = 1f - Mathf.Exp(-rate * Time.fixedDeltaTime);

        CurrentVelocity = Vector2.Lerp(CurrentVelocity, targetVelocity, factor);

    }

    private void TriggerMovementEvents()
    {
        if (IsMoving)
        {
            triggeredEndMoving = false;
            if (OnStartMoving == null || triggeredStartMoving)
                return;
            OnStartMoving.Invoke();
            triggeredStartMoving = true;
        }
        else if (!IsMoving)
        {
            triggeredStartMoving = false;
            if (OnEndMoving == null || triggeredEndMoving)
                return;
            OnEndMoving.Invoke();
            triggeredEndMoving = true;
        }
    }

    private void HandleOnAnimationEnd(AnimationState animationState)
    {

        if (animationState == AnimationState.Attack)
        {
            RemoveEffect(EffectDefinitionIds.CombatSpeedPenalty);
        }

    }

    private void HandleOnBeginAttack()
    {

        ApplyEffect(EffectDefinitionIds.CombatSpeedPenalty);

    }

    private void HandleOnEffectChanges()
    {

        CalculateTargetSpeed();

    }

}
