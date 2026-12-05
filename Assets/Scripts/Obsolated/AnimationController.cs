/*using System;
using UnityEngine;

public class AnimationController : BaseBehaviour
{
    private Animator anim;
    private MovementComponent movement;
    public event Action OnAttackAnimationEnd;
    public event Action OnReviveAnimationEnd;

    private void Awake()
    {
        anim = GetRequiredComponent<Animator>();
        movement = GetOptionalComponentInParent<MovementComponent>();
    }
    private void OnEnable()
    {
        OnAttackAnimationEnd += HandleAttackEnd;
        if (TryGetComponentInParent(out HealthComponent health))
        {
            health.OnDeath += HandleDeath;
            health.OnRevive += HandleRevive;
        }
        if (TryGetComponentInParent(out AttackController attack))
        {
            attack.OnAttack += HandleAttack;
        }
    }
    private void OnDisable()
    {
        OnAttackAnimationEnd -= HandleAttackEnd;
        if (TryGetComponentInParent(out HealthComponent health))
        {
            health.OnDeath -= HandleDeath;
            health.OnRevive -= HandleRevive;
        }
        if (TryGetComponentInParent(out AttackController attack))
        {
            attack.OnAttack -= HandleAttack;
        }
    }
    private void Update()
    {
        MovementAnimation();
    }
    private void OnAnimationEnd(string animationName)
    {
        switch (animationName)
        {
            case "Attack":
                OnAttackAnimationEnd?.Invoke();
                break;
            case "Revive":
                OnReviveAnimationEnd?.Invoke();
                break;
        }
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
    private void HandleDeath()
    {
        anim.SetBool("isAttacking", false);
        anim.SetBool("isDead", true);
    }
    private void HandleRevive() => anim.SetBool("isDead", false);
    private void HandleAttack()
    {
        anim.SetFloat("attackX", anim.GetFloat("lastInputX"));
        anim.SetFloat("attackY", anim.GetFloat("lastInputY"));
        anim.SetBool("isAttacking", true);
    }
    private void HandleAttackEnd() => anim.SetBool("isAttacking", false);

}*/