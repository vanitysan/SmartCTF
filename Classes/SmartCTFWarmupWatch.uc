class SmartCTFWarmupWatch extends SpawnNotify;

var Mutator Providers[8];
var int ProviderCount;
var bool bOverflow;

simulated function PostBeginPlay()
{
    local Mutator M;
    Super.PostBeginPlay();
    foreach AllActors(class'Mutator', M) SpawnNotification(M);
}

simulated event Actor SpawnNotification(Actor A)
{
    local int I;
    if (A.IsA('MutWarmup') || A.IsA('UTPure'))
    {
        for (I=0; I<ProviderCount; I++)
            if (Providers[I]==None || Providers[I]==A) break;
        if (I<ArrayCount(Providers))
        {
            Providers[I]=Mutator(A);
            ProviderCount=Max(ProviderCount,I+1);
        }
        else bOverflow=True;
    }
    return A;
}

function bool InWarmup(Mutator M)
{
    if (M==None || M.bDeleteMe) return False;
    if (M.IsA('MutWarmup')) return M.GetPropertyText("bInWarmup") ~= "True";
    if (M.IsA('UTPure')) return M.GetPropertyText("zzbWarmupPlayers") ~= "True";
    return False;
}

function bool Active()
{
    local Mutator M;
    local int I;
    for (I=0; I<ProviderCount; I++)
        if (InWarmup(Providers[I])) return True;
    if (bOverflow)
        foreach AllActors(class'Mutator', M) if (InWarmup(M)) return True;
    return False;
}

defaultproperties
{
    ActorClass=class'Engine.Mutator'
    RemoteRole=ROLE_None
}
