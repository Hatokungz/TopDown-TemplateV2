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

    private void OnAction(InputAction.CallbackContext context)
    {
        switch (context.action.name)
        {
            case "Move":
                Move(context.ReadValue<Vector2>());
                break;
            case "Attack":
                Attack();
                break;
        }
    }
    private void OnEnable()
    {
        playerInput.onActionTriggered += OnAction;
    }
    private void OnDisable()
    {
        playerInput.onActionTriggered -= OnAction;
    }
}
