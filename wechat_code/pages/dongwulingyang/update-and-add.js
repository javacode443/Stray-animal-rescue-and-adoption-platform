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
dongwuzhongleiList:"${column.customize}".split(','),
dongwuzhongleiIndex:null,
xingbieList:"公,母".split(','),
xingbieIndex:null,
shenqingshuoming:"",
shenqingshijian:"请选择时间",
showshenqingshijian:false,
yonghuzhanghao:"",
yonghuxingming:"",
shoujihaoma:"",
sfsh: '待审核',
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


if(o=='shenqingshuoming'){
refobjempty["shenqingshuoming"]=obj[o]
ro.shenqingshuoming = true;
continue;
}else{
}


if(o=='shenqingshijian'){
refobjempty["shenqingshijian"]=obj[o]
ro.shenqingshijian = true;
continue;
}else{
}


if(o=='yonghuzhanghao'){
refobjempty["yonghuzhanghao"]=obj[o]
ro.yonghuzhanghao = true;
continue;
}else{
}


if(o=='yonghuxingming'){
refobjempty["yonghuxingming"]=obj[o]
ro.yonghuxingming = true;
continue;
}else{
}


if(o=='shoujihaoma'){
refobjempty["shoujihaoma"]=obj[o]
ro.shoujihaoma = true;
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


const  def_3= null  ;
this.data.xingbieList.map((v, index) => {
if (v == data.xingbie|| (v == def_3 && def_3 !=null)) {
this.setData({
xingbieIndex: index,
xingbie: v
})
}else if (this.data.xingbieList.length == 1) {
this.setData({
xingbieIndex: 0,
xingbie: v,
xingbieList:[def_3]
})
}
})




const url = wx.getStorageSync("baseURL") + "/"
const detailList = data
let  objtemp= {
detailList,
dongwumingcheng: data.dongwumingcheng,
shenqingshuoming: data.shenqingshuoming,
shenqingshijian:utils.getCurrentDate("yMDhms"),
yonghuzhanghao: data.yonghuzhanghao,
yonghuxingming: data.yonghuxingming,
shoujihaoma: data.shoujihaoma,
shhf: data.shhf,
sfsh: '待审核',

}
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
let yonghuzhanghao= getApp().globalData.userInfo.yonghuzhanghao
ro.yonghuzhanghao=true
this.setData({
yonghuzhanghao,
})
sessionReadArr.push('yonghuzhanghao')
let yonghuxingming= getApp().globalData.userInfo.yonghuxingming
ro.yonghuxingming=true
this.setData({
yonghuxingming,
})
sessionReadArr.push('yonghuxingming')
let shoujihaoma= getApp().globalData.userInfo.shoujihaoma
ro.shoujihaoma=true
this.setData({
shoujihaoma,
})
sessionReadArr.push('shoujihaoma')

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
shenqingshijian:utils.getCurrentDate("yMDhms")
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














































































shhfInput(e){
this.setData({
shhf: e.detail.value // 每次输入变化时更新文本框的值
});},




















async submit() {
let that = this
var query = wx.createSelectorQuery();





if(this.data.shenqingshijian?.includes("请选择") || this.data.shenqingshijian==""){
wx.showToast({
icon: "none",
title: `申请时间不能为空`,
})
return
}












const baseURL = wx.getStorageSync('baseURL') + "/"
const regex = new RegExp(baseURL, "g");
const obj={
dongwumingcheng: this.data. dongwumingcheng,
dongwuzhonglei: this.data. dongwuzhonglei,
xingbie: this.data. xingbie,
shenqingshuoming: this.data. shenqingshuoming,
shenqingshijian: this.data. shenqingshijian,
yonghuzhanghao: this.data. yonghuzhanghao,
yonghuxingming: this.data. yonghuxingming,
shoujihaoma: this.data. shoujihaoma,
sfsh:this.data.sfsh,
}
const detailId= getApp().globalData.detailId
const tableName= `dongwulingyang`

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










































const valueshoujihaoma = this.data.shoujihaoma;

if (!mobilePattern.test(valueshoujihaoma)) {
wx.showToast({
icon: "none",
title: `手机号码应输入手机格式`,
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
let corssRes = await list(`dongwulingyang`, params)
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
await update(`dongwulingyang`, ruleForm)
}
else {
await add(`dongwulingyang`, ruleForm)
}
}


}
else {


//跨表计算
if (ruleForm.id || this.data.editStatus) {
this.data.editStatus?ruleForm['id']= getApp().globalData.detailId:""
await update(`dongwulingyang`, ruleForm)
}
else {
await add(`dongwulingyang`, ruleForm)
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