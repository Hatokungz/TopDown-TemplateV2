using System;
using Unity.VisualScripting;
using UnityEngine;

public class BaseBehaviour : MonoBehaviour
{
    protected T TryGetComponentSafe<T>() where T : Component
    {
        if (TryGetComponent(out T component))
            return component;

        throw new MissingComponentException(
            $"{name} doesn't have {typeof(T).Name} component."
        );
    }

    protected T TryGetComponentSafeInChildren<T>() where T : Component
    {
        T component = GetComponentInChildren<T>();

        if (component != null)
            return component;

        throw new MissingComponentException(
            $"Child objects of '{name}' do not have a {typeof(T).Name} component."
        );
    }
}