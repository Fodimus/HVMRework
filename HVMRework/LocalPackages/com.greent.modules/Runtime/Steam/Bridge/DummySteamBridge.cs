using System;
using UnityEngine;

namespace GreenT.Modules.Steam
{
    public class DummySteamBridge : ISteamBridge
    {
        private readonly User _user;

        public DummySteamBridge(User user)
        {
            _user = user;
        }
        public void InitAuth(Action<User> onSuccess)
        {
            Debug.Log("Fake steam auth");
            onSuccess(_user);
        }
    }
}