import { Connect } from './components/Connect';
import { Found } from './components/Found';
import { Me } from './components/Me';
import { WeChat } from './components/WeChat';
import { DefaultTabList, TabListModel } from '../model/TabListModel';

@Entry
@Component
struct Index {
  @State message: string = 'Hello World';

  @State  currentIndex:number=0

  @State selectIcon:boolean=false

  @State
  TabList:TabListModel[]=[]

  aboutToAppear(): void {
  this.TabList=DefaultTabList
  }

  @Builder
  TabView(item:TabListModel){
      Column({space:10}){
        Image(this.TabList[this.currentIndex].name==item.name?item.selectIcon:item.icon)
          .height(30)
          .width(30)

        Text(item.title)
          .fontSize(12)
          .fontWeight(500)
          .fontColor(this.TabList[this.currentIndex].name==item.name?$r("app.color.tab_select_primary"):$r("app.color.tab_primary"))
      }.width('100%')
      .height('100%')
    .padding(2)

  }
  build() {
    Column(){
      Tabs({index:$$this.currentIndex}){
        ForEach(this.TabList,(item:TabListModel,index:number)=> {
          TabContent() {
            if(item.name=="WeChat"){
            WeChat()
            }else if(item.name=="Connect"){
            Connect()
            }else if(item.name=="Found"){
            Found()
            }else{
            Me()
            }

          }.tabBar(this.TabView(item)).layoutWeight(1)
        })
      }.barPosition(BarPosition.End)
      .animationDuration(300)


    }

    .height('100%')
    .width('100%')
  }
}
