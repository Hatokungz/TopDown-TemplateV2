using UnityEngine;

public class RigidbodyMovement : BaseBehaviour
{
    private Rigidbody2D rb;
    private MovementComponent movement;
    private void Awake()
    {
        rb = GetRequiredComponent<Rigidbody2D>();
        movement = GetRequiredComponent<MovementComponent>();
    }
    private void FixedUpdate()
    {
        rb.linearVelocity = movement.CurrentVelocity;
    }
}