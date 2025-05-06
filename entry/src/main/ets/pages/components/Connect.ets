import { DefaultUserList, UserListModel } from "../../model/UserListModel"
import { router } from "@kit.ArkUI"

@Preview
@Component
export struct  Connect{

  @State UserList:UserListModel[]=[]

  //组件开始加载的时候触发
  aboutToAppear(): void {
    //组件一开始加载的时候，将自定义的数据赋值给UserList
  this.UserList=DefaultUserList
  }
//关键词搜索
  @State
  @Watch('filterName')//监听
  searchName:string=""


  //筛选联系人方法
  filterName(){
    //提数据
   this.UserList= DefaultUserList.filter((user:UserListModel)=>{
      //判断如果当前联系人列表中存在输入的联系人名称，则将搜索到的联系人数据返回给UserList
     return user.user_name.includes(this.searchName)
    })
  }

  build(){
  Column(){

    //搜索

    Row(){
      Search({placeholder:"搜索",value:$$this.searchName})
        .backgroundColor(Color.White)
        .borderRadius(8)
        .height(30)
        //确定后搜索按钮
        .onSubmit((value:string)=>{
          this.searchName=value
        })
    }
    .height(40)
    .alignItems(VerticalAlign.Top)
    .margin({
      left:10,
      right:10
    })

    //联系人列表
List(){
  ForEach(this.UserList,(item:UserListModel)=>{
    ListItem(){
      Row({space:10}) {

        Image(item.user_icon)
          .width(50)
          .height(40)
          .borderRadius(6)
          .padding({left:10})

        Text(item.user_name)
          .fontWeight(600)
          .fontSize(18)
          .layoutWeight(1)


      }.width("100%")
      .height(60)
      .backgroundColor(Color.White)
      .stateStyles({
        pressed:{
          .backgroundColor("#ffe7e7e7")
        },
        normal:{
          .backgroundColor(Color.White)
        }
      })
      .onClick(()=>{
        router.pushUrl({
          url:"pages/ChatDetail/ChatDetail",
          //传数据
          params:item
        })
      })
    }


  })
}.width("100%")
    .height("100%")
   .margin({top:20})
    .divider({
      strokeWidth:1,
        color:"#ffe2e2e2"
    })




  }.width("100%")
  .height("100%")
  .backgroundColor($r("app.color.bg"))
  }
}