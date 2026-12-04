using System;
using UnityEngine;

public class HealthComponent : BaseBehaviour, IDamageable, IHealable
{
    [Header("Health Settings")]
    [SerializeField] private float initialHealth = 20f;
    private float maxHealth;
    private const float minimumMaxHealth = 1f;
    private const float maximumMaxHealth = 1000f;
    public float CurrentHealth { get; private set; }
    public bool CanRecieveDamage { get; private set; } = true;
    public bool CanRecieveHeal { get; private set; } = true;
    public bool IsAlive => CurrentHealth > 0;
    public bool IsDead => CurrentHealth <= 0;
    public bool IsFullHealth => CurrentHealth >= maxHealth;
    public event Action<bool, bool> OnDeath;
    public event Action<bool, bool> OnRevive;

    private void Awake()
    {
        if (float.IsNaN(initialHealth) || float.IsInfinity(initialHealth))
        {
            Debug.LogWarning(
                $"Started base health is invalid type value. Return to default value. (20)"
            );
            initialHealth = 20f;
        }
        initialHealth = Mathf.Clamp(initialHealth, minimumMaxHealth, maximumMaxHealth);
        CurrentHealth = initialHealth;
        maxHealth = initialHealth;
    }
    private void OnEnable()
    {
        HurtboxComponent hurtbox = GetComponentInChildren<HurtboxComponent>();
        if (hurtbox != null)
        {
            hurtbox.OnDamaged += HandleReveivedDamage;
        }
    }
    private void OnDisable()
    {
        HurtboxComponent hurtbox = GetComponentInChildren<HurtboxComponent>();
        if (hurtbox != null)
        {
            hurtbox.OnDamaged -= HandleReveivedDamage;
        }
    }
    private void HandleReveivedDamage(DamageInfo damageInfo)
    {
        ApplyDamage(damageInfo.amount);
    }
    private bool IsInvalidAmount(float number) => (number <= 0 || !float.IsFinite(number));

    public bool ApplyDamage(float amount)
    {
        if (!CanRecieveDamage || IsDead)
            return false;
        if (IsInvalidAmount(amount))
            return false;

        CurrentHealth = Mathf.Max(CurrentHealth - amount, 0);
        if (IsDead)
            OnDeath?.Invoke(IsDead, IsAlive);
        return true;
    }
    public bool ApplyHeal(float amount)
    {
        if (!CanRecieveHeal || IsDead || IsFullHealth)
            return false;
        if (IsInvalidAmount(amount))
            return false;

        CurrentHealth = Mathf.Min(CurrentHealth + amount, maxHealth);
        return true;
    }
    public bool IncreaseMaxHealth(float amount)
    {
        if (IsInvalidAmount(amount) || maxHealth >= maximumMaxHealth)
            return false;

        maxHealth = Mathf.Min(maxHealth + amount, maximumMaxHealth);
        return true;
    }
    public bool DecreaseMaxHealth(float amount)
    {
        if (IsInvalidAmount(amount) || maxHealth <= minimumMaxHealth)
            return false;

        maxHealth = Mathf.Max(maxHealth - amount, minimumMaxHealth);
        CurrentHealth = Mathf.Min(CurrentHealth, maxHealth);
        return true;
    }
    public bool Revive(float amount = 1)
    {
        if (!CanRecieveHeal || IsAlive)
            return false;
        if (IsInvalidAmount(amount))
            return false;

        maxHealth = Mathf.Max(minimumMaxHealth, maxHealth);
        CurrentHealth = Mathf.Min(CurrentHealth + amount, maxHealth);
        OnRevive?.Invoke(IsDead, IsAlive);
        return true;
    }
}

public interface IDamageable
{
    bool ApplyDamage(float amount);
}

public interface IHealable
{
    bool ApplyHeal(float amount);
}