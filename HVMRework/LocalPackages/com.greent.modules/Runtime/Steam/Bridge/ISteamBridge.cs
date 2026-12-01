using System;

namespace GreenT.Modules.Steam
{
    public interface ISteamBridge
    {
        void InitAuth(Action<User> onSuccess);
    }
}