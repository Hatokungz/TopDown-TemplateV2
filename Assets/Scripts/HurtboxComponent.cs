using System;
using UnityEngine;

[RequireComponent(typeof(Collider2D))]
public class HurtboxComponent : BaseBehaviour
{
    private EntityComponent owner;
    public event Action<DamageInfo> OnDamaged;

    private void Awake()
    {
        owner = GetEntityRoot().GetComponent<EntityComponent>();
    }
    public void ReceiveDamage(DamageInfo damageInfo)
    {
        if (damageInfo == null)
            return;
        if (damageInfo.Sender == owner)
            return;

        OnDamaged?.Invoke(damageInfo);
    }
}