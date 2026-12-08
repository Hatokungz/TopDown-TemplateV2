using System;
using Unity.VisualScripting;
using UnityEngine;

public class BaseBehaviour : MonoBehaviour
{
    // TryGet-
    public bool TryGetComponentInChildren<T>(out T component) where T : Component
    {
        component = GetComponentInChildren<T>();
        return component != null;
    }
    protected bool TryGetComponentInParent<T>(out T component) where T : Component
    {
        component = GetComponentInParent<T>();
        return component != null;
    }

    // Required
    public T GetRequiredComponent<T>() where T : Component
    {
        if (TryGetComponent(out T component))
            return component;

        throw new MissingComponentException(
            $"{name} doesn't have a required {typeof(T).Name} component."
        );
    }
    protected T GetRequiredComponentInChildren<T>()
        where T : Component
    {
        T component = GetComponentInChildren<T>();

        if (component != null)
            return component;

        throw new MissingComponentException(
            $"Child objects of '{name}' do not have a required {typeof(T).Name} component."
        );
    }
    protected T GetRequiredComponentInParent<T>()
    where T : Component
    {
        T component = GetComponentInParent<T>();

        if (component != null)
            return component;

        throw new MissingComponentException(
            $"Child objects of '{name}' do not have a required {typeof(T).Name} component."
        );
    }

    // Optional
    public T GetOptionalComponent<T>() where T : Component
    {
        TryGetComponent(out T component);
        return component;
    }
    protected T GetOptionalComponentInChildren<T>()
        where T : Component
    {
        return GetComponentInChildren<T>();
    }
    protected T GetOptionalComponentInParent<T>()
        where T : Component
    {
        return GetComponentInParent<T>();
    }

    // Misc.
    protected bool IsPositiveFinite(float number) => (number > 0 && float.IsFinite(number));
    protected BaseBehaviour GetEntityRoot()
    {

        EntityComponent entityId = GetComponentInParent<EntityComponent>();

        if (entityId == null)
        {
            return null;
        }

        return entityId.GetComponent<BaseBehaviour>();

    }
    protected BaseBehaviour EntityRoot => GetEntityRoot();

    public EntityComponent GetEntity()
    {
        EntityComponent entityComponent = GetComponentInParent<EntityComponent>();

        if (entityComponent == null)
        {
            return null;
        }

        return entityComponent;
    }
}