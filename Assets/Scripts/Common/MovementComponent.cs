using UnityEngine;

public class MovementComponent : BaseBehaviour
{
    [Header("Movement Setting")]
    [SerializeField] private float baseSpeed = 2f;
    [SerializeField] private float maxSpeed = 6f;
    [SerializeField] private float accelerationRate = 8f;
    private Vector2 movementInput;
    private Vector2 targetVelocity;
    public Vector2 CurrentVelocity { get; private set; }
    public float SpeedMultiplier { get; set; } = 1f;
    public float CurrentSpeed => CurrentVelocity.magnitude;
    public bool CanMove { get; private set; } = true;
    public bool IsMoving => CurrentVelocity.sqrMagnitude > 0.1f;

    private void FixedUpdate()
    {
        UpdateMovement();
    }
    private void UpdateMovement()
    {
        CalculateTargetVelocity();
        ApplyMovement();
    }
    private void OnEnable()
    {
        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath += HandleDeath;
        }
        if (TryGetComponent(out AttackController attack))
        {
            attack.OnAttack += HandleAttack;
        }
        if (TryGetComponentInChildren(out AnimationController ac))
        {
            ac.OnAttackAnimationEnd += HandleAttackEnd;
            ac.OnReviveAnimationEnd += HandleReviveEnd;

        }
    }
    private void OnDisable()
    {
        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath -= HandleDeath;
        }
        if (TryGetComponent(out AttackController attack))
        {
            attack.OnAttack -= HandleAttack;
        }
        if (TryGetComponentInChildren(out AnimationController ac))
        {
            ac.OnAttackAnimationEnd -= HandleAttackEnd;
            ac.OnReviveAnimationEnd -= HandleReviveEnd;
        }
    }
    private void HandleDeath() => CanMove = false;
    private void HandleReviveEnd()
    {
        SpeedMultiplier = 1f;
        CanMove = true;
    }
    private void HandleAttack() => SpeedMultiplier = 0.5f;
    private void HandleAttackEnd() => SpeedMultiplier = 1f;
    private void CalculateTargetVelocity()
    {
        if (!CanMove)
        {
            targetVelocity = Vector2.zero;
            return;
        }
        float _speed = Mathf.Min(baseSpeed * Mathf.Max(SpeedMultiplier, 0), maxSpeed);
        targetVelocity = movementInput * _speed;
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

    /// <summary>
    /// Sets the movement input, clamping its magnitude to a maximum of 1.
    /// </summary>
    /// <param name="input">The desired movement direction and magnitude.</param>
    public void SetMovementInput(Vector2 input)
    {
        movementInput = Vector2.ClampMagnitude(input, 1f);
    }

}