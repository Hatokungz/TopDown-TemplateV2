using System;
using System.Collections.Generic;
using Game.Constants;
using UnityEngine;

public class MovementComponent : BaseBehaviour
{

    const float MAXIMUM_SPEED_POSSIBLE = 6f;
    const float MINIMUM_SPEED_POSSIBLE = 0f;
    const float BASE_MOVE_SPEED = 2f;


    private EffectManager effectManager;


    [Header("Movement Setting")]
    [SerializeField] private float baseSpeed = BASE_MOVE_SPEED;
    [SerializeField] private float accelerationRate = 8f;



    private bool triggeredStartMoving;
    private bool triggeredEndMoving;
    private Vector2 movementInput;
    private Vector2 targetVelocity;



    // Properties
    public float BaseInitialSpeed => BASE_MOVE_SPEED;
    public float MaximunSpeedPosible => MAXIMUM_SPEED_POSSIBLE;
    public Vector2 CurrentVelocity { get; private set; }
    public bool CanMove { get; private set; } = true;
    public Vector2 MovementInput => movementInput;
    public bool IsMoving => CurrentVelocity.sqrMagnitude > 0.1f;
    public int CurrentVelocityIntX => Mathf.RoundToInt(CurrentVelocity.x);
    public int CurrentVelocityIntY => Mathf.RoundToInt(CurrentVelocity.y);
    public Vector2 CurrentNormalizedVelocity => CurrentVelocity.normalized;
    public int CurrentNormalizedVelocityIntX => Mathf.RoundToInt(CurrentNormalizedVelocity.x);
    public int CurrentNormalizedVelocityIntY => Mathf.RoundToInt(CurrentNormalizedVelocity.y);
    private void HandleDeath() => CanMove = false;
    private void HandleRevive() => CanMove = true;
    public float CurrentSpeed
    {
        get
        {
            if (effectManager == null)
                return baseSpeed;

            float multiplier = 0f;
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
                        multiplier += effect.Value;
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
                return Mathf.Clamp(overrideValue, MINIMUM_SPEED_POSSIBLE, MAXIMUM_SPEED_POSSIBLE);

            return Mathf.Clamp(baseSpeed * (1f + multiplier) + flat / 100, MINIMUM_SPEED_POSSIBLE, cap);

        }
    }




    // Events
    public event Action OnStartMoving;
    public event Action OnEndMoving;




    private void Awake()
    {
        RegisterOptionalComponent();
    }
    private void Update()
    {
        TriggerMovementEvents();
    }
    private void FixedUpdate()
    {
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

    private bool RemoveEffect(string defId)
    {

        if (effectManager == null)
            return false;

        if (string.IsNullOrEmpty(defId))
            return false;

        return effectManager.DestroyEffect(defId);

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

    }
    private void UpdateMovement()
    {
        CalculateTargetVelocity();
        ApplyMovement();
    }

    private void CalculateTargetVelocity()
    {
        if (!CanMove && movementInput == Vector2.zero)
        {
            targetVelocity = Vector2.zero;
            return;
        }

        targetVelocity = movementInput * CurrentSpeed;
    }
    private void ApplyMovement()
    {
        float _lerpFactor = 1f - Mathf.Exp(-accelerationRate * Time.fixedDeltaTime);
        CurrentVelocity = Vector2.Lerp(
            CurrentVelocity,
            targetVelocity,
            _lerpFactor
        );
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

}
