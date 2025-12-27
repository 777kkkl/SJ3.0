<template>
	<div class="navbar">
		<div class="header-left">
            <!-- Left side content if needed (e.g. collapse trigger) -->
		</div>

		<div class="header-right">
            <el-dropdown class="avatar-container" @command="handleCommand" trigger="click">
                <div class="avatar-wrapper">
                    <el-image v-if="user" :src="avatar?this.$base.url + avatar : require('@/assets/img/avator.png')" fit="cover" class="user-avatar"></el-image>
                    <div class="user-info">
                        <span class="welcome">欢迎您，</span>
                        <span class="username">{{this.$storage.get('adminName')}}</span>
                        <i class="el-icon-caret-bottom"></i>
                    </div>
                </div>
                <el-dropdown-menu slot="dropdown" class="user-dropdown">
                    <el-dropdown-item command="">
                        <i class="el-icon-s-home"></i> 首页
                    </el-dropdown-item>
                    <el-dropdown-item command="center">
                        <i class="el-icon-user"></i> 个人中心
                    </el-dropdown-item>
                    <el-dropdown-item divided command="logout">
                        <i class="el-icon-switch-button"></i> 退出登录
                    </el-dropdown-item>
                </el-dropdown-menu>
            </el-dropdown>
		</div>
	</div>
</template>

<script>
	import {
		Loading
	} from 'element-ui';
	import axios from 'axios';
	export default {
		data() {
			return {
				dialogVisible: false,
				ruleForm: {},
				user: null,
			};
		},
		created() {
		},
		computed: {
			avatar(){
				return this.$storage.get('headportrait')?this.$storage.get('headportrait'):''
			},
		},
		mounted() {
			let sessionTable = this.$storage.get("sessionTable")
			this.$http({
				url: sessionTable + '/session',
				method: "get"
			}).then(({
				data
			}) => {
				if (data && data.code === 0) {
					if(sessionTable == 'waimaiyuan') {
						this.$storage.set('headportrait',data.data.touxiang)
					}
					if(sessionTable == 'xiaoquguanliyuan') {
						this.$storage.set('headportrait',data.data.touxiang)
					}
					if(sessionTable == 'users') {
						this.$storage.set('headportrait',data.data.image)
					}
					this.$storage.set('userForm',JSON.stringify(data.data))
					this.user = data.data;
					this.$storage.set('userid',data.data.id);
				} else {
					let message = this.$message
					message.error(data.msg);
				}
			});
		},
		methods: {
			handleCommand(name) {
				if (name == 'logout') {
					this.onLogout()
				} 
				else {
					let router = this.$router
					name = '/'+name
					router.push(name)
				}
			},
			onLogout() {
				let storage = this.$storage
				let router = this.$router
				storage.clear()
				this.$store.dispatch('tagsView/delAllViews')
				router.replace({
					name: "login"
				});
			},
			onIndexTap(){
				window.location.href = `${this.$base.indexUrl}`
			},
		}
	};
</script>


<style lang="scss" scoped>
	.navbar {
        height: 100%;
        overflow: hidden;
        position: relative;
        background: #fff;
        display: flex;
        align-items: center;
        justify-content: space-between;
        padding: 0; 
	}
    
    .header-right {
        height: 100%;
        display: flex;
        align-items: center;
        margin-right: 0; 
    }

	.avatar-container {
        cursor: pointer;
        margin-right: 10px;
        
		.avatar-wrapper {
			display: flex;
			align-items: center;
            
			.user-avatar {
                width: 40px;
                height: 40px;
				border-radius: 50%;
                margin-right: 10px;
                border: 1px solid #f0f0f0;
			}
            
			.user-info {
                display: flex;
                align-items: center;
                font-size: 14px;
                color: #333;
                
                .welcome {
                    color: #97a8be;
                    margin-right: 5px;
                }
                
                .username {
                    font-weight: 600;
                }
                
                .el-icon-caret-bottom {
                    margin-left: 5px;
                    font-size: 12px;
                    color: #999;
                }
			}
		}
	}
    
    .user-dropdown {
        top: 50px !important;
    }
</style>