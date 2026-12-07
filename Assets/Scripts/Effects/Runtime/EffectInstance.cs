using System;
using UnityEngine;

public class EffectInstance
{
    const float INFINITE_DURATION = -1f;
    private static int nextId;
    private float elapsedTime;


    public string DefinitionId { get; private set; }
    public int Id { get; private set; }
    public EffectType EffectType { get; private set; }
    public AffectedStat AffectedStat { get; private set; }
    public StatModifierType ModifierType { get; private set; }
    public float Value { get; private set; }
    public float Duration { get; private set; }
    public int EffectPriority { get; private set; }
    public float RemainingDuration => Mathf.Max(0, Duration - elapsedTime);
    public bool IsExpired => Duration > 0 && elapsedTime >= Duration;
    public bool IsInfinity => Duration == INFINITE_DURATION;

    internal EffectInstance(
        string definitionId,
        EffectType effectType,
        AffectedStat affectedStat,
        StatModifierType modifierType,
        float value,
        float duration,
        int effectPriority
    )
    {
        DefinitionId = definitionId;
        Id = GetEffectId();
        EffectType = effectType;
        AffectedStat = affectedStat;
        ModifierType = modifierType;
        Value = value;
        Duration = duration;
        EffectPriority = effectPriority;
    }

    internal EffectInstance(string definitionId, EffectDefinition data)
    {

        DefinitionId = definitionId;
        Id = GetEffectId();

        Enum.TryParse(data.effectType, true, out EffectType effectType);
        Enum.TryParse(data.affectedStat, true, out AffectedStat affectedStat);
        Enum.TryParse(data.modifierType, true, out StatModifierType modifierType);

        EffectType = effectType;
        AffectedStat = affectedStat;
        ModifierType = modifierType;
        Value = data.value;
        Duration = data.duration;
        EffectPriority = data.priority;

    }

    public bool Tick(float deltaTime)
    {
        if (deltaTime <= 0 || IsInfinity)
            return false;

        elapsedTime += deltaTime;
        return IsExpired;
    }

    public void RefreshDuration()
    {
        elapsedTime = 0;
    }

    private int GetEffectId()
    {
        return ++nextId;
    }

}
