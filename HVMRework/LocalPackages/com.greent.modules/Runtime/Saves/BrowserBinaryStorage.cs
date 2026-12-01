#if UNITY_WEBGL && !UNITY_EDITOR
using System;
using System.IO;
using System.Runtime.InteropServices;
using System.Runtime.Serialization;
using System.Threading.Tasks;
using AOT;

namespace GreenT.Modules.Saves
{
    internal static class BrowserBinaryStorage
    {
        delegate void Completion(IntPtr request, int status, IntPtr payload, int length);
        static readonly Completion OnCompleted = Complete;

        [DllImport("__Internal")]
        static extern void GreenT_BinaryRead(string key, IntPtr request, Completion completion);
        [DllImport("__Internal")]
        static extern void GreenT_BinaryWrite(string key, byte[] bytes, int length, IntPtr request, Completion completion);

        public static Task<byte[]> ReadAsync(string key) => Execute(key, null);
        public static Task WriteAsync(string key, byte[] bytes) => Execute(key, bytes);

        static Task<byte[]> Execute(string key, byte[] bytes)
        {
            var completion = new TaskCompletionSource<byte[]>(TaskCreationOptions.RunContinuationsAsynchronously);
            GCHandle request = GCHandle.Alloc(completion);
            try
            {
                // Once issued, await commit/abort, even if the UI owner is cancelled.
                if (bytes == null) GreenT_BinaryRead(key, GCHandle.ToIntPtr(request), OnCompleted);
                else GreenT_BinaryWrite(key, bytes, bytes.Length, GCHandle.ToIntPtr(request), OnCompleted);
            }
            catch (Exception exception)
            {
                request.Free();
                completion.TrySetException(exception);
            }
            return completion.Task;
        }

        [MonoPInvokeCallback(typeof(Completion))]
        static void Complete(IntPtr context, int status, IntPtr payload, int length)
        {
            GCHandle request = GCHandle.FromIntPtr(context);
            var completion = (TaskCompletionSource<byte[]>)request.Target;
            request.Free();
            if (status == 1) { completion.TrySetResult(null); return; }
            if (status != 0)
            {
                string message = Marshal.PtrToStringUTF8(payload);
                completion.TrySetException(status == 3
                    ? new SerializationException(message)
                    : new IOException("Binary storage: " + message));
                return;
            }
            byte[] bytes = new byte[length];
            if (length != 0) Marshal.Copy(payload, bytes, 0, length);
            completion.TrySetResult(bytes);
        }
    }
}
#endif
