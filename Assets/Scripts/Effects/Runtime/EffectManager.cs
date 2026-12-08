using System;
using System.Collections.Generic;
using Game.Constants;
using UnityEngine;

public class EffectManager : BaseBehaviour
{
    const string DEFINITIONS_FILE_NAME = "status_effects";
    private Dictionary<string, EffectDefinition> effectDefinitions;
    private Dictionary<string, EffectInstance> activeEffects = new();

    public Dictionary<string, EffectInstance> ActiveEffects => activeEffects;
    public event Action OnEffectChanges;


    private void Awake()
    {
        InitializeEffectDefinitions();
    }
    private void Update()
    {
        UpdateEffectDuration();
    }


    public bool CreateEffect(string defId)
    {
        if (string.IsNullOrEmpty(defId))
            return false;

        EffectDefinition data = GetEffectDefinition(defId);
        if (data == null)
            return false;

        if (!IsValidDefinition(data))
        {
            Debug.LogError($"Invalid effect definition '{data.id}'.", this);
            return false;
        }

        if (activeEffects.TryGetValue(defId, out EffectInstance existing))
        {
            existing?.RefreshDuration();
            return true;
        }

        EffectInstance effect = new(defId, data);
        activeEffects.Add(defId, effect);

        TriggerOnEffectChangesEvent();

        return true;
    }

    public bool DestroyEffect(string defId)
    {
        if (string.IsNullOrEmpty(defId))
            return false;

        if (!activeEffects.Remove(defId))
        {
            Debug.LogWarning($"There isn't effect '{defId}' in active.'");
            return false;
        }

        TriggerOnEffectChangesEvent();

        return true;

    }



    private void TriggerOnEffectChangesEvent()
    {

        OnEffectChanges?.Invoke();

    }

    private void UpdateEffectDuration()
    {

        List<string> expiredEffects = new();

        foreach ((string defId, EffectInstance effect) in activeEffects)
        {

            if (effect.Tick(Time.deltaTime))
            {
                expiredEffects.Add(defId);
            }

        }

        foreach (string defId in expiredEffects)
        {

            if (!activeEffects.Remove(defId))
            {
                Debug.LogWarning($"There isn't effect '{defId}' in active.'");
            }

        }

    }

    private bool IsValidDefinition(EffectDefinition data)
    {
        return
            Enum.TryParse(data.effectType, true, out EffectType effectType) &&
            Enum.IsDefined(typeof(EffectType), effectType) &&

            Enum.TryParse(data.affectedStat, true, out AffectedStat affectedStat) &&
            Enum.IsDefined(typeof(AffectedStat), affectedStat) &&

            Enum.TryParse(data.modifierType, true, out StatModifierType modifierType) &&
            Enum.IsDefined(typeof(StatModifierType), modifierType) &&

            float.IsFinite(data.value) &&
            float.IsFinite(data.duration) &&
            (data.duration == -1f || data.duration > 0f);
    }



    private EffectDefinition GetEffectDefinition(string defId)
    {
        if (effectDefinitions == null ||
            !effectDefinitions.TryGetValue(defId, out EffectDefinition data))
        {
            Debug.LogWarning($"Unknown effect '{defId}'.");
            return null;
        }

        return data;
    }

    private void InitializeEffectDefinitions()
    {
        effectDefinitions = new();

        TextAsset file = LoadAssetFile(DEFINITIONS_FILE_NAME);
        if (file == null)
            return;

        ParseDefinitionsFile(file);
    }

    private TextAsset LoadAssetFile(string fileName)
    {
        TextAsset file = Resources.Load<TextAsset>(fileName);

        if (file == null)
            Debug.LogError($"Missing Assets/Resources/{fileName}.json", this);

        return file;
    }

    private void ParseDefinitionsFile(TextAsset file)
    {
        EffectDatabase database =
            JsonUtility.FromJson<EffectDatabase>(file.text);

        if (database == null || database.effects == null)
        {
            Debug.LogError(
                $"{DEFINITIONS_FILE_NAME}.json must contain an 'effects' array.", this);
            return;
        }

        foreach (EffectDefinition effect in database.effects)
        {
            if (effect == null ||
                string.IsNullOrWhiteSpace(effect.id) ||
                !effectDefinitions.TryAdd(effect.id, effect))
            {
                Debug.LogError(
                    $"Invalid or duplicate effect id '{effect?.id}'.", this);
            }
        }
    }

}
