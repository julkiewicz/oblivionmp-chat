using ReadyM.Api.DI;
using ReadyM.SDK.Attributes;

namespace OblivionMp.ChatMod.Serverside;

[ModEntry]
internal sealed partial class Mod
{
    private void Register(IDependencyRegistrar services)
    {
        // The handlers' own instance, so a mod that depends on chat sends through the one the clients talk to
        services.RegisterMapping<IChat, ChatRpcHandlers>();
    }
}
