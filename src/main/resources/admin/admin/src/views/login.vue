<template>
	<div class="login-container">
		<div class="login-card animate__animated animate__fadeInUp">
			<div class="title-container">
				<h3>水径小区外卖管理系统</h3>
			</div>
			<el-form class="login-form" ref="rulesForm" :model="rulesForm">
				
				<div v-if="loginType==1" class="form-item">
					<el-input 
						prefix-icon="el-icon-user" 
						placeholder="请输入账号" 
						v-model="rulesForm.username"
						clearable>
					</el-input>
				</div>
				
				<div v-if="loginType==1" class="form-item">
					<el-input 
						prefix-icon="el-icon-lock" 
						placeholder="请输入密码" 
						v-model="rulesForm.password" 
						show-password
						clearable>
					</el-input>
				</div>

				<div class="form-item role-select" v-if="roles.length>1">
					<el-radio-group v-model="rulesForm.role">
						<el-radio 
							v-if="loginType==1||(loginType==2&&item.roleName!='管理员')" 
							v-for="item in roles" 
							:key="item.roleName" 
							:label="item.roleName">
							{{item.roleName}}
						</el-radio>
					</el-radio-group>
				</div>

				<div class="login-btn">
					<el-button v-if="loginType==1" type="primary" class="btn-login" @click="login()">登录</el-button>
					<el-button type="text" class="btn-register" @click="register('waimaiyuan')">注册外卖员</el-button>
				</div>
			</el-form>
		</div>
	</div>
</template>

<script>
	import 'animate.css'
	import menu from "@/utils/menu";
	export default {
		data() {
			return {
				verifyCheck2: false,
				flag: false,
				baseUrl:this.$base.url,
				loginType: 1,
				rulesForm: {
					username: "",
					password: "",
					role: "",
				},
				menus: [],
				roles: [],
				tableName: "",
				showPassword: false,
			};
		},
		mounted() {
			let menus = menu.list();
			this.menus = menus;

			for (let i = 0; i < this.menus.length; i++) {
				if (this.menus[i].hasBackLogin=='是') {
					this.roles.push(this.menus[i])
				}
			}

		},
		created() {

		},
		destroyed() {
		},
		components: {
		},
		methods: {

			//注册
			register(tableName){
				this.$storage.set("loginTable", tableName);
				this.$router.push({path:'/register',query:{pageFlag:'register'}})
			},
			// 登陆
			login() {

				if (!this.rulesForm.username) {
					this.$message.error("请输入用户名");
					return;
				}
				if (!this.rulesForm.password) {
					this.$message.error("请输入密码");
					return;
				}
				if(this.roles.length>1) {
					if (!this.rulesForm.role) {
						this.$message.error("请选择角色");
						return;
					}

					let menus = this.menus;
					for (let i = 0; i < menus.length; i++) {
						if (menus[i].roleName == this.rulesForm.role) {
							this.tableName = menus[i].tableName;
						}
					}
				} else {
					this.tableName = this.roles[0].tableName;
					this.rulesForm.role = this.roles[0].roleName;
				}

				this.loginPost()
			},
			loginPost() {
				this.$http({
					url: `${this.tableName}/login?username=${this.rulesForm.username}&password=${this.rulesForm.password}`,
					method: "post"
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.$storage.set("Token", data.token);
						this.$storage.set("role", this.rulesForm.role);
						this.$storage.set("sessionTable", this.tableName);
						this.$storage.set("adminName", this.rulesForm.username);
						this.$router.replace({ path: "/" });
					} else {
						this.$message.error(data.msg);
					}
				});
			},
		}
	}
</script>

<style lang="scss" scoped>
.login-container {
	min-height: 100vh;
	width: 100%;
	display: flex;
	justify-content: center;
	align-items: center;
	background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
	background-size: cover;
	position: relative;
	overflow: hidden;
}

.login-card {
	background: #ffffff;
	width: 450px;
	padding: 50px 40px;
	border-radius: 8px;
	box-shadow: 0 15px 30px rgba(0, 0, 0, 0.1);
	text-align: center;
}

.title-container {
	margin-bottom: 40px;
	h3 {
		margin: 0;
		color: #1890ff;
		font-size: 28px;
		font-weight: 600;
		letter-spacing: 1px;
	}
}

.form-item {
	margin-bottom: 25px;
}

.role-select {
	text-align: left;
	margin-bottom: 30px;
	::v-deep  .el-radio {
		margin-right: 20px;
		margin-bottom: 10px;
		.el-radio__label {
			font-size: 14px;
			padding-left: 8px;
		}
	}
}

.login-btn {
	display: flex;
	flex-direction: column;
	align-items: center;
	
	.btn-login {
		width: 100%;
		padding: 12px 0;
		font-size: 16px;
		background: #1890ff;
		border-color: #1890ff;
		border-radius: 4px;
		font-weight: 500;
		letter-spacing: 2px;
		transition: all 0.3s;
		
		&:hover {
			background: #40a9ff;
			border-color: #40a9ff;
			transform: translateY(-1px);
			box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
		}
	}

	.btn-register {
		margin-top: 15px;
		color: #666;
		font-size: 14px;
		&:hover {
			color: #1890ff;
		}
	}
}

::v-deep  .el-input__inner {
	height: 45px;
	line-height: 45px;
	border-radius: 4px;
	border: 1px solid #dcdfe6;
	&:focus {
		border-color: #1890ff;
	}
}

::v-deep  .el-input__icon {
	line-height: 45px;
	font-size: 16px;
	color: #909399;
}
</style>
