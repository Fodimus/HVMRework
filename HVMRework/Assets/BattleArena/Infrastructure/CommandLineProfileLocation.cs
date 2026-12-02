using System;
using System.IO;
using BattleArena.Ports;
using UnityEngine;

namespace BattleArena.Infrastructure
{
    // Resolves the profile folder from the command line, the only place this key is read:
    //   -arena-profile <guid>    another player's profile next to the main one.
    public sealed class CommandLineProfileLocation : IProfileLocation
    {
        public CommandLineProfileLocation() : this(Environment.GetCommandLineArgs(), Application.persistentDataPath)
        {
        }

        public CommandLineProfileLocation(string[] args, string persistentPath)
        {
            // Resolved on first use, so a malformed -arena-profile surfaces where the game reads the profile
            // (its error page) rather than while the container is being built.
            directory = new Lazy<string>(() => Resolve(args ?? Array.Empty<string>(), persistentPath));
        }

        private readonly Lazy<string> directory;

        public string Directory => directory.Value;

        private static string Resolve(string[] args, string persistentPath)
        {
            for (int i = 0; i < args.Length; i++)
                if (args[i] == "-arena-profile")
                {
                    if (i + 1 == args.Length || !Guid.TryParse(args[i + 1], out var playerId))
                        throw new InvalidOperationException("После -arena-profile укажите идентификатор профиля в формате GUID.");
                    return Path.Combine(persistentPath, "BattleArenaProfiles", playerId.ToString("N"));
                }
            return Path.Combine(persistentPath, "BattleArena");
        }
    }
}
