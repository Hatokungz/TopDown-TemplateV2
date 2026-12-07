using System;
using System.Collections.Generic;
using UnityEngine;

public class MovementComponent : BaseBehaviour, IStatusEffectTargetable
{

    const float MAXIMUM_SPEED_POSSIBLE = 6f;
    const float MINIMUM_SPEED_POSSIBLE = 0f;
    const float BASE_MOVE_SPEED = 2f;



    private StatusEffectDataBase effectDataBase;



    [Header("Movement Setting")]
    [SerializeField] private float baseSpeed = BASE_MOVE_SPEED;
    [SerializeField] private float accelerationRate = 8f;



    private Dictionary<int, StatusEffect> statusEffects = new();
    public IReadOnlyDictionary<int, StatusEffect> StatusEffects => statusEffects;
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
            float multiplier = 1f;
            float flat = 0f;
            float cap = MAXIMUM_SPEED_POSSIBLE;

            bool hasOverride = false;
            int highestPriority = int.MinValue;
            float overrideValue = 0f;

            foreach ((int _, StatusEffect effect) in statusEffects)
            {
                switch (effect.Type)
                {

                    case StatusEffectType.Multiplier:
                        multiplier *= effect.Value;
                        break;

                    case StatusEffectType.FlatBonus:
                        flat += effect.Value;
                        break;

                    case StatusEffectType.Cap:
                        cap = Mathf.Min(cap, effect.Value);
                        break;

                    case StatusEffectType.Override:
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

            return Mathf.Clamp((baseSpeed * multiplier) + flat / 100, MINIMUM_SPEED_POSSIBLE, cap);

        }
    }




    // Events
    public event Action OnStartMoving;
    public event Action OnEndMoving;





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



    public void SetMovementInput(Vector2 input)
    {
        movementInput = Vector2.ClampMagnitude(input, 1f);
    }
    public void AddEffect(StatusEffect effect)
    {

        // need implement

    }
    public void RemoveEffect(StatusEffect effect)
    {

        // need implement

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
            //RemoveEffect();
        }

    }

    private void HandleOnBeginAttack()
    {

        //AddEffect();

    }

}