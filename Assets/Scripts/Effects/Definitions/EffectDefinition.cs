using System;

[Serializable]
public class EffectDefinition
{
    public string id;
    public string effectType;
    public string affectedStat;
    public string modifierType;
    public float value;
    public float duration;
    public int priority;
}
