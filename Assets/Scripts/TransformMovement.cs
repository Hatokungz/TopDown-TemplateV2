using UnityEngine;

public class TransformMovement : BaseBehaviour
{
    private MovementComponent movement;

    private void Awake()
    {
        movement = GetRequiredComponent<MovementComponent>();
    }
    private void FixedUpdate()
    {
        transform.position += (Vector3)movement.CurrentVelocity * Time.fixedDeltaTime;
    }
}