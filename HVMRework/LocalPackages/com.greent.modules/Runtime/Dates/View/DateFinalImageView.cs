using System.Collections;
using System.Collections.Generic;
using UnityEngine;
using UnityEngine.UI;

namespace GreenT.Modules.Dates.Editor
{
    public class DateFinalImageView : MonoBehaviour
    {
        public Image img;

        public void SetFinalImage(Sprite sprite)
        {
            img.sprite = sprite;
        }
    }
}
