class SmartCTFFlagCheckerInventory extends Inventory;

function Destroyed()
{
    local Pawn Carrier, P;
    local CTFFlag F;
    local bool Dropped;
    Carrier=Pawn(Owner);
    if (Role==ROLE_Authority && Carrier!=None && Carrier.PlayerReplicationInfo!=None
        && Level.Game!=None && !Level.Game.bGameEnded)
    {
        // Pawn.Destroyed unlinks the pawn, then destroys its inventory before Logout.
        // Death and inventory replacements leave the pawn in the list.
        for (P=Level.PawnList; P!=None && P!=Carrier; P=P.NextPawn) {}
        if (P==None)
        {
            foreach AllActors(class'CTFFlag',F)
                if (F.Holder==Carrier && F.IsInState('Held'))
                {
                    F.Drop(0.5*Carrier.Velocity);
                    Dropped=True;
                }
            if (Dropped)
                BroadcastMessage(Carrier.PlayerReplicationInfo.PlayerName @ "had the flag but disconnected. Flag is dropped!");
        }
    }
    Super.Destroyed();
}

defaultproperties
{
    bGameRelevant=True
    bHeldItem=True
    bHidden=True
}
