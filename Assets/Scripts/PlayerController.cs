using UnityEngine;
using UnityEngine.InputSystem;

public class PlayerController : EntityClass
{
    private PlayerInput playerInput;

    protected override void Awake()
    {
        base.Awake();
        playerInput = TryGetComponentSafe<PlayerInput>();
    }

    private void OnActionTriggered(InputAction.CallbackContext context)
    {
        switch (context.action.name)
        {
            case "Move":
                inputVelocity = context.ReadValue<Vector2>();
                break;
            case "Interact":
                canMove = !canMove;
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