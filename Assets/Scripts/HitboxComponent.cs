using UnityEngine;

[RequireComponent(typeof(Collider2D))]
public class HitboxComponent : BaseBehaviour
{
    private DamageInfo damageInfo = new DamageInfo();

    private void Awake()
    {
        Collider2D collider = GetComponent<Collider2D>();
        collider.isTrigger = true;
        damageInfo.amount = 10f;
    }
    private void OnTriggerEnter2D(Collider2D other)
    {
        if (other.TryGetComponent(out HurtboxComponent hurtbox))
        {
            hurtbox.ReceiveDamage(damageInfo);
        }
    }
}