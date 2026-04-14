<template>
	<div class="login-container">
		<!-- 动态背景粒子效果 -->
		<div id="particles-js"></div>
		
		<!-- 登录卡片 -->
		<div class="login-card animate__animated animate__fadeInUp">
			<div class="title-container">
				<h3>水径小区外卖管理系统</h3>
				<p class="subtitle">高效管理，便捷服务</p>
			</div>
			
			<el-form class="login-form" ref="rulesForm" :model="rulesForm">
				
				<div v-if="loginType==1" class="form-item">
					<el-input 
						prefix-icon="el-icon-user" 
						placeholder="请输入账号" 
						v-model="rulesForm.username"
						clearable
						class="input-with-spacing">
					</el-input>
				</div>
				
				<div v-if="loginType==1" class="form-item">
					<el-input 
						prefix-icon="el-icon-lock" 
						placeholder="请输入密码" 
						v-model="rulesForm.password" 
						show-password
						clearable
						class="input-with-spacing">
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
					<el-button type="default" class="btn-register" @click="register('waimaiyuan')">注册外卖员</el-button>
				</div>
			</el-form>
		</div>
	</div>
</template>

<script>
	import 'animate.css'
	import menu from "@/utils/menu";
	// 引入粒子效果库
	import particlesJS from 'particles.js';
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
			
			// 初始化粒子效果
			this.initParticles();
		},
		created() {

		},
		destroyed() {
		},
		components: {
		},
		methods: {
			// 初始化粒子效果
			initParticles() {
				particlesJS('particles-js', {
					particles: {
						number: {
							value: 80,
							density: {
								enable: true,
								value_area: 800
							}
						},
						color: {
							value: '#ffffff'
						},
						shape: {
							type: 'circle',
							stroke: {
								width: 0,
								color: '#000000'
							},
							polygon: {
								num_sides: 5
							}
						},
						opacity: {
							value: 0.5,
							random: false,
							anim: {
								enable: false,
								speed: 1,
								opacity_min: 0.1,
								 sync: false
							}
						},
						size: {
							value: 3,
							random: true,
							anim: {
								enable: false,
								speed: 40,
								size_min: 0.1,
								sync: false
							}
						},
						line_linked: {
							enable: true,
											distance: 150,
							color: '#ffffff',
												opacity: 0.4,
												width: 1
						},
						move: {
											enable: true,
											speed: 6,
											direction: 'none',
											random: false,
											straight: false,
											out_mode: 'out',
											repulse: {
											enable: false,
											distance: 400,
											duration: 0.4
										}
						}
					},
					interactivity: {
						enable: true,
						events: {
							onhover: {
								enable: true,
								mode: 'grab'
							},
							onclick: {
								enable: true,
								mode: 'push'
							},
							onresize: true
						},
						modes: {
												grab: {
													distance: 140,
													line_linked: {
														opacity: 1
													}
												},
												bubble: {
													distance: 400,
													size: 40,
													duration: 2,
													opacity: 8,
													speed: 3
												},
												repulse: {
													distance: 200,
													duration: 0.4
												},
												push: {
													particles_nb: 4
												},
												remove: {
													particles_nb: 2
												}
						}
					},
					retina_detect: true
				});
			},
			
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

// 粒子效果容器
#particles-js {
	position: absolute;
	top: 0;
	left: 0;
	width: 100%;
	height: 100%;
	z-index: 1;
}

.login-card {
	background: rgba(255, 255, 255, 0.95);
	width: 450px;
	padding: 50px 40px;
	border-radius: 12px;
	box-shadow: 0 20px 40px rgba(0, 0, 0, 0.1);
	text-align: center;
	position: relative;
	z-index: 2;
	// 添加边框效果
	border: 1px solid rgba(255, 255, 255, 0.2);
	// 添加背景光效
	&::before {
		content: '';
		position: absolute;
		top: -2px;
		left: -2px;
		right: -2px;
		bottom: -2px;
		background: linear-gradient(45deg, #1890ff, #36cfc9, #1890ff);
		border-radius: 12px;
		z-index: -1;
		opacity: 0.5;
		animation: glowing 2s ease-in-out infinite alternate;
	}
}

// 发光动画
@keyframes glowing {
	from {
		transform: scale(1);
		opacity: 0.5;
	}
	to {
		transform: scale(1.02);
		opacity: 0.8;
	}
}

// Logo 容器
.logo-container {
	margin-bottom: 20px;
	text-align: center;
}

.login-logo {
	width: 80px;
	height: 80px;
	border-radius: 50%;
	box-shadow: 0 4px 12px rgba(0, 0, 0, 0.1);
	transition: all 0.3s ease;
	
	&:hover {
		transform: rotate(5deg) scale(1.05);
	}
}

.title-container {
	margin-bottom: 30px;
	h3 {
		margin: 0 0 10px 0;
		color: #1890ff;
		font-size: 28px;
		font-weight: 600;
		letter-spacing: 1px;
	}
	.subtitle {
		margin: 0;
		color: #666;
		font-size: 14px;
		font-weight: 400;
	}
}

.form-item {
	margin-bottom: 25px;
	position: relative;
}

// 忘记密码链接
.forget-password {
	text-align: right;
	margin-top: 8px;
	.el-button {
		padding: 0;
		font-size: 12px;
		color: #909399;
		&:hover {
			color: #1890ff;
		}
	}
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
		background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
		border: none;
		border-radius: 25px;
		font-weight: 500;
		letter-spacing: 2px;
		transition: all 0.3s;
		box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
		
		&:hover {
			background: linear-gradient(135deg, #40a9ff 0%, #69c0ff 100%);
			transform: translateY(-2px);
			box-shadow: 0 6px 16px rgba(24, 144, 255, 0.4);
		}
		
		&:active {
			transform: translateY(0);
		}
	}

	.btn-register {
		width: 80%;
		padding: 10px 0;
		margin-top: 15px;
		font-size: 14px;
		color: #1890ff;
		border: 1px solid #1890ff;
		border-radius: 20px;
		font-weight: 400;
		letter-spacing: 0.5px;
		transition: all 0.3s ease;
		background: transparent;
		&:hover {
			color: #fff;
			background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
			border-color: transparent;
			transform: translateY(-1px);
			box-shadow: 0 4px 12px rgba(24, 144, 255, 0.3);
		}
		&:active {
			transform: translateY(0);
		}
	}
}

// 输入框样式优化
.input-with-spacing {
	::v-deep .el-input__inner {
		padding-left: 45px !important; /* 增加左侧内边距，为图标和文字之间提供足够空间 */
		padding-right: 40px !important; /* 增加右侧内边距 */
		font-size: 16px; /* 调整字体大小 */
		letter-spacing: 1px; /* 增加文字间距 */
		height: 50px !important; /* 增加输入框高度 */
		line-height: 50px !important; /* 调整行高 */
	}
	
	::v-deep .el-input__prefix {
		left: 15px !important; /* 调整图标位置 */
	}
	
	::v-deep .el-input__suffix {
		right: 15px !important; /* 调整清除按钮位置 */
	}
	
	::v-deep .el-input__icon {
		font-size: 18px !important; /* 调整图标大小 */
	}
}

// 表单项目间距优化
.form-item {
	margin-bottom: 30px !important; /* 增加表单项目之间的间距 */
}

::v-deep  .el-input__inner {
	height: 45px;
	line-height: 45px;
	border-radius: 22px;
	border: 1px solid #dcdfe6;
	padding: 0 20px;
	transition: all 0.3s ease;
	&:focus {
		border-color: #1890ff;
		box-shadow: 0 0 0 2px rgba(24, 144, 255, 0.2);
		transform: translateY(-1px);
	}
}

::v-deep  .el-input__icon {
	line-height: 45px;
	font-size: 16px;
	color: #909399;
}

// 响应式设计
@media (max-width: 576px) {
	.login-card {
		width: 90%;
		padding: 40px 30px;
	}
	.login-logo {
		width: 60px;
		height: 60px;
	}
	h3 {
		font-size: 24px !important;
	}
}
</style>
