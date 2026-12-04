using UnityEngine;

public class AnimationController : BaseBehaviour
{
    private Animator anim;
    private MovementComponent movement;

    private void Awake()
    {
        anim = GetRequiredComponentInChildren<Animator>();
        movement = GetOptionalComponent<MovementComponent>();
    }
    private void OnEnable()
    {
        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath += DeathAnimation;
            health.OnRevive += DeathAnimation;
        }
    }
    private void OnDisable()
    {
        if (TryGetComponent(out HealthComponent health))
        {
            health.OnDeath -= DeathAnimation;
            health.OnRevive -= DeathAnimation;
        }
    }
    private void Update()
    {
        MovementAnimation();
    }

    private void MovementAnimation()
    {
        if (movement == null)
            return;

        float x = Mathf.Round(movement.CurrentVelocity.normalized.x);
        float y = Mathf.Round(movement.CurrentVelocity.normalized.y);

        anim.SetFloat("inputX", x);
        anim.SetFloat("inputY", y);

        if (movement.IsMoving)
        {
            anim.SetFloat("lastInputX", x);
            anim.SetFloat("lastInputY", y);
        }

        anim.SetBool("isMoving", movement.IsMoving);
    }

    private void DeathAnimation(bool isDead, bool isAlive)
    {
        anim.SetBool("isDead", isDead);
    }

}