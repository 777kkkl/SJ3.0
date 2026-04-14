<template>
	<div class="register-container">
		<div class="register-card animate__animated animate__fadeInUp">
			<el-form v-if="pageFlag=='register'" ref="rgsForm" class="rgs-form" :model="rgsForm" :rules="rules">
				<div class="title-container">
					<h3>水径小区外卖管理系统</h3>
				</div>
				<div class="form-content">
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.waimaizhanghao"  autocomplete="off" placeholder="外卖账号" prefix-icon="el-icon-user" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.mima"  autocomplete="off" placeholder="密码" prefix-icon="el-icon-lock" type="password"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.mima2" autocomplete="off" placeholder="确认密码" prefix-icon="el-icon-lock" type="password" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.waimaixingming"  autocomplete="off" placeholder="外卖姓名" prefix-icon="el-icon-postcard" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model.number="ruleForm.nianling"  autocomplete="off" placeholder="年龄" prefix-icon="el-icon-date" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-select v-model="ruleForm.xingbie" placeholder="请选择性别" style="width: 100%">
							<el-option
								v-for="(item,index) in waimaiyuanxingbieOptions"
								v-bind:key="index"
								:label="item"
								:value="item">
							</el-option>
						</el-select>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.lianxidianhua"  autocomplete="off" placeholder="联系电话" prefix-icon="el-icon-phone" type="text"  />
					</el-form-item>
					<el-form-item class="list-item upload-item" v-if="tableName=='waimaiyuan'">
                        <div class="upload-label">头像：</div>
						<file-upload
							tip="点击上传头像"
							action="file/upload"
							:limit="3"
							:multiple="true"
							:fileUrls="ruleForm.touxiang?ruleForm.touxiang:''"
							@change="waimaiyuantouxiangUploadChange"
						></file-upload>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='waimaiyuan'">
						<el-input  v-model="ruleForm.peisongpingtai"  autocomplete="off" placeholder="配送平台" prefix-icon="el-icon-office-building" type="text"  />
					</el-form-item>
					<!-- 隐藏信誉情况字段 -->
					<el-form-item class="list-item" v-if="false">
						<el-input  v-model.number="ruleForm.xinyuqingkuang" readonly autocomplete="off" placeholder="信誉情况" prefix-icon="el-icon-star-off" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.guanlizhanghao"  autocomplete="off" placeholder="管理账号" prefix-icon="el-icon-user" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.mima"  autocomplete="off" placeholder="密码" prefix-icon="el-icon-lock" type="password"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.mima2" autocomplete="off" placeholder="确认密码" prefix-icon="el-icon-lock" type="password" />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.guanlixingming"  autocomplete="off" placeholder="管理姓名" prefix-icon="el-icon-postcard" type="text"  />
					</el-form-item>
					<el-form-item class="list-item upload-item" v-if="tableName=='xiaoquguanliyuan'">
                        <div class="upload-label">头像：</div>
						<file-upload
							tip="点击上传头像"
							action="file/upload"
							:limit="3"
							:multiple="true"
							:fileUrls="ruleForm.touxiang?ruleForm.touxiang:''"
							@change="xiaoquguanliyuantouxiangUploadChange"
						></file-upload>
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.lianxidianhua"  autocomplete="off" placeholder="联系电话" prefix-icon="el-icon-phone" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.xiaoqumingcheng"  autocomplete="off" placeholder="小区名称" prefix-icon="el-icon-house" type="text"  />
					</el-form-item>
					<el-form-item class="list-item" v-if="tableName=='xiaoquguanliyuan'">
						<el-input  v-model="ruleForm.xiaoqudizhi"  autocomplete="off" placeholder="小区地址" prefix-icon="el-icon-location-outline" type="text"  />
					</el-form-item>
				</div>
				<div class="register-btn">
					<el-button type="primary" class="btn-submit" @click="login()">注册</el-button>
					<el-button type="text" class="btn-login" @click="close()">已有账号，直接登录</el-button>
				</div>
			</el-form>
		</div>
	</div>
</template>

<script>
	import 'animate.css'
export default {
	data() {
		return {
			ruleForm: {
			},
			forgetForm: {},
            pageFlag : '',
			tableName:"",
			rules: {},
            waimaiyuanxingbieOptions: [],
		};
	},
	mounted(){
		this.pageFlag = this.$route.query.pageFlag
		if(this.$route.query.pageFlag=='register'){

			let table = this.$storage.get("loginTable");
			this.tableName = table;
			if(this.tableName=='waimaiyuan'){
				this.ruleForm = {
					waimaizhanghao: '',
					mima: '',
					waimaixingming: '',
					nianling: '',
					xingbie: '',
					lianxidianhua: '',
					touxiang: '',
					peisongpingtai: '',
					xinyuqingkuang: '100',
				}
			}
			if(this.tableName=='xiaoquguanliyuan'){
				this.ruleForm = {
					guanlizhanghao: '',
					mima: '',
					guanlixingming: '',
					touxiang: '',
					lianxidianhua: '',
					xiaoqumingcheng: '',
					xiaoqudizhi: '',
				}
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.waimaizhanghao = [{ required: true, message: '请输入外卖账号', trigger: 'blur' }]
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.waimaixingming = [{ required: true, message: '请输入外卖姓名', trigger: 'blur' }]
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.lianxidianhua = [{ required: true, message: '请输入联系电话', trigger: 'blur' }]
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.touxiang = [{ required: true, message: '请输入头像', trigger: 'blur' }]
			}
			if ('waimaiyuan' == this.tableName) {
				this.rules.peisongpingtai = [{ required: true, message: '请输入配送平台', trigger: 'blur' }]
			}
			if ('xiaoquguanliyuan' == this.tableName) {
				this.rules.guanlizhanghao = [{ required: true, message: '请输入管理账号', trigger: 'blur' }]
			}
			if ('xiaoquguanliyuan' == this.tableName) {
				this.rules.mima = [{ required: true, message: '请输入密码', trigger: 'blur' }]
			}
			if ('xiaoquguanliyuan' == this.tableName) {
				this.rules.xiaoqumingcheng = [{ required: true, message: '请输入小区名称', trigger: 'blur' }]
			}
			if ('xiaoquguanliyuan' == this.tableName) {
				this.rules.xiaoqudizhi = [{ required: true, message: '请输入小区地址', trigger: 'blur' }]
			}
			this.waimaiyuanxingbieOptions = "男,女".split(',')
		}
	},
	created() {
	},
	destroyed() {
		  	},
	methods: {
		changeRules(name){
			if(this.rules[name]){
				return true
			}
			return false
		},
		// 获取uuid
		getUUID () {
			return new Date().getTime();
		},
		close(){
			this.$router.push({ path: "/login" });
		},
        waimaiyuantouxiangUploadChange(fileUrls) {
            this.ruleForm.touxiang = fileUrls;
        },
        xiaoquguanliyuantouxiangUploadChange(fileUrls) {
            this.ruleForm.touxiang = fileUrls;
        },

        // 多级联动参数


		// 注册
		login() {
			var url=this.tableName+"/register";
			if((!this.ruleForm.waimaizhanghao) && `waimaiyuan` == this.tableName){
				this.$message.error(`外卖账号不能为空`);
				return
			}
			if((!this.ruleForm.mima) && `waimaiyuan` == this.tableName){
				this.$message.error(`密码不能为空`);
				return
			}
			if((this.ruleForm.mima!=this.ruleForm.mima2) && `waimaiyuan` == this.tableName){
				this.$message.error(`两次密码输入不一致`);
				return
			}
			if((!this.ruleForm.waimaixingming) && `waimaiyuan` == this.tableName){
				this.$message.error(`外卖姓名不能为空`);
				return
			}
			if(`waimaiyuan` == this.tableName && this.ruleForm.nianling &&(!this.$validate.isIntNumer(this.ruleForm.nianling))){
				this.$message.error(`年龄应输入整数`);
				return
			}
			if((!this.ruleForm.lianxidianhua) && `waimaiyuan` == this.tableName){
				this.$message.error(`联系电话不能为空`);
				return
			}
			if(`waimaiyuan` == this.tableName && this.ruleForm.lianxidianhua &&(!this.$validate.isMobile(this.ruleForm.lianxidianhua))){
				this.$message.error(`联系电话应输入手机格式`);
				return
			}
            if(this.ruleForm.touxiang!=null) {
                this.ruleForm.touxiang = this.ruleForm.touxiang.replace(new RegExp(this.$base.url,"g"),"");
            }
			if((!this.ruleForm.touxiang) && `waimaiyuan` == this.tableName){
				this.$message.error(`头像不能为空`);
				return
			}
			if((!this.ruleForm.peisongpingtai) && `waimaiyuan` == this.tableName){
				this.$message.error(`配送平台不能为空`);
				return
			}
			// 注释掉信誉情况验证，因为字段已隐藏
			/*if(`waimaiyuan` == this.tableName && this.ruleForm.xinyuqingkuang &&(!this.$validate.isIntNumer(this.ruleForm.xinyuqingkuang)){
				this.$message.error(`信誉情况应输入整数`);
				return
			}*/
			if((!this.ruleForm.guanlizhanghao) && `xiaoquguanliyuan` == this.tableName){
				this.$message.error(`管理账号不能为空`);
				return
			}
			if((!this.ruleForm.mima) && `xiaoquguanliyuan` == this.tableName){
				this.$message.error(`密码不能为空`);
				return
			}
			if((this.ruleForm.mima!=this.ruleForm.mima2) && `xiaoquguanliyuan` == this.tableName){
				this.$message.error(`两次密码输入不一致`);
				return
			}
			if(`xiaoquguanliyuan` == this.tableName && this.ruleForm.lianxidianhua &&(!this.$validate.isMobile(this.ruleForm.lianxidianhua))){
				this.$message.error(`联系电话应输入手机格式`);
				return
			}
			if((!this.ruleForm.xiaoqumingcheng) && `xiaoquguanliyuan` == this.tableName){
				this.$message.error(`小区名称不能为空`);
				return
			}
			if((!this.ruleForm.xiaoqudizhi) && `xiaoquguanliyuan` == this.tableName){
				this.$message.error(`小区地址不能为空`);
				return
			}
			this.$http({
				url: url,
				method: "post",
				data:this.ruleForm
			}).then(({ data }) => {
				if (data && data.code === 0) {
					this.$message({
						message: "注册成功",
						type: "success",
						duration: 1500,
						onClose: () => {
							this.$router.replace({ path: "/login" });
						}
					});
				} else {
					this.$message.error(data.msg);
				}
			});
		}
	}
};
</script>

<style lang="scss" scoped>
.register-container {
	min-height: 100vh;
	width: 100%;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
	background-size: cover;
	padding: 20px 0;
}

.register-card {
	background: #ffffff;
	width: 600px;
	padding: 40px;
	border-radius: 8px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
	max-height: 90vh;
	overflow-y: auto;
}

.title-container {
	text-align: center;
	margin-bottom: 30px;
	h3 {
		margin: 0;
		color: #1890ff;
		font-size: 24px;
		font-weight: 600;
	}
}

.form-content {
	padding: 0 20px;
}

.list-item {
	margin-bottom: 20px;
	::v-deep  .el-input__inner {
		height: 40px;
		line-height: 40px;
	}
}

.upload-item {
    display: flex;
    flex-direction: column;
    align-items: flex-start;
    
    .upload-label {
        font-size: 14px;
        color: #606266;
        margin-bottom: 10px;
    }
}

.register-btn {
	display: flex;
	flex-direction: column;
	align-items: center;
	margin-top: 30px;
	
	.btn-submit {
		width: 100%;
		padding: 12px 0;
		font-size: 16px;
		background: #1890ff;
		border-color: #1890ff;
		letter-spacing: 2px;
		transition: all 0.3s;
		
		&:hover {
			background: #40a9ff;
			border-color: #40a9ff;
			transform: translateY(-1px);
			box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
		}
	}

	.btn-login {
		margin-top: 15px;
		color: #666;
		&:hover {
			color: #1890ff;
		}
	}
}

/* Scrollbar for register card */
.register-card::-webkit-scrollbar {
	width: 6px;
}
.register-card::-webkit-scrollbar-thumb {
	background: #ddd;
	border-radius: 3px;
}
</style>
