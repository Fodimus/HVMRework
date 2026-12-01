using System;
using System.Collections.Generic;
using System.Linq;
using UnityEngine;

namespace GreenT.Modules.Dates
{
    [CreateAssetMenu(fileName = "DatesSounds", menuName = "SlutSquad/Sound/DatesSounds")]
    public class DatesSoundsProvider : ScriptableObject
    {
        [SerializeField] private DateSoundsConfig[] _dateSoundsConfigs;


        public DateSoundsConfig TryGetDateSoundsConfig(int dateID)
            => _dateSoundsConfigs.FirstOrDefault(x => x.DateID == dateID);
    }

    [Serializable]
    public class DateSoundsConfig
    {
        [field: SerializeField] public int DateID { get; private set; }
        [field: SerializeField] public DateStepSoundSequence[] DateStepSounds { get; private set; }
    }
    
    [Serializable]
    public class DateStepSoundSequence
    {
        [field: SerializeField] public int StepID { get; private set; }
        [field: SerializeField] public DateStepSoundConfig[] Sounds;
    }

    [Serializable]
    public class DateStepSoundConfig
    {
        [field: SerializeField] public bool IsBackground { get; private set; }
        [field: SerializeField] public bool IsLoop { get; private set; }
        [field: SerializeField] public SoundSo SoundSo { get; private set; }
        [field: SerializeField] public float Cooldown { get; private set; }
    }
}