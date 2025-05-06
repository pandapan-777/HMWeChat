import { router } from '@kit.ArkUI'
import { getMessageInfo } from '../../api'
import { MessageInfoModel, messageModel, MessageTypeEnum } from '../../model/messageModel'
import { currentUser, UserListModel } from '../../model/UserListModel'
import {BottomInput} from  '../ChatDetail/BottomInput'
import { Me } from '../components/Me'
import { Message } from './Message'
import { text } from '@kit.ArkGraphics2D'
import {StoreClass} from '../utils/StoreClass'
import { emitter } from '@kit.BasicServicesKit'

@Entry
@Component
struct ChatDetail {
  //要接收那边的数据
  @State
  //传过来的数据默认值是空对象，断言为UserListModel(确保类型是他的)
  talker:UserListModel={} as UserListModel

  aboutToAppear(): void {
    //获取其他通过路由页面传递过来的参数
    this.talker=router.getParams() as UserListModel

    //获取存储在首选项当中的某个人的id的数据
   this.messageList= StoreClass.getChatMessage(this.talker.user_id)
  }


  //滚动条控制
  scroller:Scroller=new Scroller()

  @State
  //是否是在正在输入状态
  talkerInput:boolean=false


  //发送的数据
  sendTextMessage(content: string){
    //把输入的数据添加到messageList
    let message=new MessageInfoModel({
      messageContent:content,
      sendUser:currentUser,
      connectUser:this.talker
    } as messageModel)

    this.messageList.push(message)
    this.getResponseMessage(content)

    //添加数据
    StoreClass.addChatMessage(this.talker.user_id,message)


    this.scroller.scrollEdge(Edge.Bottom)
  }


  //定义机器人回复方法
  async getResponseMessage(content:string){

    this.talkerInput=true
    try{
      const res=await getMessageInfo(content)

      let message=new MessageInfoModel({
        messageContent:res?.info?.text,
        sendUser:this.talker,
        connectUser:this.talker
      }as messageModel)

      this.messageList.push(message)

      this.scroller.scrollEdge(Edge.Bottom)
      this.talkerInput=false
      //添加数据
      StoreClass.addChatMessage(this.talker.user_id,message)
    }catch (e){
      console.log(e);
    }


  }


  //删除UI界面的数据
  deleteMessage(id:string){
    const index=this.messageList.findIndex((item:MessageInfoModel)=>item.id===id)
    this.messageList.splice(index,1)
    emitter.emit(StoreClass.wechat_key)
  }

  //TODO 聊天列表数据
  @State
  messageList:MessageInfoModel[]=[
    // new MessageInfoModel({
    //   id:1,//表示
    //   sendUser:currentUser,
    //   sendTime:17229666240777,
    //   sourFilePath:"",//音频地址，图片地址，视频地址
    //   sourceDuration:0,//音频或者视频长度 单位s
    //   messageType:0,//发送的消息类型
    //   messageContent:"hhhh",
    //   connectUser:currentUser//消息归属者
    // })
  ]

  //发送图片数据的方法
  sendImageMessage(filePath:string){
    //把输入的数据添加到messageList
    let message=new MessageInfoModel({
      messageContent:"[图片]",
      sendUser:currentUser,
      connectUser:this.talker,
      sourFilePath:filePath,
      messageType:MessageTypeEnum.IMAGE
    } as messageModel)

    this.messageList.push(message)
    this.getResponseMessage("file://"+filePath)

    //添加数据
    StoreClass.addChatMessage(this.talker.user_id,message)
    this.scroller.scrollEdge(Edge.Bottom)
  }

  //发送视频的方法
  sendVideoMessage(filePath:string){
    //把输入的数据添加到messageList
    let message=new MessageInfoModel({
      messageContent:"[视频]",
      sendUser:currentUser,
      connectUser:this.talker,
      sourFilePath:filePath,
      messageType:MessageTypeEnum.VIDEO
    } as messageModel)

    this.messageList.push(message)

    //添加数据
    StoreClass.addChatMessage(this.talker.user_id,message)
    this.scroller.scrollEdge(Edge.Bottom)
  }

  @State
  previewUrl:string=""
  //定义弹窗的方法
@State
previewType:MessageTypeEnum=MessageTypeEnum.TEXT
  @Builder
  CustomImageDialog(){
    if(this.previewType===MessageTypeEnum.VIDEO){
      Video({
        src:"file://"+this.previewUrl
      }).loop(true)
        .autoPlay(true)
        .width("100%")
        .height("100%")

    }else if(this.previewType===MessageTypeEnum.IMAGE){
      Column(){
        Image("file://"+this.previewUrl)
          .width("100%")
          .height("100%")
      }.width("100%")
      .height("100%")
      .onClick(()=>{
        this.dialogController.close()
      })
    }

  }
  //弹窗的构造器
  dialogController:CustomDialogController=new CustomDialogController({
    builder:this.CustomImageDialog,
    customStyle:true,
    //点击自动关闭
    autoCancel:true
  })

  //打开弹窗的方法
  openCustomImageDialog(filePath:string,type?:MessageTypeEnum){
    this.previewUrl=filePath;

    if(type){

      this.previewType=type;
    }
    this.dialogController.open()

  }



  build() {
    Column(){
      //标题栏
    Row(){
      Stack({alignContent:Alignment.Start}){
        Text(this.talkerInput?"对方正在输入中": this.talker.user_name)
          .width("100%")
          .textAlign(TextAlign.Center)
          .fontSize(20)
          .fontColor($r("app.color.tab_primary"))


        Image($r("app.media.arrow_left"))
          .width(20)
          .height(20)
          .onClick(()=>{
            router.back()
          })
      }
    }
    .height(60)
      .padding(10)

    //聊天内容区
     List({space:20,scroller:this.scroller}){

      ForEach(this.messageList,(item:MessageInfoModel)=>{
        ListItem(){
          Message({
            currentMessage:item,
            deleteMessage:(id:string)=>{
              this.deleteMessage(id)
            },
            openCustomImageDialog:(filePath:string,type?:MessageTypeEnum)=>{
              this.openCustomImageDialog(filePath,type)
            }
          })
        }

      })
     }.width("100%")
      .height("100%")
      .layoutWeight(1)
      .backgroundColor("#c6e5e5e5")
      .padding({top:20,bottom:20})

      //底部输入区
      BottomInput({
        sendTextMessage:(content:string)=>{
          this.sendTextMessage(content)
        },
        sendImageMessage:(filePath:string)=>{
          this.sendImageMessage(filePath)
        },
        sendVideoMessage:(filePath:string)=>{
          this.sendVideoMessage(filePath)
        }
      })
    }
    .width('100%')
  }
}