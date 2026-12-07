using System.Collections.Generic;
using UnityEngine;

[CreateAssetMenu(menuName = "Status Effect Database")]
public class StatusEffectDataBase : ScriptableObject
{
    [SerializeField]
    private List<StatusEffectData> effects = new();

    public IReadOnlyList<StatusEffectData> Effects => effects;

    public StatusEffect GetEffect(StatusEffectName name)
    {
        return new StatusEffect(effects.Find(effect => effect.effectName == name));
    }
}