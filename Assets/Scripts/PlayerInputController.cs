using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerInputController : BaseBehaviour
{
    private PlayerInput playerInput;
    private MovementComponent movement;
    private HealthComponent health;

    private void Awake()
    {
        playerInput = GetRequiredComponent<PlayerInput>();
        movement = GetOptionalComponent<MovementComponent>();
        health = GetOptionalComponent<HealthComponent>();
    }

    private void OnActionTriggered(InputAction.CallbackContext context)
    {
        switch (context.action.name)
        {
            case "Move":
                movement.SetMovementInput(context.ReadValue<Vector2>());
                break;

            case "Interact":
                if (!context.performed)
                    return;
                if (health == null)
                    return;
                health.Revive(1f);
                break;

            case "Attack":
                if (!context.performed)
                    return;
                if (health == null)
                    return;
                health.ApplyDamage(1f);
                break;
        }
    }
    private void OnEnable()
    {
        playerInput.onActionTriggered += OnActionTriggered;
    }
    private void OnDisable()
    {
        playerInput.onActionTriggered -= OnActionTriggered;
    }

}