import { ErrorEvent, MessageEvents, ThreadWorkerGlobalScope, worker } from '@kit.ArkTS';

const workerPort: ThreadWorkerGlobalScope = worker.workerPort;

/**
 * Defines the event handler to be called when the worker thread receives a message sent by the host thread.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessage = (event: MessageEvents) => {
  let data: string = event.data;
  console.info('workerPort onmessage is: ', JSON.stringify(data));

  // 向宿主线程发送消息
  workerPort.postMessage(data);

  //销毁Worker线程，终止Worker接收消息
  setTimeout(()=>{
    workerPort.close()
  },500)
};
/**
 * Defines the event handler to be called when the worker receives a message that cannot be deserialized.
 * The event handler is executed in the worker thread.
 *
 * @param event message data
 */
workerPort.onmessageerror = (event: MessageEvents) => {
  console.error('workerPort onmessageerror');
};

/**
 * Defines the event handler to be called when an exception occurs during worker execution.
 * The event handler is executed in the worker thread.
 *
 * @param event error message
 */
workerPort.onerror = (event: ErrorEvent) => {
  console.error('workerPort onerror err is: ', event.message);
};