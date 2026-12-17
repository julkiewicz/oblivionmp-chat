# OblivionMP.Chat, both halves. Declarative only, no copying: Get-Mods (readym-gameserver/scripts/AllServerModInfo.ps1)
# reads it. Paths are relative to this folder; $Configuration is the managed configuration, from the caller. A folder
# entry ends in '/' and is copied whole.
@{
    ClientProjects   = @("OblivionMp.ChatMod/OblivionMp.ChatMod.csproj")
    ServerProjects   = @(
        "OblivionMp.ChatMod.Common/OblivionMp.ChatMod.Common.csproj"
        "OblivionMp.ChatMod.Serverside/OblivionMp.ChatMod.Serverside.csproj"
    )
    Manifest         = "Content/manifest.json"
    ClientDir        = "OblivionMp.ChatMod/bin/$Configuration/net10.0"
    ClientFiles      = @(
        "OblivionMp.ChatMod.dll"
        "OblivionMp.ChatMod.Common.dll"
        "web/"
    )
    # Beside them in a build that is not Release.
    ClientDebugFiles = @("OblivionMp.ChatMod.pdb", "OblivionMp.ChatMod.Common.pdb")
    ServerFiles      = @(
        "OblivionMp.ChatMod.Serverside/bin/$Configuration/net10.0/OblivionMp.ChatMod.Serverside.dll"
        "OblivionMp.ChatMod.Serverside/bin/$Configuration/net10.0/OblivionMp.ChatMod.Common.dll"
    )
    # Beside them in a build that is not Release, as in its package.
    ServerDebugFiles = @(
        "OblivionMp.ChatMod.Serverside/bin/$Configuration/net10.0/OblivionMp.ChatMod.Serverside.pdb"
        "OblivionMp.ChatMod.Serverside/bin/$Configuration/net10.0/OblivionMp.ChatMod.Common.pdb"
    )
}
