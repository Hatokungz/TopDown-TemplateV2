using UnityEngine;

public class StatusEffect
{
    const float INFINITE_DURATION = -1f;
    private static int nextId;
    private float elapsedTime;


    public int Id { get; private set; }
    public StatusEffectType EffectType { get; private set; }
    public StatusAffectedStat AffectedStat { get; private set; }
    public StatModifierType ModifierType { get; private set; }
    public float Value { get; private set; }
    public float Duration { get; private set; }
    public int EffectPriority { get; private set; }
    public float RemainingDuration => Mathf.Max(0, Duration - elapsedTime);
    public bool IsExpired => Duration > 0 && elapsedTime >= Duration;
    public bool IsInfinity => Duration == INFINITE_DURATION;



    // Custom
    public StatusEffect(
        StatusEffectType effectType,
        StatusAffectedStat affectedStat,
        StatModifierType modifierType,
        float value,
        float duration,
        int effectPriority
    )
    {
        Id = GetEffectId();
        EffectType = effectType;
        AffectedStat = affectedStat;
        ModifierType = modifierType;
        Value = value;
        Duration = duration;
        EffectPriority = effectPriority;
    }

    public bool Tick(float deltaTime)
    {
        if (deltaTime <= 0 && IsInfinity)
            return false;

        elapsedTime = Mathf.Min(0, Duration - deltaTime);

        if (!IsExpired)
            return false;

        return true;
    }

    private int GetEffectId()
    {
        return ++nextId;
    }

}