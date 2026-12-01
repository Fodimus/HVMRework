using System;
using System.Collections.Generic;
using System.Linq;
using System.Threading;
using Cysharp.Threading.Tasks;

namespace GreenT.Modules.Net
{
    /// <summary>
    /// Базовый процессор POST запросов с поддержкой множественных слушателей.
    /// Управляет подпиской на IPostRequest и распределяет ответы по слушателям с учётом приоритета.
    /// </summary>
    /// <typeparam name="T">Тип ответа (должен наследоваться от Response)</typeparam>
    public class PostRequestProcessor<T> : IDisposable where T : Response
    {
        IPostRequest<T> postRequest;
        CancellationTokenSource requestOwner;
        bool disposed;
        Dictionary<Action<T>, int> processorDictionary;
        List<Action<Exception>> exceptionProcessorList;
        IEnumerable<Action<T>> sortedProcessors;

        public PostRequestProcessor(IPostRequest<T> postRequest)
        {
            this.postRequest = postRequest;
            processorDictionary = new Dictionary<Action<T>, int>();
            sortedProcessors = processorDictionary.OrderBy(_pair => _pair.Value).Select(_pair => _pair.Key);
            exceptionProcessorList = new List<Action<Exception>>();
        }

        /// <summary>
        /// Выполняет POST запрос с указанными параметрами
        /// </summary>
        protected void PostRequest(IDictionary<string, string> requestParameters)
        {
            if (disposed) throw new ObjectDisposedException(GetType().Name);
            requestOwner?.Cancel();
            var owner = new CancellationTokenSource();
            requestOwner=owner;
            Execute(requestParameters,owner).Forget(UnityEngine.Debug.LogException);
        }
        async UniTask Execute(IDictionary<string,string> parameters,CancellationTokenSource owner)
        {
            try
            {
                var response=await postRequest.Post(parameters,owner.Token);
                owner.Token.ThrowIfCancellationRequested();
                ProcessResponse(response);
                OnCompleted();
            }
            catch(OperationCanceledException) when(owner.IsCancellationRequested) { OnCancel(); }
            catch(Exception error) { OnError(error); }
            finally { if(ReferenceEquals(requestOwner,owner)) requestOwner=null; owner.Dispose(); }
        }

        protected virtual void OnCancel() { }
        protected virtual void OnCompleted() { }

        protected virtual void OnError(Exception exception)
        {
            exception.SendException("PostRequestProcessor error");

            foreach(var processor in exceptionProcessorList.ToArray())
            {
                processor.Invoke(exception);
            }
        }

        protected virtual void ProcessResponse(T response)
        {
            foreach (var action in sortedProcessors.ToArray())
            {
                action.Invoke(response);
            }
        }

        /// <summary>
        /// Добавляет слушателя ответов с приоритетом (меньше = раньше выполнится)
        /// </summary>
        public void AddListener(Action<T> responseProcessor, int order = 0)
        {
            processorDictionary[responseProcessor] = order;
            sortedProcessors = processorDictionary.OrderBy(_pair => _pair.Value).Select(_pair => _pair.Key);
        }

        public void AddExceptionListener(Action<Exception> exceptionProcessor)
        {
            exceptionProcessorList.Add(exceptionProcessor);
        }

        public void RemoveListener(Action<T> responseProcessor)
        {
            processorDictionary.Remove(responseProcessor);
            sortedProcessors = processorDictionary.OrderBy(_pair => _pair.Value).Select(_pair => _pair.Key);
        }

        public void RemoveExceptionListener(Action<Exception> exceptionProcessor)
        {
            exceptionProcessorList.Remove(exceptionProcessor);
        }

        public void AddListener(Action<T> responseProcessor, Action<Exception> exceptionProcessor, int order = 0)
        {
            AddListener(responseProcessor, order);
            AddExceptionListener(exceptionProcessor);
        }

        public bool Contains(Action<T> responseProcessor)
            => processorDictionary.ContainsKey(responseProcessor);

        public virtual void Dispose()
        {
            disposed=true;
            requestOwner?.Cancel();
        }
    }
}
