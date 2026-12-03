using UnityEngine;

public class EnemyController : EntityClass
{
    public GameObject target;
    private Vector2 targetPosition;
    private double nextAttack = 0f;
    [SerializeField] private float attackCooldown = 2f;
    [SerializeField] private float attackRange = 0.7f;

    protected override void Update()
    {
        base.Update();
        SetTarget("Player");
        FollowTarget();
        HandleAttack();
    }
    private bool SetTarget(string targetName)
    {
        target = GameObject.Find(targetName);
        if (target != null)
        {
            targetPosition = (Vector2)target.transform.position;
            return true;
        }
        targetPosition = (Vector2)transform.position;
        return false;
    }
    private void FollowTarget()
    {
        if (target == null)
            return;

        if (TargetIsNearby(attackRange))
        {
            Move(Vector2.zero);
            return;
        }

        Move((targetPosition - (Vector2)transform.position).normalized);
    }
    private bool TargetIsNearby(float distance)
    {
        if (target == null)
            return false;

        float length = Vector2.Distance(targetPosition, (Vector2)transform.position);
        return length <= distance;
    }

    private void HandleAttack()
    {
        if (!TargetIsNearby(attackRange))
            return;

        if (Time.time >= nextAttack)
        {
            nextAttack = Time.time + attackCooldown;
            Attack();
        }
    }
}