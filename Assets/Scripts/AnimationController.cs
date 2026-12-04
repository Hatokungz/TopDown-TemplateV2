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

}