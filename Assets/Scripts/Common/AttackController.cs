using System;
using UnityEngine;

public class AttackController : BaseBehaviour
{
    public event Action OnAttack;

    public void Attack()
    {
        OnAttack?.Invoke();
    }
}