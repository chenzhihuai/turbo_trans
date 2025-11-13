import { http, socket } from '@kit.NetworkKit';
import { BusinessError } from '@kit.BasicServicesKit';
import { TJSON } from '@hadss/turbo-trans-json';
import { SerializableTestClass } from 'sampleentry/ets/model/sendableCase/SerializableTestClass';
import { lang } from '@kit.ArkTS';

export class SocketInfo {
  public message: ArrayBuffer = new ArrayBuffer(1);
  public remoteInfo: socket.SocketRemoteInfo = {} as socket.SocketRemoteInfo;
}

export class tcpServerClass {
  private static instance: tcpServerClass = new tcpServerClass();
  // 创建一个TCPSocketServer连接，返回一个TCPSocketServer对象。
  public tcpServer: socket.TCPSocketServer = socket.constructTCPSocketServerInstance();

  public static getInstance(): tcpServerClass {
    return tcpServerClass.instance;
  }

  public createListen() {
    // 绑定本地IP地址和端口，进行监听。
    let ipAddress: socket.NetAddress = {} as socket.NetAddress;
    ipAddress.address = '127.0.0.1';
    ipAddress.port = 8080;
    tcpServerClass.getInstance()
      .tcpServer
      .listen(ipAddress)
      .then(() => {
        console.info('tcpServer listen success');
      })
      .catch((err: BusinessError) => {
        console.error('tcpServer listen fail');
      });
  }

  public createConnect(serializableObj: lang.ISendable) {
    // 订阅TCPSocketServer的connect事件，客户端与服务端建立连接后，返回一个TCPSocketConnection对象，用于与客户端通信。
    tcpServerClass.getInstance()
      .tcpServer.on('connect', (client: socket.TCPSocketConnection) => {
      // client即为建立连接后获取到的连接对象，可以通过该对象订阅TCPSocketConnection相关的事件。
      client.on('close', () => {
        console.info('tcpServer on close success');
      });
      client.on('message', (value: SocketInfo) => {
        let buffer = value.message;
        let dataView = new DataView(buffer);
        let str = '';
        for (let i = 0; i < dataView.byteLength; ++i) {
          str += String.fromCharCode(dataView.getUint8(i));
        }
        console.info('tcpServer received message--:' + str);
        console.info('tcpServer received address--:' + value.remoteInfo.address);
        console.info('tcpServer received family--:' + value.remoteInfo.family);
        console.info('tcpServer received port--:' + value.remoteInfo.port);
        console.info('tcpServer received size--:' + value.remoteInfo.size);

        // 向客户端发送数据。
        let tcpSendOptions: socket.TCPSendOptions = {} as socket.TCPSendOptions;
        tcpSendOptions.data = buildHttpResponse(serializableObj);
        console.log('111111111', tcpSendOptions.data);
        client.send(tcpSendOptions).then(() => {
          console.info('tcpServer send success');
        }).catch((err: Object) => {
          console.error('tcpServer send fail: ' + JSON.stringify(err));
        });

        // 关闭与客户端的连接。
        client.close().then(() => {
          console.info('tcpServer close success');
        }).catch((err: BusinessError) => {
          console.error('tcpServer close fail');
        });

        // 取消TCPSocketConnection相关的事件订阅。
        setTimeout(() => {
          client.off('message');
          client.off('close');
        }, 20);
      });
    });
  }
}

// 构建HTTP响应报文
export function buildHttpResponse(serializableObj: lang.ISendable): string {
  // 序列化
  let serializableTest: SerializableTestClass = TJSON.toOrigin<SerializableTestClass>(serializableObj);
  const body = TJSON.encodeToString(serializableTest, SerializableTestClass);
  return [
    'HTTP/1.1 200 OK',
    'Content-Type: text/html; charset=utf-8',
    'Content-Length: ' + body.length,
    'Connection: close',
    '',
    body
  ].join('\r\n');
}

export async function startRequest(address: string): Promise<string> {
  // 创建请求对象
  let httpRequest = http.createHttp();

  let dataArr = '';
  await httpRequest.request(
    address,
    {
      method: http.RequestMethod.POST,
      header: { 'Content-Type': 'application/json' },
      extraData: 'data to send',
    }).then((data: http.HttpResponse) => {
    console.info('tcpServer响应码：', data.responseCode);
    console.info('tcpServer响应体：', JSON.stringify(data.result));
    dataArr = data.result as string;
  });

  return dataArr;
}