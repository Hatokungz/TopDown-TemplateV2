using UnityEngine;

[CreateAssetMenu(menuName = "Status Effect")]
public class StatusEffectData : ScriptableObject
{
    public StatusEffectName effectName;
    public StatusEffectType type;
    public float value;
    public float duration;
    public int priority;
}
