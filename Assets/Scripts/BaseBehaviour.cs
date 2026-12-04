using System;
using Unity.VisualScripting;
using UnityEngine;

public class BaseBehaviour : MonoBehaviour
{
    // Required
    protected T GetRequiredComponent<T>() where T : Component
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

    // Optional
    protected T GetOptionalComponent<T>() where T : Component
    {
        TryGetComponent(out T component);
        return component;
    }
    protected T GetOptionalComponentInChildren<T>()
        where T : Component
    {
        return GetComponentInChildren<T>();
    }
}