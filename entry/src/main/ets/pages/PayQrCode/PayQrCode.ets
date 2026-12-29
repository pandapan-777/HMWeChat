import router from "@ohos.router";
import { generateBarcode, scanCore } from "@kit.ScanKit";

@Entry
@Component
export struct PayQrCode {
  @State payParams:string=Math.random().toString()//随机数

  //声明一个变量，保存条形码
  barCodeImage:PixelMap|null=null

  private refreshTimer:number=-1

  onPageShow(): void {
    if(this.refreshTimer!==-1){
      return
    }
    this.payParams=Math.random().toString()
    this.refreshTimer=setInterval(()=>{
      this.payParams=Math.random().toString()
    },3000)
  }

  onPageHide(): void {
    this.stopRefresh()
  }

  aboutToDisappear(): void {
    this.stopRefresh()
  }

  private stopRefresh(): void {
    if(this.refreshTimer!==-1){
      clearInterval(this.refreshTimer)
      this.refreshTimer=-1
    }
  }

  //生成条形码
 async  creatBarCode(){
   try {
     const result=await generateBarcode.createBarcode(this.payParams,{
       scanType:scanCore.ScanType.CODE128_CODE,
       height:200,
       width:800
     })
   }catch (e){
     console.log(e);
   }
  }



  build() {
  Column(){
    Row(){
      Image($r("app.media.arrow_left"))
        .width(15)
        .height(15)
        .fillColor($r("app.color.pay_zi"))
        .onClick(()=>{
          router.back()
        })
      Text("收付款")
        .fontSize(15)
        .fontColor($r("app.color.pay_zi"))
        .textAlign(TextAlign.Center)
        .layoutWeight(1)
    }.width("100%")
    .padding({top:15})

   Column(){
   Column(){
     Row({space:5}){
       Image($r("app.media.peak_popup_scan"))
         .width(15)
         .height(15)
         .fillColor($r("app.color.pay_gb"))
       Text("付款码")
         .fontSize(15)
         .fontColor($r("app.color.pay_gb"))
     }
     .justifyContent(FlexAlign.Start)
     .padding({left:10,top:20,bottom:20})
     .width("100%")
     .border({
       width:{
         bottom:1
       },
       color:$r("app.color.border")
     })


     Column(){
       Text("优先使用XX银行存储卡付款")
         .fontSize(12)
         .fontColor("#ccc")
         .margin({bottom:10})

       //二维码生成
       QRCode(this.payParams).width(140)
         .height(140)

       //条形码
       Image(this.barCodeImage)
         .width(280)
         .height(100)
         .margin({top:5,bottom:5})

     }.width("100%")
     .alignItems(HorizontalAlign.Center)
     .padding({top:10,bottom:10})

   }.width("100%")
     .backgroundColor($r("app.color.pay_zi"))
     .borderRadius(8)

    }
    .width('100%')
    .layoutWeight(1)
    .padding(10)


    }
    .height('100%')
    .width('100%')
    .backgroundColor($r("app.color.pay_gb"))
  }
}