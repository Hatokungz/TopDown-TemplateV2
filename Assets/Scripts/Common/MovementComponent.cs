using System;
using System.Collections.Generic;
using UnityEngine;

public class MovementComponent : BaseBehaviour
{

    const float MAXIMUM_SPEED_POSIBLE = 6f;
    const float ATTACK_MOVE_SPEED_CAPS = 0.1f;
    const float BASE_MOVE_SPEED = 2f;




    [Header("Movement Setting")]
    [SerializeField] private float baseSpeed = BASE_MOVE_SPEED;
    [SerializeField] private float maximumSpeed = 4f;
    [SerializeField] private float accelerationRate = 8f;



    private List<float> speedModifiers = new();
    private List<float> speedCaps = new();
    private bool triggeredStartMoving;
    private bool triggeredEndMoving;
    private Vector2 movementInput;
    private Vector2 targetVelocity;



    // Properties
    public float BaseInitialSpeed => BASE_MOVE_SPEED;
    public float MaximunSpeedPosible => MAXIMUM_SPEED_POSIBLE;
    public Vector2 CurrentVelocity { get; private set; }
    public bool CanMove { get; private set; } = true;
    public float CurrentSpeed => CurrentVelocity.magnitude;
    public Vector2 MovementInput => movementInput;
    public bool IsMoving => CurrentVelocity.sqrMagnitude > 0.1f;
    public int CurrentVelocityIntX => Mathf.RoundToInt(CurrentVelocity.x);
    public int CurrentVelocityIntY => Mathf.RoundToInt(CurrentVelocity.y);
    public Vector2 CurrentNormalizedVelocity => CurrentVelocity.normalized;
    public int CurrentNormalizedVelocityIntX => Mathf.RoundToInt(CurrentNormalizedVelocity.x);
    public int CurrentNormalizedVelocityIntY => Mathf.RoundToInt(CurrentNormalizedVelocity.y);
    private void HandleDeath() => CanMove = false;
    private void HandleRevive() => CanMove = true;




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

    private float GetCurrentSpeed()
    {
        speedCaps.Add(maximumSpeed);

        float multiplier = 1f;
        float cap = Mathf.Min(MAXIMUM_SPEED_POSIBLE, maximumSpeed);

        foreach (float modifier in speedModifiers)
        {
            multiplier *= modifier;
        }

        foreach (float value in speedCaps)
        {
            cap = Mathf.Min(cap, value);
        }

        speedCaps.Remove(maximumSpeed);

        return Mathf.Clamp(baseSpeed * multiplier, 0f, cap);

    }

    private void CalculateTargetVelocity()
    {
        if (!CanMove && movementInput == Vector2.zero)
        {
            targetVelocity = Vector2.zero;
            return;
        }

        targetVelocity = movementInput * GetCurrentSpeed();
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
            speedCaps.Remove(ATTACK_MOVE_SPEED_CAPS);
        }

    }

    private void HandleOnBeginAttack()
    {

        speedCaps.Add(ATTACK_MOVE_SPEED_CAPS);

    }

}