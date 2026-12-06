class SmartCTFTimeMessage extends TimeMessage;

static simulated function ClientReceive(PlayerPawn P, optional int Switch,
    optional PlayerReplicationInfo RelatedPRI_1, optional PlayerReplicationInfo RelatedPRI_2,
    optional Object OptionalObject)
{
    class'TimeMessage'.static.ClientReceive(P,Switch,RelatedPRI_1,RelatedPRI_2,OptionalObject);
    if (Switch!=5 || class'TimeMessage'.default.TimeSound[5]!=None) return;
    if (P.ViewTarget!=None) P.ViewTarget.PlaySound(sound'Announcer.CD30Sec');
    else P.ClientPlaySound(sound'Announcer.CD30Sec',,True);
}
