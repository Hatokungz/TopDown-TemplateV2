using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerInputController : BaseBehaviour
{
    private PlayerInput playerInput;
    private MovementComponent movement;

    private void Awake()
    {
        playerInput = GetRequiredComponent<PlayerInput>();
        movement = GetOptionalComponent<MovementComponent>();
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
                break;

            case "Attack":
                if (!context.performed)
                    return;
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