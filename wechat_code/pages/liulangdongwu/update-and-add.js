// pages/edit/edit.js
const {
detail,
option,
update,
add,
list,
follow,
faceMatch,
session,
rubbish,
levelOption,
baiduIdentify
} = require("../../api/index.js")

const des = require('../../utils/des.js')
const utils = require("../../utils/index.js")

Page({

/**
* 页面的初始数据
*/
data: {
imgIcon: "../../static/upload.png",
editStatus: false,
baseURL:'',
sessionReadArr:[],

detailList: null,
id: "",
cross:"",
ruleForm:{},
userid:getApp().globalData.userInfo.id,
userInfo:getApp().globalData.userInfo,
ro:{
},

dongwumingcheng:"",
zhaopian:"",
dongwuzhongleiList:"${column.customize}".split(','),
dongwuzhongleiIndex:null,
xingbieList:"公,母".split(','),
xingbieIndex:null,
nianling:"",
jingshenzhuangtai:"",
shentizhuangkuang:"",
shifoujiankang:"",
faxiandidian:"",
faxianshijian:"请选择日期",
lingyangzhuangtai: '未领养',
storeupnum: '0',
},


/**
* 生命周期函数--监听页面加载
*/
async onLoad(options) {
let userid
if (options?.id) {
this.setData({
editStatus: true
})


}
let nowTable = wx.getStorageSync("nowTable");
const res = await session(nowTable)
if(res.data.code==0){
getApp().globalData.userInfo=res?.data
userid = res?.data.id
this.setData({
userid
})

}

let baseURL =wx.getStorageSync('baseURL') + '/'
const id = getApp().globalData.detailId
this.setData({
refid:id,
baseURL
})
//人脸识别
const dongwuzhongleires = await option('dongwuzhonglei/zhonglei')
dongwuzhongleires.data.unshift('请选择动物种类')
this.setData({
dongwuzhongleiList: dongwuzhongleires.data
})
this.setData({
xingbieList:  "公,母".split(',')
})

this.setData({
lingyangzhuangtaiList:  "已领养,未领养".split(',')
})



let  ro=this.data.ro
if(options?.cross){
var obj = wx.getStorageSync('crossObj');
let refobjempty={}
for (var o in obj){

if(o=='dongwumingcheng'){
refobjempty["dongwumingcheng"]=obj[o]
ro.dongwumingcheng = true;
continue;
}else{
}


if(o=='zhaopian'){
refobjempty['zhaopianPath']=baseURL+ obj[o].split(",")[0]
ro.zhaopian = true;
continue;
}else{
}


if(o=='dongwuzhonglei'){
refobjempty["dongwuzhonglei"]=obj[o]
ro.dongwuzhonglei = true;
continue;
}else{
}


if(o=='xingbie'){
refobjempty["xingbie"]=obj[o]
ro.xingbie = true;
continue;
}else{
}


if(o=='nianling'){
refobjempty["nianling"]=obj[o]
ro.nianling = true;
continue;
}else{
}


if(o=='jingshenzhuangtai'){
refobjempty["jingshenzhuangtai"]=obj[o]
ro.jingshenzhuangtai = true;
continue;
}else{
}


if(o=='shentizhuangkuang'){
refobjempty["shentizhuangkuang"]=obj[o]
ro.shentizhuangkuang = true;
continue;
}else{
}


if(o=='shifoujiankang'){
refobjempty["shifoujiankang"]=obj[o]
ro.shifoujiankang = true;
continue;
}else{
}


if(o=='faxiandidian'){
refobjempty["faxiandidian"]=obj[o]
ro.faxiandidian = true;
continue;
}else{
}


if(o=='faxianshijian'){
refobjempty["faxianshijian"]=obj[o]
ro.faxianshijian = true;
continue;
}else{
}


if(o=='dongwuxiangqing'){
refobjempty["dongwuxiangqing"]=obj[o]
ro.dongwuxiangqing = true;
continue;
}else{
}


if(o=='lingyangzhuangtai'){
refobjempty["lingyangzhuangtai"]=obj[o]
ro.lingyangzhuangtai = true;
continue;
}else{
}


if(o=='storeupnum'){
refobjempty["storeupnum"]=obj[o]
ro.storeupnum = true;
continue;
}else{
}


if(o=='clicktime'){
refobjempty["clicktime"]=obj[o]
ro.clicktime = true;
continue;
}else{
}


if(o=='userid'){
refobjempty["userid"]=obj[o]
ro.userid = true;
continue;
}else{
}

}
let  statusColumnName=wx.getStorageSync('statusColumnName');
statusColumnName=statusColumnName.replace('[',"").replace(']',"");
this.setData({
ro,
cross:options?.cross,
statusColumnName
})
this.setData(refobjempty)
}

if(id){
// 如果上一级页面传递了id，获取改id数据信息
const   data=getApp().globalData.detailList
dongwuzhongleires.data.map((item, index) => {
if (item == data.dongwuzhonglei) {
this.setData({
dongwuzhongleiIndex: index,
dongwuzhonglei: item
})
}else if (this.data.dongwuzhongleiList.length == 1) {
this.setData({
dongwuzhongleiIndex: 0,
dongwuzhonglei: v
})
}
})


const  def_4= null  ;
this.data.xingbieList.map((v, index) => {
if (v == data.xingbie|| (v == def_4 && def_4 !=null)) {
this.setData({
xingbieIndex: index,
xingbie: v
})
}else if (this.data.xingbieList.length == 1) {
this.setData({
xingbieIndex: 0,
xingbie: v,
xingbieList:[def_4]
})
}
})


const  def_12=  "未领养"  ;
this.data.lingyangzhuangtaiList.map((v, index) => {
if (v == data.lingyangzhuangtai|| (v == def_12 && def_12 !=null)) {
this.setData({
lingyangzhuangtaiIndex: index,
lingyangzhuangtai: v
})
}else if (this.data.lingyangzhuangtaiList.length == 1) {
this.setData({
lingyangzhuangtaiIndex: 0,
lingyangzhuangtai: v,
lingyangzhuangtaiList:[def_12]
})
}
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
dongwumingcheng: data.dongwumingcheng,
zhaopian:data?.zhaopian?.split(',')[0],
zhaopianPath:baseURL+data?.zhaopian?.split(',')[0],
nianling: data.nianling,
jingshenzhuangtai: data.jingshenzhuangtai,
shentizhuangkuang: data.shentizhuangkuang,
shifoujiankang: data.shifoujiankang,
faxiandidian: data.faxiandidian,
faxianshijian: data.faxianshijian,
dongwuxiangqing: data.dongwuxiangqing,
storeupnum: '0',

clicktime:utils.getCurrentDate("yMDhms"),
userid: data.userid,
}
this.data.editStatus? getApp().globalData.editorContent=data.dongwuxiangqing:""
this.setData(objtemp);

//ss读取
let h = this.data
let c = this.data
this.setData({
});

}else {
this.setData({
})
}



// ss读取
let sessionReadArr=[]

this.setData({
cross:options?.cross,
ro,
id,
sessionReadArr

})



},

getUUID () {
return new Date().getTime();
},
onUnload: function () {
console.log('页面被卸载，执行销毁操作');
},
onShow() {










this.setData({
faxianshijian:utils.getCurrentDate("yMD")
})





},







//dongwuzhonglei, 0
// 下拉变化
dongwuzhongleiChange(e) {
this.setData({
dongwuzhongleiIndex:  e.detail.value,
dongwuzhonglei :this.data.dongwuzhongleiList[e.detail.value]
})
},

//xingbie, 0
// 下拉变化
xingbieChange(e) {
this.setData({
xingbieIndex:  e.detail.value,
xingbie :this.data.xingbieList[e.detail.value]
})
},

//lingyangzhuangtai, 0
// 下拉变化
lingyangzhuangtaiChange(e) {
this.setData({
lingyangzhuangtaiIndex:  e.detail.value,
lingyangzhuangtai :this.data.lingyangzhuangtaiList[e.detail.value]
})
},










































































































































async submit() {
let that = this
var query = wx.createSelectorQuery();










if(this.data.faxianshijian?.includes("请选择") || this.data.faxianshijian==""){
wx.showToast({
icon: "none",
title: `发现时间不能为空`,
})
return
}




if(this.data.clicktime?.includes("请选择") || this.data.clicktime==""){
wx.showToast({
icon: "none",
title: `最近点击时间不能为空`,
})
return
}








const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
dongwumingcheng: this.data. dongwumingcheng,
zhaopian:this.data.zhaopian?.replace(regex, ""),
dongwuzhonglei: this.data. dongwuzhonglei,
xingbie: this.data. xingbie,
nianling: this.data. nianling,
jingshenzhuangtai: this.data. jingshenzhuangtai,
shentizhuangkuang: this.data. shentizhuangkuang,
shifoujiankang: this.data. shifoujiankang,
faxiandidian: this.data. faxiandidian,
faxianshijian: this.data. faxianshijian,
dongwuxiangqing: getApp().globalData.editorContent,
lingyangzhuangtai: this.data. lingyangzhuangtai,
storeupnum: this.data. storeupnum,
userid: this.data. userid,
}
const detailId= getApp().globalData.detailId
const tableName= `liulangdongwu`

//跨表计算判断
var obj2;
var  ruleForm=obj
obj2 = ruleForm
this.data.refid==""? ruleForm['refid']= getApp().globalData.detailId:""
ruleForm['userid']=getApp().globalData.userInfo.id
var userInfo=getApp().globalData.userInfo


const sessionReadArr=this.data.sessionReadArr
const phonePattern = /^\(?\d{3}\)?[-.\s]?\d{3}[-.\s]?\d{4}$/;
const mobilePattern = /^(?:\+?86)?1[3-9]\d{9}$/;
const emailPattern = /^[A-Za-z0-9._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$/;
const idPattern = /^[1-9]\d{5}(18|19|20)\d{2}(0[1-9]|1[0-2])(0[1-9]|[1-2]\d|3[0-1])\d{3}[\dxX]$/;
const urlPattern = /^(http|https):\/\/[\w\-]+(\.[\w\-]+)+[/#?]?.*$/;

if(!this.data.dongwumingcheng ){
wx.showToast({
icon: "none",
title: `动物名称不能为空`,
})
return
}
























if(this.data.dongwuzhongleiList[this.data.dongwuzhongleiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `动物种类不能为空`,
})
return
}




if(!this.data.xingbie ){
wx.showToast({
icon: "none",
title: `性别不能为空`,
})
return
}






if(this.data.xingbieList[this.data.xingbieIndex]==undefined ){
wx.showToast({
icon: "none",
title: `性别不能为空`,
})
return
}




if(!this.data.nianling ){
wx.showToast({
icon: "none",
title: `年龄不能为空`,
})
return
}
































































let dongwuxiangqing=  getApp().globalData.editorContent
ruleForm['dongwuxiangqing']=getApp().globalData.editorContent
if(dongwuxiangqing==='' ){
wx.showToast({
icon: "none",
title: `动物详情不能为空`,
})
return
}

if(!this.data.lingyangzhuangtai ){
wx.showToast({
icon: "none",
title: `领养状态不能为空`,
})
return
}






if(this.data.lingyangzhuangtaiList[this.data.lingyangzhuangtaiIndex]==undefined ){
wx.showToast({
icon: "none",
title: `领养状态不能为空`,
})
return
}



































//更新跨表属性
var crossuserid;
var crossrefid;
var crossoptnum;

if(this.data.cross) {
wx.setStorageSync('crossCleanType', true);
var statusColumnName = wx.getStorageSync('statusColumnName');
var statusColumnValue = wx.getStorageSync('statusColumnValue');
if (statusColumnName != '') {
obj2 = wx.getStorageSync('crossObj');
if (!statusColumnName.startsWith("[")) {
for (var o in obj2) {
if (statusColumnName.includes(o)){
obj2[o] = statusColumnValue;
}

}
var table = wx.getStorageSync('crossTable');
await update(table, obj2)
} else {

crossuserid =getApp().globalData.userInfo.id
crossrefid =  this.data.id
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.replace(/\[/, "").replace(/\]/, "");
}
}
}
this.data.cross ? (crossrefid = obj2.id, crossuserid =getApp().globalData.userInfo.id) : ""
ruleForm?.crossrefid==undefined? ( ruleForm["crossrefid"] = obj2.id, ruleForm["crossuserid"] =getApp().globalData.userInfo.id ): "";
    ruleForm?.shhf?ruleForm.shhf=this.data.shhf:''
if(crossrefid && crossuserid) {
ruleForm['crossuserid'] =obj2.id
ruleForm['crossrefid'] =getApp().globalData.userInfo.id

this.setData({
ruleForm
})
let params = {
page: 1,
limit: 10,
crossuserid: crossuserid,
crossrefid: crossrefid,
}
const tips = wx.getStorageSync('tips')
let corssRes = await list(`liulangdongwu`, params)
crossoptnum = wx.getStorageSync('statusColumnName');
crossoptnum = crossoptnum.match(/\d+/g);
if (corssRes.data.total >= parseInt(crossoptnum)) {
wx.showToast({
icon: "none",
title: tips,
})
wx.removeStorageSync('crossCleanType');
return ;
}
else {


//跨表计算
















if (ruleForm.id ) {
await update(`liulangdongwu`, ruleForm)
}
else {
await add(`liulangdongwu`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`liulangdongwu`, ruleForm)
}
else {
await add(`liulangdongwu`, ruleForm)
}
}
getApp().globalData.editorContent=''
wx.showToast({
title: '提交成功',
icon: "none"
})
const preId = getApp().globalData.detailId

if(table){
let res = await detail(table, preId)
if(res.code==0){
getApp().globalData.detailList = res.data
}

}



wx.navigateBack({
delta: 1,
complete: () => {
// 触发事件通知，传递需要更新的数据
const pages = getCurrentPages();
if (pages.length >= 1) {
const prePage = pages[pages.length - 1];
prePage.onLoad(); //
}
}
})













},
onHide() {

},

/**
* 生命周期函数--监听页面卸载
*/
onUnload() {

},


/**
* 页面相关事件处理函数--监听用户下拉动作
*/
onPullDownRefresh() {

},

/**
* 页面上拉触底事件的处理函数
*/
onReachBottom() {

},

/**
* 用户点击右上角分享
*/
onShareAppMessage() {

}
})