import { webview } from '@kit.ArkWeb';

@Entry
@Component
struct Index {
  private controller: webview.WebviewController = new webview.WebviewController();
  @State private isLoading: boolean = true;

  build() {
    Stack({ alignContent: Alignment.Center }) {
      Web({
        src: $rawfile('wastewater-calc.html'),
        controller: this.controller
      })
        .javaScriptAccess(true)
        .width('100%')
        .height('100%')
        .onPageEnd(() => {
          this.isLoading = false;
        })

      if (this.isLoading) {
        Column() {
          LoadingProgress()
            .width(48)
            .height(48)
            .color('#0d7f76')
          Text('正在加载公式库…')
            .fontSize(14)
            .fontColor('#4b615f')
            .margin({ top: 12 })
        }
        .justifyContent(FlexAlign.Center)
        .width('100%')
        .height('100%')
        .backgroundColor('#eef2f2')
      }
    }
    .width('100%')
    .height('100%')
  }

  onBackPress(): boolean {
    if (this.controller.accessBackward()) {
      this.controller.backward();
      return true;
    }
    return false;
  }
}
