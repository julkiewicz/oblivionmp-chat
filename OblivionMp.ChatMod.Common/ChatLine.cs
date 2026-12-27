using ReadyM.Api.Idents;
using ReadyM.Api.Multiplayer.Generators;
using ReadyM.Api.Multiplayer.Serialization;

namespace OblivionMp.ChatMod.Common;

[DeriveINetworkSerializable]
public partial struct ChatLine : INetworkSerializable
{
    public ChatLineKind Kind;
    public PlayerId Sender;
    public string Nickname;
    public string Text;

    public static ChatLine FromPlayer(PlayerId sender, string nickname, string text)
        => new() { Kind = ChatLineKind.Player, Sender = sender, Nickname = nickname, Text = text };

    public static ChatLine FromServer(ChatLineKind kind, string text)
        => new() { Kind = kind, Sender = PlayerId.Server, Nickname = string.Empty, Text = text };
}
