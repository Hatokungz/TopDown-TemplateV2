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
        bool IsPerform() => context.performed;
        static bool IsNullReferance(Component component) => component == null;

        switch (context.action.name)
        {
            case "Move":

                if (IsNullReferance(movement))
                    return;

                movement.SetMovementInput(context.ReadValue<Vector2>());

                break;

            case "Interact":

                if (IsNullReferance(health))
                    return;

                if (!IsPerform())
                    return;

                health.Revive(1f);

                break;

            case "Walk":

                if (IsNullReferance(movement))
                    return;

                if (!IsPerform())
                    return;

                movement.ToggleWalk();

                break;

            case "Sprint":

                if (IsNullReferance(movement))
                    return;

                if (!IsPerform())
                    return;

                movement.ToggleSprint();

                break;

            case "Attack":

                if (!IsPerform())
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