import { hilog } from '@kit.PerformanceAnalysisKit';
import { SampleConstants } from '../constants/SampleConstants';

/**
 * Hilog tag used in this page.
 */
const TAG = 'index page';

@Entry
@Component
struct Index {
  build() {
    Column({ space: 10 }) {
      Button('Manual register example')
        .onClick(() => this.pushUrl('pages/ManualRegisterExample'));

      Button('Generic serialization example')
        .onClick(() => this.pushUrl('pages/GenericSerializationExample'));

      Button('RequiredExample')
        .onClick(() => this.pushUrl('pages/RequiredExample'));
    }
    .height('100%')
    .width('100%');
  }

  async pushUrl(url: string): Promise<void> {
    try {
      await this.getUIContext().getRouter().pushUrl({ url: url });
      hilog.info(SampleConstants.DOMAIN, TAG, `push url success: ${url}`);
    } catch (e) {
      hilog.error(SampleConstants.DOMAIN, TAG, `push url failed: ${e}`);
    }
  }
}