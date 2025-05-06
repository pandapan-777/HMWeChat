import { MessageInfoModel, messageModel, MessageTypeEnum } from "../../model/messageModel"
import { currentUser, DefaultUserList, UserListModel } from "../../model/UserListModel"
import { promptAction } from "@kit.ArkUI"
import { StoreClass } from "../utils/StoreClass"
import { PopupModel } from "../../model/PopupModel"

@Component
export struct Message{

  @Prop
  currentMessage:MessageInfoModel=new MessageInfoModel({} as messageModel)

  @State showPopup:boolean=false

  @State  PopupInfo:PopupModel[]=[
    {
      popup_icon:$r("app.media.popup_receiver"),
      popup_title:"听筒播放"
    }, {
    popup_icon:$r("app.media.popup_collect"),
    popup_title:"收藏"
  }, {
    popup_icon:$r("app.media.popup_convert"),
    popup_title:"转文字"
  }, {
    popup_icon:$r("app.media.popup_delete"),
    popup_title:"删除",
    itemClick:async ()=>{
      //删除首选项数据
     await StoreClass.removeChatMessage(this.currentMessage.connectUser.user_id,this.currentMessage.id)
      //删除UI界面的数据
      this.deleteMessage(this.currentMessage.id)
    }
  }, {
    popup_icon:$r("app.media.popup_choice"),
    popup_title:"多选"
  }, {
    popup_icon:$r("app.media.popup_quote"),
    popup_title:"引用"
  }, {
    popup_icon:$r("app.media.popup_remind"),
    popup_title:"提醒"
  }
  ]
  deleteMessage:(messageId:string)=>void=()=>{

  }
  openCustomImageDialog:(filePath:string,type?:MessageTypeEnum)=>void=()=>{}

  VideoController:VideoController=new VideoController()

  @Builder
  getContent(){
  GridRow({columns:5}){
    ForEach(this.PopupInfo,(item:PopupModel)=>{
      GridCol(){
        Column({space:6}){
          Image(item.popup_icon)
            .width(20)
            .aspectRatio(1)

          Text(item.popup_title)
            .fontSize(14)
            .fontColor(Color.White)
        }.height(60)
        .onClick(()=>{
          item?.itemClick&&item.itemClick()
        })
      }
    })

  }.width(300)
    .padding({
      top:15,
      bottom:10
    })

  }




  build() {
    Row(){
      Image(this.currentMessage.sendUser.user_icon)
        .width(40)
        .height(40)
        .borderRadius(5)


      Row(){
        Column(){
          if(this.currentMessage.messageType===MessageTypeEnum.IMAGE){
            Column(){
              Image("file://"+this.currentMessage.sourFilePath)
                .width("100%")
                .borderRadius(4)
            }.width("40%")
            .margin({
              right:10,
              left:10
            })
            .onClick(()=>{
              this.openCustomImageDialog(this.currentMessage.sourFilePath,this.currentMessage.messageType)
            })


          }else if(this.currentMessage.messageType===MessageTypeEnum.TEXT){
            Text(this.currentMessage.messageContent)
              .backgroundColor(currentUser.user_id==this.currentMessage.sendUser.user_id?$r("app.color.tab_select_primary"):Color.White)
              .padding(10)
              .margin({left:10,right:10})
              .borderRadius(5)
              .bindPopup(this.showPopup,{
                builder:this.getContent,
                popupColor:$r("app.color.popup_bg"),
                backgroundBlurStyle:BlurStyle.NONE,
                onStateChange:(event)=>{
                  this.showPopup=event.isVisible
                }
              })
                //绑定长按手势
              .gesture(LongPressGesture().onAction(()=>{
                this.showPopup=true
              }))
          }else if(this.currentMessage.messageType===MessageTypeEnum.VIDEO){
           Column(){
             Stack(){
               Video({
                 src:"file://"+this.currentMessage.sourFilePath,
                 controller:this.VideoController
               })
                 .controls(false)
                 .width(100)
                 .height(150)
                 .borderRadius(4)
                 .id(this.currentMessage.id)
                 .onPrepared(async ()=>{
                   this.VideoController.setCurrentTime(0.1)
                 })

               Image($r("app.media.play"))
                 .width(30)
                 .height(30)
                 .onClick(()=>{
                   this.openCustomImageDialog(this.currentMessage.sourFilePath,this.currentMessage.messageType)
                 })

             }
           }.margin({left:10,right:10})

          }

        }

      }.layoutWeight(6)
      .justifyContent(currentUser.user_id==this.currentMessage.sendUser.user_id?FlexAlign.End:FlexAlign.Start)

      Text()
        .layoutWeight(1)

    }
    .direction(currentUser.user_id==this.currentMessage.sendUser.user_id?Direction.Rtl:Direction.Ltr)
    .alignItems(VerticalAlign.Top)
    .margin({left:10,right:20})

  }


}