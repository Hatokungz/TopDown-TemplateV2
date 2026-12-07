public class StatusEffect
{
    const float INFINITE_DURATION = -1f;
    private static int[] idCounter = new int[(int)StatusEffectType.Override];
    public int Id { get; private set; }
    public StatusEffectType Type { get; private set; }
    public float Value { get; private set; }
    public int EffectPriority { get; private set; }
    public float Duration { get; private set; }
    public float RemainingDuration => Duration - elapsedTime;
    public float elapsedTime;

    // Prefabs base
    public StatusEffect(StatusEffectData data)
    {
        Id = GetEffectId(data.type);
        Type = data.type;
        Value = data.value;
        Duration = data.duration;
        EffectPriority = data.priority;
    }

    // Normal duration
    public StatusEffect(StatusEffectType type, float value, float duration)
    {
        Id = GetEffectId(type);
        Type = type;
        Value = value;
        Duration = duration;
    }

    // Infinite duration
    public StatusEffect(StatusEffectType type, float value)
        : this(type, value, INFINITE_DURATION)
    {
    }

    // Override with duration
    public StatusEffect(int priority, float value, float duration)
    {
        Id = GetEffectId(StatusEffectType.Override);
        Type = StatusEffectType.Override;
        Value = value;
        Duration = duration;
        EffectPriority = priority;
    }

    // Override without duration
    public StatusEffect(int priority, float value)
        : this(priority, value, INFINITE_DURATION)
    {
    }

    private int GetEffectId(StatusEffectType type)
    {
        return ++idCounter[(int)type];
    }

}