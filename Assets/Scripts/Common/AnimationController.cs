using System;
using System.Collections.Generic;
using System.Linq;
using Unity.Collections;
using UnityEditor.Animations;
using UnityEngine;

public enum AnimationType
{
    Idle,
    Walk,
    Run,
    Hurt,
    Death,
    Block,
    Jump,
    Attack,
}

public class AnimationController : BaseBehaviour
{
    private Animator anim;
    private MovementComponent movement;
    private BaseBehaviour root;
    [Header("Animation Settings")]
    [SerializeField] private int idleVariantCount = 1;
    [SerializeField] private int walkVariantCount = 1;
    [SerializeField] private int runVariantCount = 1;
    [SerializeField] private int hurtVariantCount = 1;
    [SerializeField] private int deathVariantCount = 1;
    [SerializeField] private int blockVariantCount = 1;
    [SerializeField] private int jumpVariantCount = 1;
    [SerializeField] private int attackVariantCount = 1;
    private Dictionary<int, int> HasVariantsState = new();
    private int currentAnimationState = -1;
    private int previousAnimationState = -1;
    public int CurrentAnimationState => currentAnimationState;
    public int PreviousAnimationState => previousAnimationState;
    private static readonly int IdleState = Animator.StringToHash("idle");
    private static readonly int WalkState = Animator.StringToHash("walk");
    private static readonly int RunState = Animator.StringToHash("run");
    private static readonly int HurtState = Animator.StringToHash("hurt");
    private static readonly int DeathState = Animator.StringToHash("death");
    private static readonly int BlockState = Animator.StringToHash("block");
    private static readonly int JumpState = Animator.StringToHash("jump");
    private static readonly int AttackState = Animator.StringToHash("attack");
    private static readonly int[] StateHashList = { IdleState, WalkState, RunState, HurtState, DeathState, BlockState, JumpState, AttackState };
    private static readonly string[] StateStringList = { "idle", "walk", "run", "hurt", "death", "block", "jump", "attack" };
    private int previousX = 1;
    private int currentAnimationVariant;
    private bool CanSendAnimationEndEvent => !sentAnimationEndEvent;
    private bool sentAnimationEndEvent;
    private int lastCompletedLoop;
    public event Action<AnimationType> OnAnimationEnd;
    private bool IsAnimationTransitioning => anim.IsInTransition(0);
    private bool IsCurrentAnimationFinished => StateInfo.normalizedTime >= 1f;
    private bool IsLoopingAnimation =>
            (CurrentAnimationState == IdleState) ||
            (CurrentAnimationState == WalkState) ||
            (CurrentAnimationState == RunState);
    private AnimatorStateInfo StateInfo => anim.GetCurrentAnimatorStateInfo(0);
    private bool IsAnimationHasVariant(int state) => HasVariantsState.ContainsKey(state);


    private void Awake()
    {
        anim = GetRequiredComponent<Animator>();

        movement = GetEntityRoot().GetComponent<MovementComponent>();

        root = GetEntityRoot();

        InitialVariantState();
    }

    private void Update()
    {
        HandleFlipAnimation();
        HandleAnimationEndEvent();
        UpdateAnimationState();
    }
    private void OnEnable()
    {
        if (root.TryGetComponent(out AttackController attack))
        {
            attack.OnAttack += HandleAttack;
        }
    }

    private void OnDisable()
    {
        if (root.TryGetComponent(out AttackController attack))
        {
            attack.OnAttack -= HandleAttack;
        }
    }

    private bool HasAnimationFinished(int state)
    {

        if (IsAnimationHasVariant(state))
            state = currentAnimationVariant;

        if (IsAnimationTransitioning)
            return false;

        return StateInfo.shortNameHash == state &&
               IsCurrentAnimationFinished;

    }

    private void HandleAnimationEndEvent()
    {

        if (!CanSendAnimationEndEvent)
            return;

        if (!TryGetCurrentAnimation(out AnimatorStateInfo stateInfo))
            return;

        if (HasAnimationCompletedNewLoop(stateInfo))
            return;

        //SendAnimationEndEvent();

    }

    private bool TryGetCurrentAnimation(out AnimatorStateInfo stateInfo)
    {

        stateInfo = StateInfo;

        if (IsAnimationTransitioning)
            return false;

        int expectAnimation = CurrentAnimationState;

        if (IsAnimationHasVariant(expectAnimation))
            expectAnimation = currentAnimationVariant;

        return stateInfo.shortNameHash == expectAnimation;

    }

    private bool HasAnimationCompletedNewLoop(AnimatorStateInfo stateInfo)
    {

        int completedLoops = Mathf.FloorToInt(stateInfo.normalizedTime);

        if (completedLoops <= lastCompletedLoop)
            return false;

        lastCompletedLoop = completedLoops;
        return true;

    }

    private AnimationType GetAnimationState(int state)
    {

        for (int i = 0; i < StateHashList.Length; i++)
        {
            if (state == StateHashList[i])
            {
                return (AnimationType)i;
            }
        }

        throw new UnassignedReferenceException();

    }

    private void InitialVariantState()
    {
        static bool IsMoreThanOneVariant(int variantCount) => variantCount > 1;

        if (IsMoreThanOneVariant(attackVariantCount))
            HasVariantsState.Add(AttackState, attackVariantCount);

        if (IsMoreThanOneVariant(idleVariantCount))
            HasVariantsState.Add(IdleState, idleVariantCount);

    }

    private bool ShouldFlip()
    {
        if (movement == null)
            return false;

        if (!IsLoopingAnimation)
            return false;

        int x = movement.CurrentNormalizedVelocityIntX;

        return (previousX != x) && (x != 0);
    }

    private void HandleFlipAnimation()
    {
        if (movement == null)
            return;

        if (!ShouldFlip())
            return;

        Transform entityTransform = GetEntityRoot().GetComponent<Transform>();

        entityTransform.rotation *= new Quaternion(
            0f,
            -180f,
            0f,
            0f
        );

        previousX = movement.CurrentNormalizedVelocityIntX;

    }
    private void ChangeAnimationState(int state)
    {

        if (currentAnimationState == state)
        {
            return;
        }

        previousAnimationState = currentAnimationState;
        currentAnimationState = state;

        if (IsAnimationHasVariant(state))
        {
            state = GetAnimationStateVariant(state);
        }

        anim.Play(state);

        lastCompletedLoop = 0;
        sentAnimationEndEvent = false;
    }

    private void UpdateAnimationState()
    {

        if (!HasAnimationFinished(AttackState) && CurrentAnimationState == AttackState)
            return;

        if (movement != null)
        {
            if (movement.IsMoving)
            {
                ChangeAnimationState(RunState);
                return;
            }
        }

        ChangeAnimationState(IdleState);

    }

    private int GetAnimationStateVariant(int state)
    {
        if (HasVariantsState.TryGetValue(state, out int count))
            return state;

        int randomVariantNumber = Mathf.FloorToInt(UnityEngine.Random.Range(1, count + 1)); // Random call here

        int variantState = state;

        static int StringToStateVariant(string stateName, int variantNumber)
        {
            return Animator.StringToHash($"{stateName}_{variantNumber}");
        }

        for (int i = 0; i < StateStringList.Length; i++)
        {
            if (state == StateHashList[i])
            {
                variantState = StringToStateVariant(StateStringList[i], randomVariantNumber);
                break;
            }   
        }

        currentAnimationVariant = variantState;

        return variantState;

    }

    private void HandleAttack()
    {
        ChangeAnimationState(AttackState);
    }

}