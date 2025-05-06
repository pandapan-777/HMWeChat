import { VoiceRecordEnum } from "../../model/voiceModel"

@Component
export  struct VoiceInput{
  @Consume
  voiceState:VoiceRecordEnum

  @Builder
  getDisplayContent(){
    if (this.voiceState===VoiceRecordEnum.Cancel){
      Row(){

      }.width(100)
      .height(80)
      .backgroundColor($r("app.color.ba_danger"))
      .margin({left:20})
      .borderRadius(20)
    }else if(this.voiceState==VoiceRecordEnum.RecordIng){
      Row(){

      }.width(180)
      .height(80)
      .backgroundColor($r("app.color.message_bg"))
      .borderRadius(20)
    }else {
      Row(){

      }.width(100)
      .height(80)
      .backgroundColor($r("app.color.message_bg"))
      .margin({left:20})
      .borderRadius(20)
    }
  }

  build() {
    Column(){
      Stack({alignContent:Alignment.Bottom}){
        Column(){
         Column(){
           this.getDisplayContent()
         }.width("100%")
         .height(400)
          .justifyContent(FlexAlign.Center)
          .alignItems(this.voiceState==VoiceRecordEnum.Cancel?HorizontalAlign.Start:HorizontalAlign.Center)


          //显示关闭和文本
          Row(){
            Row(){
              Image($r("app.media.cancel"))
                .width(30)
                .height(30)
            }
            .width(70)
            .aspectRatio(1)
            .borderRadius(35)
            .justifyContent(FlexAlign.Center)
            //当手势进入取消区域，颜色变红
            .backgroundColor(this.voiceState==VoiceRecordEnum.Cancel?$r("app.color.ba_danger"):"#ff3c3c3c")
            .rotate({
              angle:-10
            })


            Row(){
              Image($r("app.media.books"))
                .width(30)
                .height(30)
            }
            .width(70)
            .aspectRatio(1)
            .borderRadius(35)
            .justifyContent(FlexAlign.Center)
            //当手势进入文本区域，颜色白
            .backgroundColor(this.voiceState==VoiceRecordEnum.Transfer?"#ccc":"#ff3c3c3c")
            .rotate({
              angle:10//倾斜角度
            })

          }
          .width("100%")
          .justifyContent(FlexAlign.SpaceBetween)
          .padding({
            left:40,
            right:40
          })
          .margin({
            bottom:30
          })

          Stack(){
            //当手势进入到对应区域的时候，变色
            Image($r("app.media.shanxing"))
              .width("100%")
              .height(150)
              .fillColor("#ffd2d2d2")
              .borderRadius({
                topLeft: 500,
                topRight: 500,
                bottomLeft: 0,
                bottomRight: 0
              })
              .transform({
                perspective: 800,  // 增加透视效果，增强立体感
                rotateX: -90 // 绕X轴旋转，让上半部分产生突起效果，可调整该值改变突起程度
              })


            Image($r("app.media.ic_public_recorder"))
              .width(30)
              .height(30)
          }
          .width("100%")
          .scale({
            x:1.2
          })


        }
        .width("100%")


      }
      .height("100%")
      .backgroundColor($r("app.color.dan_gray"))
    }
  }
}