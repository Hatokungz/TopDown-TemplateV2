/*using UnityEngine;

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

    // Health
    [SerializeField] protected float baseHealth = 20f;
    protected float currentHealth;
    protected float maxHealth;
    protected float minHealth = 1f;

    // States
    [SerializeField] protected bool canMove;
    [SerializeField] protected bool canDamage;
    [SerializeField] protected bool canHeal;
    [SerializeField] protected bool canDie;
    protected bool isMoving;
    public bool IsDead => currentHealth <= 0;
    public bool IsAlive => currentHealth > 0;

    protected virtual void Awake()
    {
        rb = TryGetComponentSafe<Rigidbody2D>();
        anim = TryGetComponentSafeInChildren<Animator>();
        currentHealth = baseHealth;
        maxHealth = baseHealth;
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
        if (!canMove || IsDead)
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
        
        anim.SetBool("isDead", IsDead);
    }

    // ===== Health =====
    protected bool ApplyDamage(float amount)
    {
        if (!canDamage || IsDead)
            return false;

        if (amount <= 0 || currentHealth <= 0)
            return false;

        currentHealth = Mathf.Max(currentHealth - amount, 0);
        return true;
    }
    protected bool ApplyHeal(float amount)
    {
        if (!canHeal || IsDead)
            return false;

        if (amount <= 0 || currentHealth >= maxHealth)
            return false;

        currentHealth = Mathf.Min(currentHealth + amount, maxHealth);
        return true;
    }
    protected bool ExtendMaxHealth(float amount)
    {
        if (amount <= 0)
            return false;

        maxHealth += amount;
        return true;
    }
    protected bool ShortenMaxHealth(float amount)
    {
        if (amount <= 0 || maxHealth <= minHealth)
            return false;

        float previousMaxHealth = maxHealth;

        maxHealth = Mathf.Max(maxHealth - amount, minHealth);
        currentHealth = Mathf.Min(currentHealth, maxHealth);

        return maxHealth < previousMaxHealth;
    }

}*/