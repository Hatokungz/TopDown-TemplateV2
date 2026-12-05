using UnityEngine;

public class AnimationController : BaseBehaviour
{
    private Animator anim;
    private MovementComponent movement;
    private AnimationParameters param = new();
    private int currentAnimationState = -1;
    public int CurrentAnimationState => currentAnimationState;
    public int PreviousAnimationState { get; private set; }
    static readonly int lastInputXHash = Animator.StringToHash("lastInputX");
    static readonly int lastInputYHash = Animator.StringToHash("lastInputY");
    static readonly int inputXHash = Animator.StringToHash("inputX");
    static readonly int inputYHash = Animator.StringToHash("inputY");
    static readonly int interactXHash = Animator.StringToHash("interactX");
    static readonly int interactYHash = Animator.StringToHash("interactY");
    static readonly int IdleState = Animator.StringToHash("Idle");
    static readonly int WalkState = Animator.StringToHash("Walk");
    static readonly int RunState = Animator.StringToHash("Run");
    static readonly int AttackState = Animator.StringToHash("Attack");
    static readonly int InteractState = Animator.StringToHash("Interact");
    static readonly int HurtState = Animator.StringToHash("Hurt");
    static readonly int JumpState = Animator.StringToHash("Jump");
    private void Awake()
    {

        anim = GetRequiredComponent<Animator>();

        movement = GetOptionalComponentInParent<MovementComponent>();

    }
    private void Update()
    {

        if (movement != null)
            GetAnimationParameters(movement.CurrentVelocity, movement.MovementInput);

        SetAnimationParameters();

        UpdateAnimationState();

    }
    private void OnEnable()
    {

        if (TryGetComponentInParent(out AttackController attack))
        {
            attack.OnAttack += HandleAttack;
        }

    }
    private void OnDisable()
    {

        if (TryGetComponentInParent(out AttackController attack))
        {
            attack.OnAttack -= HandleAttack;
        }

    }
    private void SetAnimationParameters()
    {

        if (anim == null)
            return;

        anim.SetFloat(lastInputXHash, param.lastInputDirection.x);
        anim.SetFloat(lastInputYHash, param.lastInputDirection.y);

        anim.SetFloat(inputXHash, param.inputDirection.x);
        anim.SetFloat(inputYHash, param.inputDirection.y);

        anim.SetFloat(interactXHash, param.interactDirection.x);
        anim.SetFloat(interactYHash, param.interactDirection.y);

    }
    private void GetAnimationParameters(Vector2 velocity, Vector2 input)
    {

        param.inputDirection = Vector2.ClampMagnitude(velocity, 1f);

        if (input.sqrMagnitude > 0.01f)
        {
            param.lastInputDirection = input.normalized;
        }

    }
    private bool ChangeAnimationState(int state)
    {

        if (currentAnimationState == state)
            return false;

        anim.Play(state);

        PreviousAnimationState = currentAnimationState;
        currentAnimationState = state;
        return true;

    }
    private bool IsAnimationFinished(int state)
    {

        if (anim.IsInTransition(0))
            return false;

        AnimatorStateInfo stateInfo = anim.GetCurrentAnimatorStateInfo(0);

        if (stateInfo.shortNameHash != state)
            return false;

        return stateInfo.normalizedTime >= 1f;

    }
    private void UpdateAnimationState()
    {
        // Handle action animations first.
        if (CurrentAnimationState == AttackState)
        {
            if (!IsAnimationFinished(AttackState))
                return;
        }

        // Handle locomotion.
        if (movement == null)
            return;

        if (movement.IsMoving)
            ChangeAnimationState(RunState);
        else
            ChangeAnimationState(IdleState);
    }
    private void HandleAttack()
    {

        if (ChangeAnimationState(AttackState))
        {
            param.interactDirection = param.lastInputDirection;
        }

    }
}

public class AnimationParameters
{
    public Vector2 lastInputDirection { get; set; } = Vector2.down;
    public Vector2 inputDirection { get; set; }
    public Vector2 interactDirection { get; set; } = Vector2.down;

}