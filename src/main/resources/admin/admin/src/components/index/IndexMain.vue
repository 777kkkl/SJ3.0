<template>
	<div class="app-wrapper">
		<!-- Sidebar -->
		<index-aside 
			class="sidebar-container" 
			:class="{'is-collapse': isCollapse}"
			:is-collapse="isCollapse" 
			@oncollapsechange="collapseChange">
		</index-aside>

		<!-- Main Container -->
		<div class="main-container" :class="{'is-collapse': isCollapse}">
			<!-- Header -->
			<index-header class="header-container"></index-header>

			<!-- Breadcrumbs -->
			<bread-crumbs :title="title" class="bread-crumbs-container"></bread-crumbs>

			<!-- Tags View -->
			<tags-view />

			<!-- App Main -->
			<div class="app-main">
				<router-view class="router-view"></router-view>
			</div>
		</div>
	</div>
</template>

<script>
	import IndexAside from '@/components/index/IndexAsideStatic'
	import IndexHeader from '@/components/index/IndexHeader'
	import TagsView from '@/components/index/TagsView'
	import menu from "@/utils/menu";
	export default {
		components: {
			IndexAside,
			IndexHeader,
			TagsView
		},
		data() {
			return {
				menuList: [],
				role: "",
				currentIndex: -2,
				itemMenu: [],
				title: '',
				isCollapse: false,
			};
		},
		mounted() {
			let menus = menu.list();
			this.menuList = menus;
			this.role = this.$storage.get("role");
		},
		created() {
			this.init();
		},
		methods: {
			init(){
				this.$nextTick(()=>{
					
				})
			},
			collapseChange(collapse) {
				this.isCollapse = collapse
			},
			menuHandler(menu) {
				this.$router.push({
					name: menu.tableName
				});
				this.title = menu.menu;
			},
			titleChange(index, menus) {
				this.currentIndex = index
				this.itemMenu = menus;
			},
			homeChange(index) {
				this.itemMenu = [];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
			},
			centerChange(index) {
				this.itemMenu = [{
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "修改密码",
					"tableName": "updatePassword"
				}, {
					"buttons": ["新增", "查看", "修改", "删除"],
					"menu": "个人信息",
					"tableName": "center"
				}];
				this.title = ""
				this.currentIndex = index
				this.$router.push({
					name: 'home'
				});
				
			}
		}
	};
</script>

<style lang="scss" scoped>
	.app-wrapper {
		position: relative;
		height: 100%;
		width: 100%;
		display: flex;
	}

	.sidebar-container {
		transition: width 0.28s;
		width: 210px !important;
		// 将背景色改为明亮的蓝色
		background-color: #409EFF;
		height: 100%;
		position: fixed;
		font-size: 0px;
		top: 0;
		bottom: 0;
		left: 0;
		z-index: 1001;
		overflow: hidden;
		box-shadow: 2px 0 6px rgba(0,21,41,.35);

		&.is-collapse {
			width: 64px !important;
		}
	}

	.main-container {
		min-height: 100%;
		transition: margin-left .28s;
		margin-left: 210px;
		position: relative;
		background: #f0f2f5;
		width: 100%;

		&.is-collapse {
			margin-left: 64px;
		}
	}

	.header-container {
		position: sticky;
		top: 0;
		z-index: 999;
		background: #fff;
		box-shadow: 0 1px 4px rgba(0,21,41,.08);
		height: 60px;
		padding: 0 20px;
		display: flex;
		align-items: center;
		justify-content: flex-end;
	}

	.bread-crumbs-container {
		padding: 15px 20px;
		background: #fff;
		margin-bottom: 10px;
		border-bottom: 1px solid #e6e6e6;
	}

	.app-main {
		padding: 20px;
		width: 100%;
		position: relative;
		overflow: hidden;
		box-sizing: border-box;
	}

	.router-view {
		width: 100%;
	}
</style>