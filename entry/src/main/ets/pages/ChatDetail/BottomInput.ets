import { display, promptAction } from "@kit.ArkUI"
import {  bottomModel } from "../../model/BottomModel"
import { VoiceRecordEnum } from "../../model/voiceModel"
import { VoiceInput } from "./VoiceInput"
import { photoAccessHelper } from "@kit.MediaLibraryKit"
import { fileIo } from "@kit.CoreFileKit"
import { camera, cameraPicker as picker } from '@kit.CameraKit'
import { util } from "@kit.ArkTS"
import { BusinessError } from "@kit.BasicServicesKit"


@Preview
@Component
export struct BottomInput{
  //保存输入框输入的内容
  @State
  content:string=""
  @State
  showVoice:boolean=false
  sendTextMessage:(content:string)=>void=()=>{}
  //控制按钮说话弹层
  @State
  shoWVoiceComp:boolean=false

  //1.获取整个屏幕的宽度和高度
  //2.获取当前手指触摸的坐标x-y
  //3.手势拖动的时候，判断当前手指触摸的坐标x-y是否大于屏幕
  //屏幕高度-录音区域高度
  //4.如果大于屏幕的高度-录音高度，说明手势拖动录音区域
  //5.如果小于屏幕的高度-录音高度，这不在
  //定义三个状态    0.录音 1.取消 2.语音转文字

  @State
  //记录屏幕整体的宽度
  screenWidth:number=0
  //记录屏幕整齐的高度
  screenHeight:number=0
  //页面加载的时候，获取整个屏幕大小
  @Provide
  //保存当前的状态
  voiceState:VoiceRecordEnum=VoiceRecordEnum.RecordIng
  aboutToAppear(): void {
    //px 转换 vp
  this.screenWidth=px2vp(display.getDefaultDisplaySync().width)
    this.screenHeight=px2vp(display.getDefaultDisplaySync().height)

  }

  //定义底部输入菜单的数据
  @State
    bottomList:bottomModel[]=[
      {
        icon:$r("app.media.ic_bottom_photo"),
        title:"照片",
        itemClick:()=>{

          this.sendPhoto()
        }
      },
      {
        icon:$r("app.media.ic_bottom_photograph"),
        title:"拍摄",
        itemClick:()=>{
          //唤醒相机
          this.openCamera()
        }
      },
      {
        icon:$r("app.media.ic_bottom_position"),
        title:"位置"
      },
      {
        icon:$r("app.media.ic_bottom_voice"),
        title:"语音输入"
      },
      {
        icon:$r("app.media.ic_bottom_collect"),
        title:"收藏"
      },
      {
        icon:$r("app.media.ic_bottom_card"),
        title:"个人名片"
      },
      {
        icon:$r("app.media.ic_bottom_fils"),
        title:"文件"
      },
      {
        icon:$r("app.media.ic_bottom_music"),
        title:"音乐"
      }

    ]
  @Builder
  getBottomCard(item:bottomModel){
    Column(){
      Column(){
        Image(item.icon)
          .width(30)
          .height(30)
      }
      .backgroundColor(Color.White)
      .width(56)
      .aspectRatio(1)
      .borderRadius(10)
      .justifyContent(FlexAlign.Center)

      Text(item.title)
        .fontSize(12)
        .margin({top:10})
        .fontColor(Color.Gray)
    }
  }
  @Builder
  getVoiceCom(){
  Column(){
    VoiceInput()
}
  }

  @State
  showBottomCard:boolean=false

  //发送照片的方法
  async sendPhoto():Promise<void>{
    try {
      const photoViewPicker=new photoAccessHelper.PhotoViewPicker()
      const result:photoAccessHelper.PhotoSelectResult=await photoViewPicker.select({
        MIMEType:photoAccessHelper.PhotoViewMIMETypes.IMAGE_VIDEO_TYPE,
        maxSelectNumber:9
      })
      const filesDir:string=getContext(this).filesDir
      for(const uri of result.photoUris){
        const newFileName:string=filesDir+"/"+util.generateRandomUUID()+".jpg"
        const file:fileIo.File=await fileIo.open(uri,fileIo.OpenMode.READ_ONLY)
        try {
          await fileIo.copyFile(file.fd,newFileName)
        } finally {
          await fileIo.close(file)
        }
        this.sendImageMessage(newFileName)
      }
    } catch (error) {
      const err:BusinessError=error as BusinessError
      console.error(`sendPhoto failed, code: ${err.code}`)
    }
  }
  sendImageMessage:(filePath:string)=>void=()=>{
  }
  sendVideoMessage:(filePath:string)=>void=()=>{}
  //唤醒相机并发送拍摄的照片
 async  openCamera(){
    try {
      let pickerProfile: picker.PickerProfile = {
        cameraPosition:camera.CameraPosition.CAMERA_POSITION_BACK
      };
      let pickerResult:picker.PickerResult=await picker.pick(getContext(),
      [picker.PickerMediaType.PHOTO,picker.PickerMediaType.VIDEO],pickerProfile);

        //照片
      if (pickerResult.mediaType==="photo"&&pickerResult.resultUri!=="") {
        const file= fileIo.openSync(pickerResult.resultUri,fileIo.OpenMode.READ_ONLY)
        //获取本地沙箱的filed的这个文件夹的对应的图片
        const newFileName=getContext().filesDir+"/"+Date.now()+".jpg"
        //拷贝一下打开文件方法，将存入到沙箱的数据存入到newfilename中
        fileIo.copyFileSync(file.fd,newFileName)
        //关闭打开文件方法
        fileIo.close(file.fd)
        this.sendImageMessage(newFileName)
      }else{
        //如果视频不存在就创建
        const file= fileIo.openSync(pickerResult.resultUri,fileIo.OpenMode.READ_ONLY)
        //获取本地沙箱的filed的这个文件夹的对应的图片
        const newFileName=getContext().filesDir+"/"+Date.now()+".mp4"
        //拷贝一下打开文件方法，将存入到沙箱的数据存入到newfilename中
        fileIo.copyFileSync(file.fd,newFileName)
        //关闭打开文件方法
        fileIo.close(file.fd)
       this.sendVideoMessage(newFileName)

      }

      console.log("the pick pickerResult is:"+JSON.stringify(pickerResult));
    }catch (error){
      let err=error as BusinessError;
      console.log(`the pick call failed.error code:${err.code}`);
    }
  }

  build() {
    Column(){
      Row({space:4}){
        Image(this.showVoice?$r("app.media.bottom_keyboard"):$r("app.media.bottom_sound"))
          .width(30)
          .height(30)
          .onClick(()=>{
            this.showVoice=!this.showVoice
            if(this.showBottomCard){
              animateTo({duration:150},()=>{
                this.showBottomCard=false
              })
            }
          })

        if(this.showVoice){
          Button("按住  说话",{
            type:ButtonType.Normal
          })
            .backgroundColor(Color.White)
            .layoutWeight(1)
            .borderRadius(2)
            .fontColor($r("app.color.tab_primary"))
              //1.绑定手势
            .gesture(

              //2.设置手势类型-组合手势
              //3.设置组合手势执行顺序-并发指导性
              GestureGroup(GestureMode.Parallel,
                //长按手势
                LongPressGesture()
                  .onAction(()=>{
                    //手势开始时候触发
                  this.shoWVoiceComp=true
                })
                  .onActionEnd(()=>{
                    //手势结束时候触发
                    this.shoWVoiceComp=false
                  }),
                //移动手势
                PanGesture()
                  .onActionUpdate((event)=>{
                    if (event.fingerList[0].globalY>this.screenHeight-150) {
                        //收拾触摸到录音区域
                      this.voiceState=VoiceRecordEnum.RecordIng

                    }else {
                      //手势不在录音区域
                      if (event.fingerList[0].globalX>this.screenWidth/2) {
                        //文本区域
                        this.voiceState=VoiceRecordEnum.Transfer
                      }else {
                        //删除区域
                        this.voiceState=VoiceRecordEnum.Cancel
                      }
                    }
                  })
                  .onActionEnd(()=>{
                    this.voiceState=VoiceRecordEnum.RecordIng
                  })

              )

            )
            .bindContentCover(this.shoWVoiceComp,this.getVoiceCom,{
              modalTransition:ModalTransition.NONE
            })
        }else {
          TextInput({text:$$this.content})
            .layoutWeight(1)
            .height(40)
            .borderRadius(2)
            .backgroundColor(Color.White)
            .id("input")
            //设置元素是否可以聚焦
            .focusable(true)
            //进入页面自动开启聚焦
            .defaultFocus(true)
            .onSubmit(()=>{
              if(this.content){
                //输入了消息，将内容给父组件，父组件将输入的数据放到messageList
              this.sendTextMessage(this.content)
                this.content=""
                //发送完消息之后输入框聚焦
                focusControl.requestFocus("input")
              }else {
                promptAction.showToast({
                  message:"聊天内容不能为空"
                })
              }
            })
            .onClick(()=>{
              this.showBottomCard=false
            })
          //TODO    键盘没有隐藏
        }

        Image($r("app.media.bottom_add"))
          .width(30)
          .height(30)
      }.width('100%')
      .height(60)
      .padding({
        left:10,
        right:10
      })
      .backgroundColor($r("app.color.bottom_gb"))
      .onClick(()=>{
        //动画
        animateTo({duration:150},()=>{
          this.showBottomCard=!this.showBottomCard
        })

      })


      if(this.showBottomCard){
        GridRow({columns:4}){
          ForEach(this.bottomList,(item:bottomModel)=>{
            GridCol(){
              this.getBottomCard(item)
            }
            .height(100)
            .onClick(()=>{
              //存在时才调用
              item.itemClick&&item.itemClick()
            })
          })
        }
        .width("100%")
      }

    }.backgroundColor($r("app.color.bottom_gb"))
  }
}