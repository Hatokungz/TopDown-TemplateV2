using System.Collections.Generic;

public interface IStatusEffectTargetable
{
    public IReadOnlyDictionary<int, StatusEffect> StatusEffects { get; }
    void AddEffect(StatusEffect effect);
    void RemoveEffect(StatusEffect effect);
}