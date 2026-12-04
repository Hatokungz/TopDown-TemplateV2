using UnityEngine;

public class EntityClass : BaseBehaviour
{
    // Components
    protected Animator anim;
    protected Rigidbody2D rb;

    // ===== MOVEMENT =====
    // Speed
    [SerializeField] protected float baseSpeed = 2f;
    [SerializeField] protected float maxSpeed = 6f;
    protected float currentSpeed;
    public float SpeedMultiplier { get; set; } = 1f;

    // Physic
    protected Vector2 targetVelocity;
    protected Vector2 inputVelocity;
    [SerializeField] protected float accelerationRate = 7.75f;

    // States
    [SerializeField] protected bool canMove = true;
    [SerializeField] protected bool isMoving;

    protected virtual void Awake()
    {
        rb = TryGetComponentSafe<Rigidbody2D>();
        anim = TryGetComponentSafeInChildren<Animator>();
    }
    protected virtual void FixedUpdate()
    {
        UpdateCurrentSpeed();
        CalculateVelocity();
        ApplyMovement();
        UpdateAnimation();
    }

    // Calcute movementspeed
    protected void UpdateCurrentSpeed()
    {
        float targetSpeed = Mathf.Clamp(
            baseSpeed * SpeedMultiplier,
            0,
            maxSpeed
        );

        currentSpeed = Mathf.Lerp(
            currentSpeed,
            targetSpeed,
            1f * Mathf.Exp(-5f * Time.fixedDeltaTime)
        );
    }

    // ===== MOVEMENT =====
    // Calulate velocity
    protected void CalculateVelocity()
    {
        if (!canMove)
        {
            targetVelocity = Vector2.zero;
            return;
        }

        targetVelocity = inputVelocity * currentSpeed;
    }
    // Update Rigidbody's velocity
    protected void ApplyMovement()
    {
        float lerpFactor = 1f - Mathf.Exp(-accelerationRate * Time.fixedDeltaTime);
        rb.linearVelocity = Vector2.Lerp(
            rb.linearVelocity,
            targetVelocity,
            lerpFactor
        );

        isMoving = (targetVelocity != Vector2.zero) && (currentSpeed > 0f);
    }

    // Update animation
    protected void UpdateAnimation()
    {
        if (canMove)
        {
            anim.SetBool("isMoving", isMoving);

            float x = Mathf.Round(inputVelocity.x);
            float y = Mathf.Round(inputVelocity.y);

            anim.SetFloat("inputX", x);
            anim.SetFloat("inputY", y);
            if (inputVelocity != Vector2.zero)
            {
                anim.SetFloat("lastInputX", x);
                anim.SetFloat("lastInputY", y);
            }
        }
    }
}