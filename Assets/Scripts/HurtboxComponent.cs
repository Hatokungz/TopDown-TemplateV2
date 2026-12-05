using System;
using UnityEngine;

[RequireComponent(typeof(Collider2D))]
public class HurtboxComponent : BaseBehaviour
{
    private EntityComponent owner;
    public event Action<DamageInfo> OnDamaged;
    
    private void Awake() => owner = GetRequiredComponentInParent<EntityComponent>();
    public void ReceiveDamage(DamageInfo damageInfo)
    {
        if (damageInfo == null)
            return;
        if (damageInfo.sender == owner)
            return;

        OnDamaged?.Invoke(damageInfo);
    }
}