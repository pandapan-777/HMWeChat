import { MessageInfoModel } from "../../model/messageModel"
import { StoreClass } from "../utils/StoreClass"
import { formatTime } from "../utils/Utils"
import { emitter } from "@kit.BasicServicesKit"
import { promptAction, router } from "@kit.ArkUI"
import { PopupModel } from "../../model/PopupModel"
import { scanBarcode, scanCore } from "@kit.ScanKit"

@Component
export struct  WeChat{

  @State
  list:MessageInfoModel[]=[]

  aboutToAppear(): void {
  this.list=StoreClass.getAllChatLastMessage()

    //订阅
    emitter.on(StoreClass.wechat_key,()=>{
      this.list=StoreClass.getAllChatLastMessage()
    })
  }

  @State
  showDropDown:boolean=false
  //自定义列表划动删除按钮
  @Builder
  getListEnd(user_id:string){
    Row(){
      Text("删除")
        .fontColor(Color.White)
        .width(100)
        .textAlign(TextAlign.Center)

    }
    .width(140)
    .height(70)
    .padding({
      left:20,
      right:20
    })
    .backgroundColor($r("app.color.ba_danger"))
    .onClick(()=>{
      //删除首选项的数据
    StoreClass.removeChatAllMessage(user_id)
      //闪出UI界面的数据
      const index=this.list.findIndex((item:MessageInfoModel)=>item.connectUser.user_id==user_id)

      this.list.splice(index,1)
    })
  }

  @State
  PeakPopupList:PopupModel[]=[
    {
      popup_icon:$r("app.media.peak_popup_message"),
      popup_title:"发起群聊"
    },
    {
      popup_icon:$r("app.media.peak_popup_addfriend"),
      popup_title:"添加好友"
    },
    {
     popup_icon:$r("app.media.peak_popup_scan"),
      popup_title:"扫一扫",
      itemClick: async ()=>{
       //定义扫码参数
        let options:scanBarcode.ScanOptions={
         scanTypes:[scanCore.ScanType.ALL],enableMultiMode:true,enableAlbum:true
        };
        //启动扫码页面
        try {
          const result=await scanBarcode.startScanForResult(getContext(),options)
        }catch (e){
          console.log(e)
        }
      }
    },
    {
      popup_icon:$r("app.media.peak_popup_payment"),
      popup_title:"收付款",
      itemClick:()=>{

        router.pushUrl({
          url:"pages/PayQrCode/PayQrCode"
        })
      }
    }
  ]

  @Builder
  getDropDown(){
    Column(){
      ForEach(this.PeakPopupList,(item:PopupModel)=>{
      Row({space:5}){
        Image(item.popup_icon)
          .width(20)
          .height(20)

        Text(item.popup_title)
          .layoutWeight(1)
          .textAlign(TextAlign.Center)
          .fontColor(Color.White)
      }
      .width("100%")
      .padding({left:10, right:10})
      .height(48)
      .justifyContent(FlexAlign.Center)
        .onClick(()=>{
          item.itemClick&&item.itemClick()
        })

      })
    }.width(120)

  }


  build(){
    Column(){
      Stack({alignContent:Alignment.End}){

         Text("微信")
           .fontSize(15)
           .width("100%")
           .textAlign(TextAlign.Center)

         Image($r("app.media.peak_add"))
           .width(20)
           .height(20)
           .margin({right:20})
           .onClick(()=>{
             this.showDropDown=true
           })
           .bindPopup($$this.showDropDown,{
             builder:this.getDropDown,
             onStateChange:(event)=>{
               this.showDropDown=event.isVisible
             },
             backgroundBlurStyle:BlurStyle.NONE,
             popupColor:$r("app.color.popup_bg")
           })
      }.width("100%")
      .height(40)

      List(){
        ForEach(this.list,(item:MessageInfoModel)=>{
          ListItem(){
            Row({space:10}){
              //头像
              Image(item.connectUser.user_icon)
                .width(50)
                .height(50)
                .borderRadius(5)

              Column({space:10}){
                Row(){
                  //名字
                  Text(item.connectUser.user_name)
                    .fontSize(16)
                    .fontColor($r("app.color.tab_primary"))


                  //时间
                  Text(formatTime(item.sendTime))
                    .fontSize(12)
                    .fontColor($r("app.color.dan_gray"))
                    //.margin({top:10})
                }
                .justifyContent(FlexAlign.SpaceBetween)
                .width('100%')


                //聊天记录
                Text(item.messageContent)
                  .fontColor($r("app.color.dan_gray"))
                  .maxLines(1)
                  .fontSize(14)
              }
              .layoutWeight(1)
              .height(50)
              .alignItems(HorizontalAlign.Start)
              .justifyContent(FlexAlign.SpaceBetween)
              .padding({top:3,bottom:3})


            }
            .onClick(()=>{
              router.pushUrl({
                url:"pages/ChatDetail/ChatDetail",
                params:item.connectUser
              })
            })
            .stateStyles({
              pressed:{
                .backgroundColor($r("app.color.bg"))
              },
              normal:{
                .backgroundColor(Color.White)
              }
            })

          }
          .padding({top:10,bottom:10})
          .swipeAction({
            end:{
              builder:this.getListEnd(item.connectUser.user_id)
            }
          })
        })

      }
      .width('100%')
      .height('100%')
      .layoutWeight(1)
      .divider({
        strokeWidth:1,
        color:$r("app.color.border")
      })
      .padding({left:10,right:10})

    }
    .height("100%")
    .width("100%")
    .backgroundColor(Color.White)
  }
}