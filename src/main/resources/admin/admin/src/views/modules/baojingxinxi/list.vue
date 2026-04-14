<template>
	<div class="main-content" :style='{"padding":"20px 30px","fontSize":"15px"}'>
		<!-- 列表页 -->
		<template v-if="showFlag">
			<el-form class="center-form-pv" :style='{"margin":"0 10px 20px"}' :inline="true" :model="searchForm">
				<el-row :style='{"padding":"10px","alignItems":"center","flexWrap":"wrap","background":"#fff","display":"flex"}' >
					<div :style='{"margin":"0 10px 0 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","color":"#999","display":"inline-block","width":"90px","lineHeight":"40px","fontSize":"15px","fontWeight":"500","height":"40px"}' class="item-label">报警编号</label>
						<el-input v-model="searchForm.baojingbianhao" placeholder="报警编号" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","color":"#999","display":"inline-block","width":"90px","lineHeight":"40px","fontSize":"15px","fontWeight":"500","height":"40px"}' class="item-label">报警内容</label>
						<el-input v-model="searchForm.baojingneirong" placeholder="报警内容" @keydown.enter.native="search()" clearable></el-input>
					</div>
					<div :style='{"margin":"0 10px 0 0","display":"flex"}'>
						<label :style='{"margin":"0 10px 0 0","color":"#999","display":"inline-block","width":"90px","lineHeight":"40px","fontSize":"15px","fontWeight":"500","height":"40px"}' class="item-label">报警时间</label>
						<el-date-picker v-model="searchForm.baojingshijianstart" type="datetime" value-format="yyyy-MM-dd HH:mm:ss" format="yyyy-MM-dd HH:mm:ss" placeholder="报警时间起始"></el-date-picker>
						至
						<el-date-picker v-model="searchForm.baojingshijianend" type="datetime" value-format="yyyy-MM-dd HH:mm:ss" format="yyyy-MM-dd HH:mm:ss" placeholder="报警时间结束"></el-date-picker>
					</div>
					<el-button class="search" type="primary" @click="search()">
						<span class="icon iconfont icon-fangdajing07" :style='{"margin":"0 2px","fontSize":"16px","color":"#fff","height":"40px"}'></span>
						查询
					</el-button>
				</el-row>

				<el-row class="actions" :style='{"padding":"0","margin":"10px 0","flexWrap":"wrap","background":"none","display":"flex"}'>
					<el-button class="add" v-if="isAuth('baojingxinxi','新增')" type="primary" @click="addOrUpdateHandler()">
						<span class="icon iconfont icon-tianjia19" :style='{"margin":"0 2px","fontSize":"16px","color":"#fff","height":"34px"}'></span>
						新增
					</el-button>
					<el-button class="del" v-if="isAuth('baojingxinxi','删除')" :disabled="dataListSelections.length?false:true" type="danger" @click="deleteHandler()">
						<span class="icon iconfont icon-shanchu12" :style='{"margin":"0 2px","fontSize":"16px","color":"#1890ff","height":"34px"}'></span>
						删除
					</el-button>


				</el-row>
			</el-form>
			<div :style='{"width":"100%","padding":"0 10px","fontSize":"14px","color":"#000"}'>
				<el-table class="tables"
					:stripe='false'
					:style='{"padding":"0","borderColor":"#9E9E9E","borderRadius":"30px 30px 0 0","borderWidth":"1px 0 0 1px","background":"none","width":"100%","fontSize":"inherit","borderStyle":"solid"}' 
					:border='true'
					v-if="isAuth('baojingxinxi','查看')"
					:data="dataList"
					v-loading="dataListLoading"
				@selection-change="selectionChangeHandler">
					<el-table-column :resizable='true' type="selection" align="center" width="50"></el-table-column>
					<el-table-column :resizable='true' :sortable='true' label="序号" type="index" width="50" />
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingbianhao"
						label="报警编号">
						<template slot-scope="scope">
							{{scope.row.baojingbianhao}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingneirong"
						label="报警内容">
						<template slot-scope="scope">
							{{scope.row.baojingneirong}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingleibie"
						label="报警类型">
						<template slot-scope="scope">
							<el-tag :type="getBaojingTypeTag(scope.row.baojingleibie)">{{scope.row.baojingleibie}}</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingjibie"
						label="报警级别">
						<template slot-scope="scope">
							<el-tag :type="getBaojingLevelTag(scope.row.baojingjibie)" effect="dark">{{scope.row.baojingjibie}}</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingzhuangtai"
						label="报警状态">
						<template slot-scope="scope">
							<el-tag :type="getBaojingStatusTag(scope.row.baojingzhuangtai)" effect="dark">{{scope.row.baojingzhuangtai}}</el-tag>
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="chuliren"
						label="处理人">
						<template slot-scope="scope">
							{{scope.row.chuliren}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="chulijieguo"
						label="处理结果">
						<template slot-scope="scope">
							{{scope.row.chulijieguo}}
						</template>
					</el-table-column>
					<el-table-column :resizable='true' :sortable='true'  
						prop="baojingshijian"
						label="报警时间">
						<template slot-scope="scope">
							{{scope.row.baojingshijian}}
						</template>
					</el-table-column>
					<el-table-column width="300" label="操作">
						<template slot-scope="scope">
							<el-button class="view" v-if=" isAuth('baojingxinxi','查看')" type="primary" @click="addOrUpdateHandler(scope.row.id,'info')">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								查看
							</el-button>
							<el-button class="edit" v-if=" isAuth('baojingxinxi','修改') " type="primary" @click="addOrUpdateHandler(scope.row.id)">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								修改
							</el-button>




							<el-button class="del" v-if="isAuth('baojingxinxi','删除') " type="primary" @click="deleteHandler(scope.row.id )">
								<span class="icon iconfont icon-xihuan" :style='{"margin":"0 2px","fontSize":"14px","color":"#fff","display":"none","height":"40px"}'></span>
								删除
							</el-button>
						</template>
					</el-table-column>
				</el-table>
			</div>
			<el-pagination
				@size-change="sizeChangeHandle"
				@current-change="currentChangeHandle"
				:current-page="pageIndex"
				background
				:page-sizes="[10, 50, 100, 200]"
				:page-size="pageSize"
				:layout="layouts.join()"
				:total="totalPage"
				prev-text="上一页 "
				next-text="下一页 "
				:hide-on-single-page="false"
				:style='{"padding":"0","boxShadow":"inset 0px 3px 6px 0px #ccc","margin":"20px auto 0","whiteSpace":"nowrap","color":"#333","textAlign":"center","background":"#fff","width":"60%","fontSize":"inherit","fontWeight":"500"}'
			></el-pagination>
		</template>
		
		<!-- 添加/修改页面  将父组件的search方法传递给子组件-->
		<add-or-update v-if="addOrUpdateFlag" :parent="this" ref="addOrUpdate"></add-or-update>





	</div>
</template>

<script>
	import axios from 'axios';
	import AddOrUpdate from "./add-or-update";
	import {
		Loading
	} from 'element-ui';
	export default {
		data() {
			return {
				indexQueryCondition: '',
				searchForm: {
					key: ""
				},
				form:{},
				dataList: [],
				pageIndex: 1,
				pageSize: 10,
				totalPage: 0,
				dataListLoading: false,
				dataListSelections: [],
				showFlag: true,
				addOrUpdateFlag:false,
				layouts: ["total","prev","pager","next","sizes","jumper"],
			};
		},
		created() {
			this.init();
			this.getDataList();
			this.contentStyleChange();
		},
		mounted() {
		},
		filters: {
			htmlfilter: function (val) {
				return val.replace(/<[^>]*>/g).replace(/undefined/g,'');
			}
		},
		computed: {
			tablename(){
				return this.$storage.get('sessionTable')
			},
		},
		components: {
			AddOrUpdate,
		},
		methods: {
			// 获取报警类型标签颜色
			getBaojingTypeTag(type) {
				if (type === '违规行为') return 'warning';
				if (type === '配送问题') return 'info';
				if (type === '卫生问题') return 'success';
				if (type === '安全隐患') return 'danger';
				if (type === '设备故障') return 'warning';
				return '';
			},
			// 获取报警级别标签颜色
			getBaojingLevelTag(level) {
				if (level === '一般') return 'success';
				if (level === '紧急') return 'warning';
				if (level === '严重') return 'danger';
				return '';
			},
			// 获取报警状态标签颜色
			getBaojingStatusTag(status) {
				if (status === '待处理') return 'warning';
				if (status === '处理中') return 'primary';
				if (status === '已处理') return 'success';
				return '';
			},
			contentStyleChange() {
				this.contentPageStyleChange()
			},
			// 分页
			contentPageStyleChange(){
				let arr = []

				// if(this.contents.pageTotal) arr.push('total')
				// if(this.contents.pageSizes) arr.push('sizes')
				// if(this.contents.pagePrevNext){
				//   arr.push('prev')
				//   if(this.contents.pagePager) arr.push('pager')
				//   arr.push('next')
				// }
				// if(this.contents.pageJumper) arr.push('jumper')
				// this.layouts = arr.join()
				// this.contents.pageEachNum = 10
			},





			init () {
			},
			search() {
				this.pageIndex = 1;
				this.getDataList();
			},

			// 获取数据列表
			getDataList() {
				this.dataListLoading = true;
				let params = {
					page: this.pageIndex,
					limit: this.pageSize,
					sort: 'id',
					order: 'desc',
				}
 				if(this.searchForm.baojingbianhao!='' && this.searchForm.baojingbianhao!=undefined){
					params['baojingbianhao'] = '%' + this.searchForm.baojingbianhao + '%'
				}
				if(this.searchForm.guanlizhanghao!='' && this.searchForm.guanlizhanghao!=undefined){
					params['guanlizhanghao'] = this.searchForm.guanlizhanghao
				}
 				if(this.searchForm.baojingneirong!='' && this.searchForm.baojingneirong!=undefined){
					params['baojingneirong'] = '%' + this.searchForm.baojingneirong + '%'
				}
				params['sort'] = 'baojingshijian';
				params['order'] = 'desc';
 				if(this.searchForm.baojingshijianstart!='' && this.searchForm.baojingshijianstart!=undefined ){
					params['baojingshijianstart'] = this.searchForm.baojingshijianstart
				}
				if(this.searchForm.baojingshijianend!='' && this.searchForm.baojingshijianend!=undefined){
					params['baojingshijianend'] = this.searchForm.baojingshijianend
				}
				let user = JSON.parse(this.$storage.getObj('userForm'))
				this.$http({
					url: "baojingxinxi/page",
					method: "get",
					params: params
				}).then(({ data }) => {
					if (data && data.code === 0) {
						this.dataList = data.data.list;
						this.totalPage = data.data.total;
					} else {
						this.dataList = [];
						this.totalPage = 0;
					}
					this.dataListLoading = false;
				});
			},
			// 每页数
			sizeChangeHandle(val) {
				this.pageSize = val;
				this.pageIndex = 1;
				this.getDataList();
			},
			// 当前页
			currentChangeHandle(val) {
				this.pageIndex = val;
				this.getDataList();
			},
			// 多选
			selectionChangeHandler(val) {
				this.dataListSelections = val;
			},
			// 添加/修改
			addOrUpdateHandler(id,type) {
				this.showFlag = false;
				this.addOrUpdateFlag = true;
				this.crossAddOrUpdateFlag = false;
				if(type!='info'){
					type = 'else';
				}
				this.$nextTick(() => {
					this.$refs.addOrUpdate.init(id,type);
				});
			},
			// 删除
			async deleteHandler(id ) {
				var ids = id? [Number(id)]: this.dataListSelections.map(item => {
					return Number(item.id);
				});
				await this.$confirm(`确定进行[${id ? "删除" : "批量删除"}]操作?`, "提示", {
					confirmButtonText: "确定",
					cancelButtonText: "取消",
					type: "warning"
				}).then(async () => {
					await this.$http({
						url: "baojingxinxi/delete",
						method: "post",
						data: ids
					}).then(async ({ data }) => {
						if (data && data.code === 0) {
							this.$message({
								message: "操作成功",
								type: "success",
								duration: 1500,
								onClose: () => {
									this.search();
								}
							});
			
						} else {
							this.$message.error(data.msg);
						}
					});
				});
			},


		}

	};
</script>
<style lang="scss" scoped>
	
	.center-form-pv {
		.el-date-editor.el-input {
			width: auto;
		}
	}
	
	.el-input {
		width: auto;
	}
	
	// form
	.center-form-pv .el-input {
		width: 100%;
	}
	.center-form-pv .el-input ::v-deep  .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 5px;
		padding: 0 12px;
		color: #000;
		width: 100%;
		font-size: 16px;
		height: 44px;
	}
	.center-form-pv .el-select {
		width: 100%;
	}
	.center-form-pv .el-select ::v-deep  .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 5px;
		padding: 0 12px;
		color: #000;
		width: 100%;
		font-size: 16px;
		height: 44px;
	}
	.center-form-pv .el-date-editor {
		width: 100%;
	}
	
	.center-form-pv .el-date-editor ::v-deep  .el-input__inner {
		border: 1px solid #ccc;
		border-radius: 5px;
		padding: 0 10px 0 30px;
		color: #000;
		width: 100%;
		font-size: 16px;
		height: 44px;
	}
	
	.center-form-pv .search {
		border: 0;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 10px;
		color: #fff;
		background: #1890ff;
		width: auto;
		font-size: 16px;
		height: 34px;
	}
	
	.center-form-pv .search:hover {
		opacity: 0.8;
	}
	
	.center-form-pv .actions .add {
		border: 0px solid #ddd;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 15px;
		margin: 5px;
		color: #fff;
		background: #1890ff;
		width: auto;
		font-size: 16px;
		height: 38px;
	}
	
	.center-form-pv .actions .add:hover {
		opacity: 0.4;
	}
	
	.center-form-pv .actions .del {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 15px;
		margin: 5px;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 16px;
		height: 38px;
	}
	
	.center-form-pv .actions .del:hover {
		opacity: 0.4;
	}
	
	.center-form-pv .actions .statis {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 15px;
		margin: 5px;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 16px;
		height: 38px;
	}
	
	.center-form-pv .actions .statis:hover {
		opacity: 0.4;
	}
	
	.center-form-pv .actions .btn18 {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 15px;
		margin: 5px;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 16px;
		height: 38px;
	}
	
	.center-form-pv .actions .btn18:hover {
		opacity: 0.8;
	}
	
	// table
	.el-table ::v-deep  .el-table__header-wrapper thead {
		border-radius: 30px;
		color: #fff;
		font-weight: 500;
		width: 100%;
	}
	
	.el-table ::v-deep  .el-table__header-wrapper thead tr {
		border-radius: 30px;
		padding: 0 10px;
		overflow: hidden;
		background: #fff;
	}
	
	.el-table ::v-deep  .el-table__header-wrapper thead tr th {
		padding: 15px 0;
		background: #1890ff;
		border-color: #eee;
		border-width: 0 0px 1px 0;
		border-style: solid;
		text-align: left;
	}

	.el-table ::v-deep  .el-table__header-wrapper thead tr th .cell {
		padding: 0 0 0 5px;
		word-wrap: normal;
		color: #fff;
		white-space: normal;
		font-weight: bold;
		display: flex;
		vertical-align: middle;
		font-size: 16px;
		line-height: 24px;
		text-overflow: ellipsis;
		word-break: break-all;
		width: 100%;
		align-items: center;
		position: relative;
		min-width: 110px;
	}

	
	.el-table ::v-deep  .el-table__body-wrapper tbody {
		width: 100%;
	}

	.el-table ::v-deep  .el-table__body-wrapper tbody tr {
		background: #fff;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td {
		padding: 4px 0;
		color: #333;
		background: #fff;
		font-size: inherit;
		border-color: #9E9E9E;
		border-width: 0 0px 1px 0;
		border-style: solid;
		text-align: left;
	}
	
		
	.el-table ::v-deep  .el-table__body-wrapper tbody tr:hover td {
		padding: 4px 0;
		color: #333;
		background: #1890ff30;
		border-color: #9E9E9E;
		border-width: 0 0px 1px 0;
		border-style: solid;
		text-align: left;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td {
		padding: 4px 0;
		color: #333;
		background: #fff;
		font-size: inherit;
		border-color: #9E9E9E;
		border-width: 0 0px 1px 0;
		border-style: solid;
		text-align: left;
	}

	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .cell {
		padding: 0 0 0 5px;
		overflow: hidden;
		word-break: break-all;
		white-space: normal;
		font-size: inherit;
		line-height: 24px;
		text-overflow: ellipsis;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .view {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .view:hover {
		opacity: 0.8;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .add {
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .add:hover {
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .edit {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .edit:hover {
		opacity: 0.8;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .del {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .del:hover {
		opacity: 0.8;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .btn8 {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.el-table ::v-deep  .el-table__body-wrapper tbody tr td .btn8:hover {
		opacity: 0.8;
	}
	
	// pagination
	.main-content .el-pagination ::v-deep  .el-pagination__total {
		margin: 0 10px 0 0;
		color: #666;
		font-weight: 400;
		display: inline-block;
		vertical-align: top;
		font-size: inherit;
		line-height: 48px;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .btn-prev {
		border: none;
		border-radius: 2px;
		padding: 0;
		margin: 0 5px;
		color: #666;
		background: none;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: auto;
		min-width: 35px;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .btn-next {
		border: none;
		border-radius: 2px;
		padding: 0;
		margin: 0 5px;
		color: #666;
		background: none;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: auto;
		min-width: 35px;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .btn-prev:disabled {
		border: none;
		cursor: not-allowed;
		border-radius: 2px;
		padding: 0;
		margin: 0 5px;
		color: #C0C4CC;
		background: none;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: auto;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .btn-next:disabled {
		border: none;
		cursor: not-allowed;
		border-radius: 2px;
		padding: 0;
		margin: 0 5px;
		color: #C0C4CC;
		background: none;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: auto;
		height: 48px;
	}

	.main-content .el-pagination ::v-deep  .el-pager {
		padding: 0;
		margin: 0;
		display: inline-block;
		vertical-align: top;
	}

	.main-content .el-pagination ::v-deep  .el-pager .number {
		cursor: pointer;
		border-radius: 2px;
		padding: 0 20px;
		margin: -6px -5px 0;
		color: #666;
		background: none;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: 62px;
		text-align: center;
		height: 56px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pager .number:hover {
		cursor: pointer;
		border-radius: 2px;
		padding: 0 20px;
		margin: -6px -5px 0;
		color: #fff;
		background: url(http://codegen.caihongy.cn/20241007/af088f3419534033b98d96224da973d8.png) no-repeat center top / 100% 100%;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: 62px;
		text-align: center;
		height: 56px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pager .number.active {
		cursor: default;
		border-radius: 2px;
		padding: 0 20px;
		margin: -6px -5px 0;
		color: #fff;
		background: url(http://codegen.caihongy.cn/20241007/af088f3419534033b98d96224da973d8.png) no-repeat center top / 100% 100%;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: 62px;
		text-align: center;
		height: 56px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__sizes {
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: 48px;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__sizes .el-input {
		margin: 0 5px;
		width: 100px;
		position: relative;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__sizes .el-input .el-input__inner {
		border: 1px solid #DCDFE6;
		cursor: pointer;
		padding: 0 25px 0 8px;
		color: #606266;
		display: inline-block;
		font-size: 16px;
		line-height: 28px;
		border-radius: 3px;
		outline: 0;
		background: #FFF;
		width: 100%;
		text-align: center;
		height: 28px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__sizes .el-input span.el-input__suffix {
		top: 0;
		position: absolute;
		right: 0;
		height: 100%;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__sizes .el-input .el-input__suffix .el-select__caret {
		cursor: pointer;
		color: #C0C4CC;
		width: 25px;
		font-size: 14px;
		line-height: 48px;
		text-align: center;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__jump {
		margin: 0 0 0 24px;
		color: #606266;
		display: inline-block;
		vertical-align: top;
		font-size: 16px;
		line-height: 48px;
		height: 48px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__jump .el-input {
		border-radius: 3px;
		padding: 0 2px;
		margin: 0 2px;
		display: inline-block;
		width: 50px;
		font-size: 14px;
		line-height: 18px;
		position: relative;
		text-align: center;
		height: 28px;
	}
	
	.main-content .el-pagination ::v-deep  .el-pagination__jump .el-input .el-input__inner {
		border: 1px solid #DCDFE6;
		cursor: pointer;
		padding: 0 3px;
		color: #606266;
		display: inline-block;
		font-size: 16px;
		line-height: 28px;
		border-radius: 3px;
		outline: 0;
		background: #FFF;
		width: 100%;
		text-align: center;
		height: 28px;
	}
	
	// list one
	.one .list1-view {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.one .list1-view:hover {
		opacity: 0.8;
	}
	
	.one .list1-edit {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.one .list1-edit:hover {
		opacity: 0.8;
	}
	
	.one .list1-del {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.one .list1-del:hover {
		opacity: 0.8;
	}
	
	.one .list1-btn8 {
		border: 1px solid #1890ff;
		cursor: pointer;
		border-radius: 5px;
		padding: 0 20px;
		margin: 0 5px 5px 0;
		color: #1890ff;
		background: #fff;
		width: auto;
		font-size: 14px;
		height: 34px;
	}
	
	.one .list1-btn8:hover {
		opacity: 0.8;
	}
	
	.main-content .el-table .el-switch {
		display: inline-flex;
		vertical-align: middle;
		line-height: 30px;
		position: relative;
		align-items: center;
		height: 30px;
	}
	.main-content .el-table .el-switch ::v-deep  .el-switch__label--left {
		cursor: pointer;
		margin: 0 10px 0 0;
		color: #333;
		font-weight: 500;
		display: inline-block;
		vertical-align: middle;
		font-size: 16px;
		transition: .2s;
		height: 30px;
	}
	.main-content .el-table .el-switch ::v-deep  .el-switch__label--right {
		cursor: pointer;
		margin: 0 0 0 10px;
		color: #333;
		font-weight: 500;
		display: inline-block;
		vertical-align: middle;
		font-size: 16px;
		transition: .2s;
		height: 30px;
	}
	.main-content .el-table .el-switch ::v-deep  .el-switch__core {
		border: 1px solid #75c0d6;
		cursor: pointer;
		border-radius: 15px;
		margin: 0;
		background: #75c0d6;
		display: inline-block;
		width: 42px;
		box-sizing: border-box;
		transition: border-color .3s,background-color .3s;
		height: 20px;
	}
	.main-content .el-table .el-switch ::v-deep  .el-switch__core::after {
		border-radius: 100%;
		top: 1px;
		left: 1px;
		background: #fff;
		width: 16px;
		position: absolute;
		transition: all .3s;
		height: 16px;
	}
	.main-content .el-table .el-switch.is-checked ::v-deep  .el-switch__core::after {
		margin: 0 0 0 -18px;
		left: 100%;
	}
	
	.main-content .el-table .el-rate ::v-deep  .el-rate__item {
		cursor: pointer;
		display: inline-block;
		vertical-align: middle;
		font-size: 0;
		position: relative;
	}
	.main-content .el-table .el-rate ::v-deep  .el-rate__item .el-rate__icon {
		margin: 0 3px;
		display: inline-block;
		font-size: 18px;
		position: relative;
		transition: .3s;
	}

</style>
