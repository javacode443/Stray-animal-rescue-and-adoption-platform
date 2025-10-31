<template>
	<div>
		<el-dialog v-model="formVisible" :title="formTitle" width="80%" destroy-on-close :fullscreen='false'>
			<el-form class="formModel_form" ref="formRef" :model="form" label-width="$template2.back.add.form.base.labelWidth" :rules="rules">
				<el-row>
					<el-col :span="12">
						<el-form-item label="动物名称" prop="dongwumingcheng">
							<el-input class="list_inp" v-model="form.dongwumingcheng" placeholder="动物名称"
								 type="text" 								:readonly="!isAdd||disabledForm.dongwumingcheng?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="24">
						<el-form-item prop="zhaopian"
									  label="照片"
						>
							<uploads
								:disabled="!isAdd||disabledForm.zhaopian?true:false"
								action="file/upload"

								tip="请上传照片"
								:limit="3"
								style="width: 100%;text-align: left;"
								:fileUrls="form.zhaopian?form.zhaopian:''" 
								@change="zhaopianUploadSuccess">
							</uploads>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="动物种类" prop="dongwuzhonglei">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.dongwuzhonglei?true:false"
								v-model="form.dongwuzhonglei" 
								placeholder="请选择动物种类"
								>
								<el-option v-for="(item,index) in dongwuzhongleiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="性别" prop="xingbie">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.xingbie?true:false"
								v-model="form.xingbie" 
								placeholder="请选择性别"
								>
								<el-option v-for="(item,index) in xingbieLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="年龄" prop="nianling">
							<el-input class="list_inp" v-model="form.nianling" placeholder="年龄"
								 type="text" 								:readonly="!isAdd||disabledForm.nianling?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="精神状态" prop="jingshenzhuangtai">
							<el-input class="list_inp" v-model="form.jingshenzhuangtai" placeholder="精神状态"
								 type="text" 								:readonly="!isAdd||disabledForm.jingshenzhuangtai?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="身体状况" prop="shentizhuangkuang">
							<el-input class="list_inp" v-model="form.shentizhuangkuang" placeholder="身体状况"
								 type="text" 								:readonly="!isAdd||disabledForm.shentizhuangkuang?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="是否健康" prop="shifoujiankang">
							<el-input class="list_inp" v-model="form.shifoujiankang" placeholder="是否健康"
								 type="text" 								:readonly="!isAdd||disabledForm.shifoujiankang?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="发现地点" prop="faxiandidian">
							<el-input class="list_inp" v-model="form.faxiandidian" placeholder="发现地点"
								 type="text" 								:readonly="!isAdd||disabledForm.faxiandidian?true:false" />
						</el-form-item>
					</el-col>

					<el-col :span="12">
						<el-form-item label="发现时间" prop="faxianshijian">
							<el-date-picker
								class="list_date"
								v-model="form.faxianshijian"
								format="YYYY 年 MM 月 DD 日"
								value-format="YYYY-MM-DD"
								type="datetime"
								:readonly="!isAdd||disabledForm.faxianshijian?true:false"
								placeholder="请选择发现时间" />
						</el-form-item>
					</el-col>
					<el-col :span="12">
						<el-form-item label="领养状态" prop="lingyangzhuangtai">
							<el-select
								class="list_sel"
								:disabled="!isAdd||disabledForm.lingyangzhuangtai?true:false"
								v-model="form.lingyangzhuangtai" 
								placeholder="请选择领养状态"
								>
								<el-option v-for="(item,index) in lingyangzhuangtaiLists" :label="item"
									:value="item"
									>
								</el-option>
							</el-select>
						</el-form-item>
					</el-col>
					<el-col :span="24">
						<el-form-item label="动物详情" prop="dongwuxiangqing">
							<editor :value="form.dongwuxiangqing" placeholder="请输入动物详情" :readonly="!isAdd||disabledForm.dongwuxiangqing?true:false"
								class="list_editor" @change="(e)=>editorChange(e,'dongwuxiangqing')"></editor>
						</el-form-item>
					</el-col>
				</el-row>
			</el-form>
			<template #footer v-if="isAdd||type=='logistics'||type=='reply'">
				<span class="formModel_btn_box">
					<el-button class="formModel_cancel" @click="closeClick">取消</el-button>
					<el-button class="formModel_confirm" type="primary" @click="save"
						>
						提交
					</el-button>
				</span>
			</template>
		</el-dialog>
	</div>
</template>
<script setup>
	import {
		reactive,
		ref,
		getCurrentInstance,
		nextTick,
		computed,
		defineEmits
	} from 'vue'
	const context = getCurrentInstance()?.appContext.config.globalProperties;	
	const emit = defineEmits(['formModelChange'])
	//基础信息
	const tableName = 'liulangdongwu'
	const formName = '流浪动物'
	//基础信息
	//form表单
	const form = ref({})
	const disabledForm = ref({
		dongwumingcheng : false,
		zhaopian : false,
		dongwuzhonglei : false,
		xingbie : false,
		nianling : false,
		jingshenzhuangtai : false,
		shentizhuangkuang : false,
		shifoujiankang : false,
		faxiandidian : false,
		faxianshijian : false,
		dongwuxiangqing : false,
		lingyangzhuangtai : false,
		storeupnum : false,
		clicktime : false,
		userid : false,
	})
	const formVisible = ref(false)
	const isAdd = ref(false)
	const formTitle = ref('')
	//表单验证
	//匹配整数
	const validateIntNumber = (rule, value, callback) => {
		if (!value) {
			callback();
		} else if (!context?.$toolUtil.isIntNumer(value)) {
			callback(new Error("请输入整数"));
		} else {
			callback();
		}
	}
	//匹配数字
	const validateNumber = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isNumber(value)) {
			callback(new Error("请输入数字"));
		} else {
			callback();
		}
	}
	//匹配手机号码
	const validateMobile = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isMobile(value)) {
			callback(new Error("请输入正确的手机号码"));
		} else {
			callback();
		}
	}
	//匹配电话号码
	const validatePhone = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isPhone(value)) {
			callback(new Error("请输入正确的电话号码"));
		} else {
			callback();
		}
	}
	//匹配邮箱
	const validateEmail = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isEmail(value)) {
			callback(new Error("请输入正确的邮箱地址"));
		} else {
			callback();
		}
	}
	//匹配身份证
	const validateIdCard = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.checkIdCard(value)) {
			callback(new Error("请输入正确的身份证号码"));
		} else {
			callback();
		}
	}
	//匹配网站地址
	const validateUrl = (rule, value, callback) => {
		if(!value){
			callback();
		} else if (!context?.$toolUtil.isURL(value)) {
			callback(new Error("请输入正确的URL地址"));
		} else {
			callback();
		}
	}
	const rules = ref({
		dongwumingcheng: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		zhaopian: [
		],
		dongwuzhonglei: [
		],
		xingbie: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		nianling: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		jingshenzhuangtai: [
		],
		shentizhuangkuang: [
		],
		shifoujiankang: [
		],
		faxiandidian: [
		],
		faxianshijian: [
		],
		dongwuxiangqing: [
		],
		lingyangzhuangtai: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
		storeupnum: [
			{ validator: validateIntNumber, trigger: 'blur' },
		],
		clicktime: [
		],
		userid: [
			{required: true,message: '请输入',trigger: 'blur'}, 
		],
	})
	//表单验证
	
	const formRef = ref(null)
	const id = ref(0)
	const type = ref('')
	//照片上传回调
	const zhaopianUploadSuccess=(e)=>{
		form.value.zhaopian = e
	}
	//动物种类列表
	const dongwuzhongleiLists = ref([])
	//性别列表
	const xingbieLists = ref([])
	//领养状态列表
	const lingyangzhuangtaiLists = ref([])
	//methods

	//获取唯一标识
	const getUUID =()=> {
      return new Date().getTime();
    }
	//重置
	const resetForm = () => {
		form.value = {
			dongwumingcheng: '',
			zhaopian: '',
			dongwuzhonglei: '',
			xingbie: '',
			nianling: '',
			jingshenzhuangtai: '',
			shentizhuangkuang: '',
			shifoujiankang: '',
			faxiandidian: '',
			faxianshijian: '',
			dongwuxiangqing: '',
			lingyangzhuangtai: '未领养',
			storeupnum: '0',
			clicktime: '',
			userid: '',
		}
	}
	//获取info
	const getInfo = ()=>{
		context?.$http({
			url: `${tableName}/info/${id.value}`,
			method: 'get'
		}).then(res => {
			let reg=new RegExp('../../../file','g')
			res.data.data.dongwuxiangqing = res.data.data.dongwuxiangqing?(res.data.data.dongwuxiangqing.replace(reg,'../../../cl91035210/file')):'';
			form.value = res.data.data
			formVisible.value = true
		})
	}
	const crossRow = ref('')
	const crossTable = ref('')
	const crossTips = ref('')
	const crossColumnName = ref('')
	const crossColumnValue = ref('')
	//初始化
	const init=(formId=null,formType='add',formNames='',row=null,table=null,statusColumnName=null,tips=null,statusColumnValue=null)=>{
		resetForm()
			form.value.faxianshijian = context?.$toolUtil.getCurDate()
		if(formId){
			id.value = formId
			type.value = formType
		}
		if(formType == 'add'){
			isAdd.value = true
			formTitle.value = '新增' + formName
			formVisible.value = true
		}else if(formType == 'info'){
			isAdd.value = false
			formTitle.value = '查看' + formName
			getInfo()
		}else if(formType == 'edit'){
			isAdd.value = true
			formTitle.value = '修改' + formName
			getInfo()
		}
		else if(formType == 'cross'){
			isAdd.value = true
			formTitle.value = formNames
			// getInfo()
			for(let x in row){
				if(x=='dongwumingcheng'){
					form.value.dongwumingcheng = row[x];
					disabledForm.value.dongwumingcheng = true;
					continue;
				}
				if(x=='zhaopian'){
					form.value.zhaopian = row[x];
					disabledForm.value.zhaopian = true;
					continue;
				}
				if(x=='dongwuzhonglei'){
					form.value.dongwuzhonglei = row[x];
					disabledForm.value.dongwuzhonglei = true;
					continue;
				}
				if(x=='xingbie'){
					form.value.xingbie = row[x];
					disabledForm.value.xingbie = true;
					continue;
				}
				if(x=='nianling'){
					form.value.nianling = row[x];
					disabledForm.value.nianling = true;
					continue;
				}
				if(x=='jingshenzhuangtai'){
					form.value.jingshenzhuangtai = row[x];
					disabledForm.value.jingshenzhuangtai = true;
					continue;
				}
				if(x=='shentizhuangkuang'){
					form.value.shentizhuangkuang = row[x];
					disabledForm.value.shentizhuangkuang = true;
					continue;
				}
				if(x=='shifoujiankang'){
					form.value.shifoujiankang = row[x];
					disabledForm.value.shifoujiankang = true;
					continue;
				}
				if(x=='faxiandidian'){
					form.value.faxiandidian = row[x];
					disabledForm.value.faxiandidian = true;
					continue;
				}
				if(x=='faxianshijian'){
					form.value.faxianshijian = row[x];
					disabledForm.value.faxianshijian = true;
					continue;
				}
				if(x=='dongwuxiangqing'){
					form.value.dongwuxiangqing = row[x];
					disabledForm.value.dongwuxiangqing = true;
					continue;
				}
				if(x=='lingyangzhuangtai'){
					form.value.lingyangzhuangtai = row[x];
					disabledForm.value.lingyangzhuangtai = true;
					continue;
				}
				if(x=='storeupnum'){
					form.value.storeupnum = row[x];
					disabledForm.value.storeupnum = true;
					continue;
				}
				if(x=='clicktime'){
					form.value.clicktime = row[x];
					disabledForm.value.clicktime = true;
					continue;
				}
				if(x=='userid'){
					form.value.userid = row[x];
					disabledForm.value.userid = true;
					continue;
				}
			}
			if(row){
				crossRow.value = row
			}
			if(table){
				crossTable.value = table
			}
			if(tips){
				crossTips.value = tips
			}
			if(statusColumnName){
				crossColumnName.value = statusColumnName
			}
			if(statusColumnValue){
				crossColumnValue.value = statusColumnValue
			}
			form.value.lingyangzhuangtai='未领养'
			form.value.storeupnum='0'
			formVisible.value = true
		}

		context?.$http({
			url: `${context?.$toolUtil.storageGet('sessionTable')}/session`,
			method: 'get'
		}).then(res => {
			var json = res.data.data
		})
		context?.$http({
			url: `option/dongwuzhonglei/zhonglei`,
			method: 'get'
		}).then(res=>{
			dongwuzhongleiLists.value = res.data.data
		})
		xingbieLists.value = "公,母".split(',')
		lingyangzhuangtaiLists.value = "已领养,未领养".split(',')
	}
	//初始化
	//声明父级调用
	defineExpose({
		init
	})
	//关闭
	const closeClick = () => {
		formVisible.value = false
	}
	//富文本
	const editorChange = (e,name) =>{
		form.value[name] = e
	}
	//提交
	const save=()=>{
		if(form.value.zhaopian!=null) {
			form.value.zhaopian = form.value.zhaopian.replace(new RegExp(context?.$config.url,"g"),"");
		}
		var table = crossTable.value
		var objcross = JSON.parse(JSON.stringify(crossRow.value))
		let crossUserId = ''
		let crossRefId = ''
		let crossOptNum = ''
		if(type.value == 'cross'){
			if(crossColumnName.value!=''){
				if(!crossColumnName.value.startsWith('[')){
					for(let o in objcross){
						if(o == crossColumnName.value){
							objcross[o] = crossColumnValue.value
						}
					}
					//修改跨表数据
					changeCrossData(objcross)
				}else{
					crossUserId = context?.$toolUtil.storageGet('userid')
					crossRefId = objcross['id']
					crossOptNum = crossColumnName.value.replace(/\[/,"").replace(/\]/,"")
				}
			}
		}
		formRef.value.validate((valid)=>{
			if(valid){
				if(crossUserId&&crossRefId){
					form.value.crossuserid = crossUserId
					form.value.crossrefid = crossRefId
					let params = {
						page: 1,
						limit: 1000, 
						crossuserid:form.value.crossuserid,
						crossrefid:form.value.crossrefid,
					}
					context?.$http({
						url: `${tableName}/page`,
						method: 'get', 
						params: params 
					}).then(res=>{
						if(res.data.data.total>=crossOptNum){
							context?.$toolUtil.message(`${crossTips.value}`,'error')
							return false
						}else{
							context?.$http({
								url: `${tableName}/${!form.value.id ? "save" : "update"}`,
								method: 'post', 
								data: form.value 
							}).then(res=>{
								context?.$toolUtil.message(`操作成功`,'success',()=>{
									formVisible.value = false
									emit('formModelChange')
								})
							})
						}
					})
				}else{
					context?.$http({
						url: `${tableName}/${!form.value.id ? "save" : "update"}`,
						method: 'post', 
						data: form.value 
					}).then(res=>{
						context?.$toolUtil.message(`操作成功`,'success',()=>{
							formVisible.value = false
							emit('formModelChange')
						})
					})
				}
			}
		})
	}
	//修改跨表数据
	const changeCrossData=(row)=>{
		context?.$http({
			url: `${crossTable.value}/update`,
			method: 'post',
			data: row
		}).then(res=>{})
	}
</script>
<style lang="scss" scoped>
	// 表单
	.formModel_form{
		border: 0px solid #ddd;
		border-radius: 4px;
		padding: 30px;
		margin: 0;
		background: none;
		// form item
		:deep(.el-form-item) {
			margin: 0 150px 20px 0;
			background: none;
			display: flex;
			//label
			.el-form-item__label {
			 background: none;
			 font-weight: 500;
			 display: block;
			 width: 150px;
			 min-width: 150px;
			 text-align: right;
			}
			// 内容盒子
			.el-form-item__content {
				display: flex;
				width: calc(100% - 120px);
				justify-content: flex-start;
				align-items: center;
				flex-wrap: wrap;
				// 输入框
				.list_inp {
					border: 0px solid #ddd;
					border-radius: 30px;
					padding: 0 10px;
					background: #C61C1420;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 350px;
					height: 36px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
						padding: 0;
					}
					.is-focus {
						box-shadow: none !important;
					}
				}
				//日期选择器
				.list_date {
					border: 0px solid #ddd;
					border-radius: 30px;
					background: #C61C1420;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 350px;
					//去掉默认样式
					.el-input__wrapper{
						border: none;
						box-shadow: none;
						background: none;
						border-radius: 0;
						height: 100%;
					}
				}
				// 下拉框
				.list_sel {
					border: 0px solid #ddd;
					border-radius: 30px;
					padding: 0 10px;
					background: #C61C1420;
					width: auto;
					line-height: 36px;
					box-sizing: border-box;
					min-width: 350px;
					//去掉默认样式
					.select-trigger{
						height: 100%;
						.el-input{
							height: 100%;
							.el-input__wrapper{
								border: none;
								box-shadow: none;
								background: none;
								border-radius: 0;
								height: 100%;
								padding: 0;
							}
							.is-focus {
								box-shadow: none !important;
							}
						}
					}
				}
				// 富文本
				.list_editor {
					background-color: #C61C1420;
					border-radius: 0;
					padding: 0;
					margin: 0 0 20px;
					width: auto;
					border-color: #ccc;
					border-width: 0;
					border-style: solid;
					min-width: 600px;
					height: auto;
				}
				//图片上传样式
				.el-upload-list  {
					//提示语
					.el-upload__tip {
						margin: 7px 0 0;
						color: #666;
						display: flex;
						font-size: 14px;
						justify-content: flex-start;
						align-items: center;
					}
					//外部盒子
					.el-upload--picture-card {
						border: 0px solid #ddd;
						cursor: pointer;
						background-color: #C61C1420;
						border-radius: 30px;
						width: 120px;
						line-height: 70px;
						text-align: center;
						height: 60px;
						//图标
						.el-icon{
							color: #666;
							font-size: 24px;
						}
					}
					.el-upload-list__item {
						border: 0px solid #ddd;
						cursor: pointer;
						background-color: #C61C1420;
						border-radius: 30px;
						width: 120px;
						line-height: 70px;
						text-align: center;
						height: 60px;
					}
				}
			}
		}
	}
	// 按钮盒子
	.formModel_btn_box {
		padding: 0 0 0 150px;
		margin: 20px 0 0;
		display: flex;
		width: 100%;
		align-items: center;
		.formModel_cancel {
			border: 0;
			cursor: pointer;
			border-radius: 30px;
			padding: 0 24px;
			margin: 0 20px 0 0;
			color: #fff;
			background: #C61C1450;
			width: auto;
			font-size: 14px;
			min-width: 100px;
			height: 36px;
		}
		.formModel_cancel:hover {
		}
		
		.formModel_confirm {
			border: 0px solid #f69a28;
			cursor: pointer;
			border-radius: 30px;
			padding: 0 24px;
			margin: 0 20px 0 0;
			color: #fff;
			background: linear-gradient(270deg, rgba(246,154,40,1) 0%, rgba(255,186,101,1) 50%, rgba(246,154,40,1) 100%);
			width: auto;
			font-size: 14px;
			min-width: 100px;
			height: 36px;
		}
		.formModel_confirm:hover {
		}
	}
</style>