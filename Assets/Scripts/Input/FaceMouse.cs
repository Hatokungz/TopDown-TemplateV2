using UnityEngine;
using UnityEngine.InputSystem;

public class FaceMouse : BaseBehaviour
{
    private Camera mainCamera;

    private void Awake()
    {
        // Cache the main camera so we don't have to search for it every frame.
        mainCamera = Camera.main;
    }

    private void Update()
    {
        // Stop if the camera or mouse device is unavailable.
        if (mainCamera == null || Mouse.current == null)
            return;

        // Get the mouse position in screen coordinates (pixels).
        Vector2 mousePosition = Mouse.current.position.ReadValue();

        // Calculate the depth between the camera and this object.
        // ScreenToWorldPoint needs this distance to convert screen coordinates into world coordinates.
        float cameraDistance = transform.position.z - mainCamera.transform.position.z;

        // Convert the mouse position from screen space into world space.
        Vector3 mouseWorldPosition = mainCamera.ScreenToWorldPoint(
            new Vector3(mousePosition.x, mousePosition.y, cameraDistance)
        );

        // Subtract the object's position from the mouse position
        // to get a direction vector pointing toward the mouse.
        Vector2 direction = mouseWorldPosition - transform.position;

        // Only rotate if the mouse isn't at exactly the same position as this object.
        if (direction.sqrMagnitude > 0f)
        {
            // Calculate the angle of the direction vector using Atan2.
            // Atan2 returns radians, so convert them into degrees for Unity's rotation.
            float angle = Mathf.Atan2(direction.y, direction.x) * Mathf.Rad2Deg;

            // Rotate around the Z axis to make the object face the mouse.
            // Assumes the sprite's default facing direction is +X (right).
            transform.rotation = Quaternion.Euler(0f, 0f, angle);
        }
    }
}
