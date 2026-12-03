using UnityEngine;

public class EntityClass : BaseBehaviour, IDamageable, IHealable, IMaxHealthModifiable
{
    protected Rigidbody2D rb;
    protected Animator animator;
    protected Vector2 inputVelocity;
    protected Vector2 targetVelocity;
    [SerializeField] protected float baseHealth = 20f;
    protected float currentHealth;
    protected float maxHealth;
    [SerializeField] protected float baseSpeed = 2f;
    protected float moveSpeed;
    protected float smooth = 10f;
    protected float lastInputX;
    protected float lastInputY;

    protected virtual void Awake()
    {
        rb = TryGetComponentSafe<Rigidbody2D>();
        animator = TryGetComponentSafeInChildren<Animator>();
        moveSpeed = baseSpeed;
        currentHealth = baseHealth;
        maxHealth = baseHealth;
    }

    protected virtual void Start()
    {

    }

    protected virtual void Update()
    {
        if (IsAnimationFinished("Attack"))
        {
            animator.SetBool("isAttacking", false);
            moveSpeed = baseSpeed;
        }
    }

    protected virtual void FixedUpdate()
    {
        HandleMove();
    }

    protected virtual bool IsAnimationFinished(string stateName)
    {
        AnimatorStateInfo state = animator.GetCurrentAnimatorStateInfo(0);

        return state.IsName(stateName)
            && !animator.IsInTransition(0)
            && state.normalizedTime >= 1f;
    }

    private void HandleMove()
    {
        targetVelocity = inputVelocity * moveSpeed;
        rb.linearVelocity = Vector2.Lerp(
            rb.linearVelocity,
            targetVelocity,
            smooth * Time.fixedDeltaTime
        );
    }

    protected virtual void Move(Vector2 vector)
    {
        inputVelocity = vector;

        animator.SetBool("isMoving", inputVelocity != Vector2.zero);

        float x = Mathf.Round(inputVelocity.x);
        float y = Mathf.Round(inputVelocity.y);

        animator.SetFloat("inputX", x);
        animator.SetFloat("inputY", y);

        if (inputVelocity != Vector2.zero)
        {
            lastInputX = x;
            lastInputY = y;

            animator.SetFloat("lastInputX", lastInputX);
            animator.SetFloat("lastInputY", lastInputY);
        }
    }

    protected virtual void Attack()
    {
        animator.SetFloat("attackX", animator.GetFloat("lastInputX"));
        animator.SetFloat("attackY", animator.GetFloat("lastInputY"));
        animator.SetBool("isAttacking", true);

        moveSpeed = baseSpeed * 0.5f;
    }

    public virtual bool ApplyDamage(float amount)
    {
        if (amount <= 0 || currentHealth <= 0)
            return false;

        currentHealth = Mathf.Max(currentHealth - amount, 0);
        return true;
    }

    public virtual bool ApplyHeal(float amount)
    {
        if (amount <= 0 || currentHealth <= 0)
            return false;

        currentHealth = Mathf.Min(currentHealth + amount, maxHealth);
        return true;
    }

    public virtual bool ExtendMaxHealth(float amount)
    {
        if (amount <= 0 || currentHealth <= 0)
            return false;

        maxHealth += amount;
        currentHealth = Mathf.Min(currentHealth + amount, maxHealth);
        return true;
    }

    public virtual bool ShortenMaxHealth(float amount)
    {
        if (amount <= 0 || currentHealth <= 0)
            return false;

        maxHealth = Mathf.Max(maxHealth - amount, 0);
        currentHealth = Mathf.Min(currentHealth, maxHealth);
        return true;
    }

}
public interface IDamageable
{
    bool ApplyDamage(float amount);
}
public interface IHealable
{
    bool ApplyHeal(float amount);
}
public interface IMaxHealthModifiable
{
    bool ExtendMaxHealth(float amount);
    bool ShortenMaxHealth(float amount);
}