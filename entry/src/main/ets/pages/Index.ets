import router from '@ohos.router';
import { promptAction, PromptAction } from '@kit.ArkUI';
import { geoLocationManager } from '@kit.LocationKit';
import { BusinessError } from '@kit.BasicServicesKit';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  private  pagesNames: Array<string> = [
    "Toast Test",
    "Navigation Test",
    "Location Test",
    "API Test"];

  handleMenuSelection(index: number): void{
    switch (index) {
      case 0:
        promptAction.showToast({message: 'Esto es un Toast ', duration: 2000, showMode: promptAction.ToastShowMode.DEFAULT, bottom: 80})

        break;
      case 1:
        //Navigation
        router.pushUrl({url:"pages/SecondPage", params: {paramA: 'Hola Smart'}});

        break;
        case 2:
          let request: geoLocationManager.SingleLocationRequest = {
            'locatingPriority': geoLocationManager.LocatingPriority.PRIORITY_LOCATING_SPEED,
            'locatingTimeoutMs': 10000
          }
          try {
            geoLocationManager.getCurrentLocation(request).then((result) => {
              console.info('current location: ' + JSON.stringify(result));
            })
              .catch((error:BusinessError) => {
                console.error('promise, getCurrentLocation: error=' + JSON.stringify(error));
              });
          } catch (err) {
            console.error("errCode:" + JSON.stringify(err));
          }
          break;
      default:

        break;
    }
  }


  build() {
 Column(){
   Text('Smart Cultivo')
     .width(100)
     .height(40)
     .margin({top: 18})
     .fontWeight(FontWeight.Bold)
     .fontColor(Color.White)
     .fontSize(20)
     .backgroundColor(Color.Transparent)
   List() {
     ForEach(this.pagesNames, (item: string, index: number ) => {
       ListItem() {
         Row() {
           Text(item)
             .fontWeight(FontWeight.Bold)
             .fontSize(14)
             .textAlign(TextAlign.Start)
             .height(40)
             .margin({left: 15})
             .width('80%')
             .fontColor(Color.White)
             .backgroundColor(Color.Transparent)
         }.width('100%')
         .height(50)
         .backgroundColor('#33808080')
         .borderRadius(12)
       }.onClick(() => {
         this.handleMenuSelection(index)
       })
       .margin({ bottom: 10 })
     }, (item: string) => item)
   }.height('60%')
   .focusable(true)
   .defaultFocus(true)
   .focusOnTouch(true)
   .margin({ left: 25, right:25, top: 15, bottom: 50 })
 }
  }
}