import { router } from '@kit.ArkUI';

interface indexParams {
  paramA: string;
}

@Entry
@Component
struct SecondPage {

  @State message: string = '';

  aboutToAppear(): void {
    const params = router.getParams() as indexParams;
    if (params.paramA ){
      this.message = params.paramA;

    }
  }

  build() {
    RelativeContainer() {
      Text(this.message)
        .id('HelloWorld')
        .fontSize($r('app.float.page_text_font_size'))
        .fontWeight(FontWeight.Bold)
        .alignRules({
          center: { anchor: '__container__', align: VerticalAlign.Center },
          middle: { anchor: '__container__', align: HorizontalAlign.Center }
        })
    }
    .height('100%')
    .width('100%')
  }
}