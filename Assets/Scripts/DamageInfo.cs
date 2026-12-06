using UnityEngine;

public class DamageInfo
{
    public EntityComponent Sender { get; private set; }
    public float Amount { get; private set; }
    public DamageInfo(EntityComponent _sender, float _amount)
    {
        Sender = _sender;
        Amount = _amount;
    }
}