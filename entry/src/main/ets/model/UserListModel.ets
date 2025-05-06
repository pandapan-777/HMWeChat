export interface UserListModel{
  user_id:string
  user_icon:ResourceStr
  user_name:string

}

export const DefaultUserList:UserListModel[]=[
  {
    user_id:"1",
    user_icon:"https://c-ssl.duitang.com/uploads/blog/202212/04/20221204173347_946b0.jpg",
    user_name:"小潘"
  },
  {
    user_id:"2",
    user_icon:"https://c-ssl.duitang.com/uploads/blog/202208/10/20220810122837_53298.jpeg",
    user_name:"新之助"
  },
  {
    user_id:"3",
    user_icon:"https://img-baofun.zhhainiao.com/pcwallpaper_ugc/static/c0d735559135f380aa62a5baf9772d9b.jpg?x-oss-process=image/resize,m_lfit,w_1920,h_1080",
    user_name:"景秀芸"
  },
  {
    user_id:"4",
    user_icon:"https://n.sinaimg.cn/sinakd20117/384/w2048h1536/20220805/f745-0f42f75d57af5ddecd9f1b073a9c55b4.jpg",
    user_name:"班主任"
  },{
  user_id:"5",
  user_icon:"https://c-ssl.duitang.com/uploads/blog/202101/27/20210127152921_b269e.jpg",
  user_name:"王总"
},{
  user_id:"6",
  user_icon:"https://n.sinaimg.cn/sinakd20117/384/w2048h1536/20220805/473d-7c898d2caa43d5c23e148d377816ecbb.jpg",
  user_name:"温韩"
},{
  user_id:"7",
  user_icon:"https://n.sinaimg.cn/sinakd20119/384/w2048h1536/20230505/d170-e257ba2da04a093dfc19aed120f3faa9.jpg",
  user_name:"蒋琳岑"
},{
  user_id:"8",
  user_icon:"https://c-ssl.dtstatic.com/uploads/blog/202105/16/20210516100146_62aaa.thumb.1000_0.jpg",
  user_name:"李白"
},{
  user_id:"9",
  user_icon:"https://c-ssl.dtstatic.com/uploads/blog/202107/18/20210718132625_3da63.thumb.1000_0.jpg",
  user_name:"店小二"
},{
  user_id:"10",
  user_icon:"https://c-ssl.duitang.com/uploads/item/201908/07/20190807132534_vgdew.jpg",
  user_name:"麻辣王子"
},{
  user_id:"11",
  user_icon:"https://c-ssl.duitang.com/uploads/item/202104/04/20210404142047_HmMVk.jpeg",
  user_name:"符文"
},{
  user_id:"12",
  user_icon:"https://c-ssl.duitang.com/uploads/item/202001/22/20200122193650_qwrxh.jpg",
  user_name:"小爱"
},{
  user_id:"13",
  user_icon:"https://c-ssl.duitang.com/uploads/item/201908/07/20190807132534_vgdew.jpg",
  user_name:"甜心"
}
]


//定义自己的信息
export const  currentUser:UserListModel={
  user_id:"0",
  user_icon:"https://c-ssl.duitang.com/uploads/blog/202208/10/20220810122837_53298.jpeg",
  user_name:"root"
}