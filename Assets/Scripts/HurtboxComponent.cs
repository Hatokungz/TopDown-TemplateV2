using System;
using UnityEngine;

[RequireComponent(typeof(Collider2D))]
public class HurtboxComponent : BaseBehaviour
{
    public event Action<DamageInfo> OnDamaged;

    public void ReceiveDamage(DamageInfo damageInfo)
    {
        OnDamaged?.Invoke(damageInfo);
    }
}