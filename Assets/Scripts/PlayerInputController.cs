using NUnit.Framework.Internal;
using UnityEngine;
using UnityEngine.InputSystem;

[RequireComponent(typeof(PlayerInput))]
public class PlayerInputController : BaseBehaviour
{
    private PlayerInput playerInput;
    private MovementComponent movement;
    private HealthComponent health;
    private AttackController attack;

    private void Awake()
    {
        playerInput = GetRequiredComponent<PlayerInput>();
    }

    private void Update()
    {
        movement = GetEntityRoot().GetOptionalComponent<MovementComponent>();
        health = GetEntityRoot().GetOptionalComponent<HealthComponent>();
        attack = GetEntityRoot().GetOptionalComponent<AttackController>();
    }

    private void OnActionTriggered(InputAction.CallbackContext context)
    {
        switch (context.action.name)
        {
            case "Move":
                if (movement == null)
                    return;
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
                if (attack == null)
                    return;
                attack.Attack();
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