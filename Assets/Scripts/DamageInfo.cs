using UnityEngine;

public class DamageInfo
{
    public EntityComponent sender { get; private set; }
    public float amount { get; private set; }
    public DamageInfo(EntityComponent _sender, float _amount)
    {
        sender = _sender;
        amount = _amount;
    }
}