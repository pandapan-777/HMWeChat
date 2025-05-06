import { UserListModel } from "./UserListModel";
import { util } from "@kit.ArkTS";

export enum MessageTypeEnum{
  TEXT,
  IMAGE,
  AUDIO,
  VIDEO,
  LOCATION,
  LINK
}
export interface messageModel{
  id:string,//表示
  sendUser:UserListModel,
  sendTime:number,//时间戳
  sourFilePath:string,//音频地址，图片地址，视频地址
  sourceDuration:number,//音频或者视频长度 单位s
  messageType:MessageTypeEnum,//发送的消息类型,0文本，1图片，2音频，4定位，5链接
  messageContent:string,
  connectUser:UserListModel//消息归属者
}
export class  MessageInfoModel implements messageModel{
  //标识
  id: string="";
  //这条消息发送者
  sendUser: UserListModel={} as UserListModel;
  //发送时间
  sendTime: number=0;
  //地址
  sourFilePath: string="";
  //长度
  sourceDuration: number=0;
  //类型
  messageType: MessageTypeEnum=MessageTypeEnum.TEXT;
  //内容
  messageContent: string='';
  //发送归属
  connectUser: UserListModel={} as UserListModel;

  constructor(model:messageModel) {
    this.id=model.id||util.generateRandomUUID()
    this.sendUser=model.sendUser
    this.connectUser=model.connectUser
    this.messageContent=model.messageContent
    this.sendTime=model.sendTime||Date.now()
    this.messageType=model.messageType||MessageTypeEnum.TEXT
    this.sourFilePath=model.sourFilePath
    this.sourceDuration=model.sourceDuration
  }
}