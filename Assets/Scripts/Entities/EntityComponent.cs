using UnityEngine;

public class EntityComponent : BaseBehaviour
{
    // This Is Entity Identifier Component
    [Header("Entity Settings")]
    [SerializeField] private string entityName;

    public string Name => entityName;
}