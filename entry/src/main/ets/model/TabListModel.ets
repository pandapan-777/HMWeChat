export  class TabListModel{
  title:string=''
  name:string=''
  icon:ResourceStr=''
  selectIcon:ResourceStr=''

}

export const DefaultTabList:TabListModel[]=[
  {
    title:"微信",
    name:"WeChat",
    icon:$r("app.media.tab_wechat"),
    selectIcon:$r("app.media.tab_wechat_filled")
  },
  {
    title:"通讯录",
    name:"Connect",
    icon:$r("app.media.tab_connect"),
    selectIcon:$r("app.media.tab_connect_filled")
  },{
  title:"发现",
  name:"Found",
  icon:$r("app.media.tab_found"),
  selectIcon:$r("app.media.tab_found_filled")
},{
  title:"我",
  name:"Me",
  icon:$r("app.media.tab_me"),
  selectIcon:$r("app.media.tab_me_filled")
}
]
