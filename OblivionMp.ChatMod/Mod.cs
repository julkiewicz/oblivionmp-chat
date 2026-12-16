using ReadyM.Api.DI;
using ReadyM.Cef.Rpc;
using ReadyM.SDK.Attributes;

namespace OblivionMp.ChatMod;

[ModEntry]
internal sealed partial class Mod
{
    private static void Register(IDependencyContainer services)
    {
        services.RegisterSingleton<ChatPageMessages>();
        services.RegisterMapping<ICefRpcHandler, ChatPageMessages>();

        // The overlay's own instance, so a mod that depends on chat talks to the one on screen
        services.RegisterMapping<IChat, ChatOverlay>();
    }
}