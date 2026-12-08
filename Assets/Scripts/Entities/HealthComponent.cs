using System;
using UnityEngine;

public class HealthComponent : BaseBehaviour, IDamagable, IHealable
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
    public event Action OnDeath;
    public event Action OnRevive;
    public event Action OnDamageRecived;
    public event Action OnHealRecived;

    private void Awake()
    {
        InitialHealth();
    }
    private void OnEnable()
    {

        if (TryGetComponentInChildren(out HurtboxComponent hurtbox))
        {
            hurtbox.OnHitReceived += HandleReveivedDamage;
        }

    }
    private void OnDisable()
    {

        if (TryGetComponentInChildren(out HurtboxComponent hurtbox))
        {
            hurtbox.OnHitReceived -= HandleReveivedDamage;
        }

    }
    private void HandleReveivedDamage(DamageInfo damageInfo)
    {
        ApplyDamage(damageInfo.Amount);
    }
    private void InitialHealth()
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

    public bool ApplyDamage(float amount)
    {
        if (!CanRecieveDamage || IsDead)
            return false;
        if (!IsPositiveFinite(amount))
            return false;

        CurrentHealth = Mathf.Max(CurrentHealth - amount, 0);
        OnDamageRecived?.Invoke();
        if (IsDead)
            OnDeath?.Invoke();
        return true;
    }
    public bool ApplyHeal(float amount)
    {
        if (!CanRecieveHeal || IsDead || IsFullHealth)
            return false;
        if (!IsPositiveFinite(amount))
            return false;

        CurrentHealth = Mathf.Min(CurrentHealth + amount, maxHealth);
        OnHealRecived?.Invoke();
        return true;
    }
    public bool IncreaseMaxHealth(float amount)
    {
        if (!IsPositiveFinite(amount) || maxHealth >= maximumMaxHealth)
            return false;

        maxHealth = Mathf.Min(maxHealth + amount, maximumMaxHealth);
        return true;
    }
    public bool DecreaseMaxHealth(float amount)
    {
        if (!IsPositiveFinite(amount) || maxHealth <= minimumMaxHealth)
            return false;

        maxHealth = Mathf.Max(maxHealth - amount, minimumMaxHealth);
        CurrentHealth = Mathf.Min(CurrentHealth, maxHealth);
        return true;
    }
    public bool Revive(float amount = 1)
    {
        if (!CanRecieveHeal || IsAlive)
            return false;
        if (!IsPositiveFinite(amount))
            return false;

        maxHealth = Mathf.Max(minimumMaxHealth, maxHealth);
        CurrentHealth = Mathf.Min(CurrentHealth + amount, maxHealth);
        OnRevive?.Invoke();
        return true;
    }
}