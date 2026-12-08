public struct StateConfig
{
    public string name;
    public int hashName;
    public int variantCount;
    public int priority;
    public bool flippable;
    public PlaybackMode playbackMode;
    public bool canBeInterrupted;
}


public class LoadedStateConfig
{
    public int priority;
    public bool flippable;
    public PlaybackMode playbackMode;
    public bool canBeInterrupted;
}