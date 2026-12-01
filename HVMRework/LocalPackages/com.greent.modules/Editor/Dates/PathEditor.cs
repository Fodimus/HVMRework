#if DOTWEEN_EDITOR_PREVIEW
using DG.DOTweenEditor;
#endif
using DG.Tweening;
using DG.Tweening.Plugins.Core.PathCore;
using GreenT.Modules.Dates.Editor;
using UnityEditor;
using UnityEngine;
using System.Collections.Generic;
using System.Linq;

namespace GreenT.Modules.Dates.Focus
{
    public static class PathEditor
    {
        private const float DeleteTreshold = 10;

        private static List<Vector3> _activePath;

        private static Vector3[] _previewWaypoints;

        private static bool _editorActive = false;
        
        public static void EditPath(List<Vector3> path)
        {
            EditorAnimationPreviewPlayer.StartPreview();
            _activePath = path;
            if (path.Count > 0)
                UpdatePreview();

            _editorActive = true;
        }

        public static List<Vector3> SavePath()
        {
            EditorAnimationPreviewPlayer.StopPreview();
            return _activePath;
        }

        public static void StopEdit()
        {
            _activePath = null;
            _editorActive = false;
            _previewWaypoints = null;
        }

        private static void UpdatePreview()
        {
            var previewTween = PathPreviewer.Instance.GetPreviewPath(_activePath);
            previewTween.ForceInit();
            previewTween.Pause();
#if DOTWEEN_EDITOR_PREVIEW
            DOTweenEditorPreview.PrepareTweenForPreview(previewTween);
#endif

            _previewWaypoints = previewTween.PathGetDrawPoints(8);
        }

        [DrawGizmo(GizmoType.Selected | GizmoType.Active | GizmoType.NonSelected)]
        private static void Draw(PathPreviewer pathPreviewer, GizmoType gizmoType)
        {
            if(!_editorActive)
                return;
            if (_activePath == null || _activePath.Count == 0)
                return;

            DrawWaypoints();
        }

        [UnityEditor.Callbacks.DidReloadScripts]
        private static void ListenToInput()
        {
            SceneView.duringSceneGui += UpdateInputs;
        }

        private static void UpdateInputs(SceneView sceneView)
        {
            if(!_editorActive)
                return;
            UpdateHandles();
            if (Event.current.keyCode == KeyCode.LeftControl && Event.current.type == EventType.KeyUp)
            {
                _activePath.Add(GetMousePosition());
                UpdatePreview();
            }

            if (Event.current.keyCode == KeyCode.LeftShift && Event.current.type == EventType.KeyUp)
            {
                DeleteClosestToMousePosition();
                UpdatePreview();
            }
        }

        private static void DeleteClosestToMousePosition()
        {
            var toDelete = _activePath.First(x => Vector2.Distance(GetMousePosition(), x) <= DeleteTreshold);
            _activePath.Remove(toDelete);
        }

        private static Vector3 GetMousePosition()
        {
            Vector3 mousePosition = Event.current.mousePosition;
            mousePosition.y = SceneView.currentDrawingSceneView.camera.pixelHeight - mousePosition.y;
            mousePosition = SceneView.currentDrawingSceneView.camera.ScreenToWorldPoint(mousePosition);
            mousePosition.z = 0;
            return mousePosition;
        }

        private static void DrawWaypoints()
        {
            Gizmos.color = Color.white;

            for (int i = 1; i < _previewWaypoints.Length; i++)
            {
                Gizmos.DrawLine(_previewWaypoints[i - 1], _previewWaypoints[i]);
            }
        }

        private static void UpdateHandles()
        {
            Handles.color = Color.red;

            if (_activePath == null || _activePath.Count == 0)
                return;

            for (int i = 0; i < _activePath.Count; i++)
            {
                var handlePosition = _activePath[i];

                var newPos = Handles.PositionHandle(handlePosition, Quaternion.identity);

                if (newPos != handlePosition)
                {
                    _activePath[i] = newPos;
                    UpdatePreview();
                }
            }
        }
    }
}