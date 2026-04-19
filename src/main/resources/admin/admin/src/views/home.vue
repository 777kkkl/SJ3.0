<template>
  <div class="home-container">
    <!-- Title -->
    <div class="home-title animate__animated animate__fadeInDown">
      <h2>{{ this.$project.projectName }}</h2>
    </div>

    <!-- Statistics Cards -->
    <el-row :gutter="20" class="statis-row">
      <!-- 管理员：显示所有统计卡片 -->
      <template v-if="currentRole === '管理员'">
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-blue animate__animated animate__fadeInUp">
            <div class="card-icon">
              <span class="icon iconfont icon-zhangjie8"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ shenqingjiluCount }}</div>
              <div class="name">申请记录</div>
            </div>
          </div>
        </el-col>
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-orange animate__animated animate__fadeInUp" style="animation-delay: 0.1s">
            <div class="card-icon">
              <span class="icon iconfont icon-chujia3"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ churujiluCount }}</div>
              <div class="name">出入记录</div>
            </div>
          </div>
        </el-col>
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-cyan animate__animated animate__fadeInUp" style="animation-delay: 0.2s">
            <div class="card-icon">
              <span class="icon iconfont icon-qita3"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ shipinjiankongCount }}</div>
              <div class="name">视频监控</div>
            </div>
          </div>
        </el-col>
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-green animate__animated animate__fadeInUp" style="animation-delay: 0.3s">
            <div class="card-icon">
              <span class="icon iconfont icon-liulan12"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ baojingxinxiCount }}</div>
              <div class="name">报警信息</div>
            </div>
          </div>
        </el-col>
      </template>

      <!-- 外卖员：只显示与自己相关的出入记录 -->
      <template v-else-if="currentRole === '外卖员'">
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-orange animate__animated animate__fadeInUp">
            <div class="card-icon">
              <span class="icon iconfont icon-chujia3"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ churujiluCount }}</div>
              <div class="name">我的出入记录</div>
            </div>
          </div>
        </el-col>
      </template>

      <!-- 小区管理员：显示出入记录和报警信息 -->
      <template v-else-if="currentRole === '小区管理员'">
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-orange animate__animated animate__fadeInUp">
            <div class="card-icon">
              <span class="icon iconfont icon-chujia3"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ churujiluCount }}</div>
              <div class="name">出入记录</div>
            </div>
          </div>
        </el-col>
        <el-col :xs="24" :sm="12" :md="6">
          <div class="statis-card card-green animate__animated animate__fadeInUp" style="animation-delay: 0.1s">
            <div class="card-icon">
              <span class="icon iconfont icon-liulan12"></span>
            </div>
            <div class="card-info">
              <div class="num">{{ baojingxinxiCount }}</div>
              <div class="name">报警信息</div>
            </div>
          </div>
        </el-col>
      </template>
    </el-row>

    <!-- ECharts -->
    <el-row :gutter="20" class="charts-row">
      <!-- 管理员/小区管理员：显示配送平台分布饼图 -->
      <el-col :span="12" v-if="currentRole !== '外卖员'">
        <div id="churujiluChart1" class="chart-box animate__animated animate__fadeInUp" style="animation-delay: 0.4s"></div>
      </el-col>
      
      <!-- 外卖员：显示个人信息卡片（占据左侧或全宽，取决于你的布局偏好，这里先改为占据一半并居中显示） -->
      <el-col :span="currentRole === '外卖员' ? 24 : 12">
        <div v-if="currentRole === '外卖员'" class="profile-card animate__animated animate__fadeInUp" style="animation-delay: 0.4s">
          <div class="profile-header">
            <h3>我的工作名片</h3>
          </div>
          <div class="profile-body">
            <el-row :gutter="40">
              <el-col :span="12">
                <div class="profile-item">
                  <div class="item-label">外卖员姓名</div>
                  <div class="item-value">{{ waimaiInfo.waimaixingming || '-' }}</div>
                </div>
                <div class="profile-item">
                  <div class="item-label">所属平台</div>
                  <div class="item-value">{{ waimaiInfo.peisongpingtai || '-' }}</div>
                </div>
                <div class="profile-item">
                  <div class="item-label">联系电话</div>
                  <div class="item-value">{{ waimaiInfo.lianxidianhua || '-' }}</div>
                </div>
              </el-col>
              <el-col :span="12">
                <div class="profile-item">
                  <div class="item-label">信誉星级</div>
                  <div class="item-value">
                    <div class="star-rating">
                      <span v-for="n in 5" :key="n" class="star" :class="{ active: n <= waimaiInfo.xinyuqingkuang }">★</span>
                    </div>
                  </div>
                </div>
                <div class="profile-item">
                  <div class="item-label">本月通行频次</div>
                  <div class="item-value">{{ this.churujiluCount }} 次</div>
                </div>
                <div class="profile-item notice-item">
                  <div class="item-label">温馨提示</div>
                  <div class="item-value notice-text">请在提交申请后，耐心等待管理员审核通过</div>
                </div>
              </el-col>
            </el-row>
          </div>
        </div>
        <!-- 管理员/小区管理员：右侧显示折线图 -->
        <div v-else id="churujiluChart2" class="chart-box animate__animated animate__fadeInUp" style="animation-delay: 0.5s"></div>
      </el-col>
    </el-row>
  </div>
</template>

<script>
import 'animate.css'
import router from '@/router/router-static'
import * as echarts from 'echarts'

export default {
  data() {
    return {
      shenqingjiluCount: 0,
      churujiluCount: 0,
      shipinjiankongCount: 0,
      baojingxinxiCount: 0,
      waimaiInfo: {
        waimaixingming: '',
        peisongpingtai: '',
        lianxidianhua: '',
        xinyuqingkuang: 0
      },
      // Chart configurations kept as is to maintain logic
      line: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":15,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#eee","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"grid":{"containLabel":true,"top":"15%","bottom":"5%"}},
      bar: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":12,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#eee","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"grid":{"containLabel":true,"top":"15%","bottom":"5%"}},
      boardBase: {"funnelNum":8,"lineNum":8,"gaugeNum":8,"barNum":8,"pieNum":8},
    };
  },
  computed: {
    currentRole() {
      return this.$storage.get('role') || '';
    }
  },
  mounted() {
    this.init();
    this.getshenqingjiluCount();
    this.getchurujiluCount();
    // 移除权限判断，直接初始化图表
    this.churujiluChat1();
    this.churujiluChat2();
    this.getshipinjiankongCount();
    this.getbaojingxinxiCount();
    
    // 外卖员加载个人信息
    if (this.currentRole === '外卖员') {
      this.getWaimaiInfo();
    }
  },
  methods: {
    // 渲染饼图的辅助方法
    renderPieChart(chart, title, chartData) {
      let option = {
        backgroundColor: '#fff',
        title: { text: title, left: 'center', textStyle: { fontSize: 16, fontWeight: 'bold' } },
        tooltip: { trigger: 'item', formatter: '{b}: {c}人 ({d}%)' },
        legend: { orient: 'vertical', left: 'left', top: 'middle' },
        series: [{
          type: 'pie',
          radius: '60%',
          center: ['55%', '50%'],
          data: chartData,
          itemStyle: {
            borderRadius: 8,
            borderColor: '#fff',
            borderWidth: 2
          },
          label: {
            fontSize: 14,
            fontWeight: 'bold'
          },
          emphasis: {
            itemStyle: {
              shadowBlur: 10,
              shadowOffsetX: 0,
              shadowColor: 'rgba(0, 0, 0, 0.5)'
            }
          }
        }],
        grid: { top: 40, right: 20, bottom: 40, left: 80, containLabel: true }
      };
      chart.setOption(option);
      window.addEventListener('resize', () => {
        chart.resize();
      });
    },
    init() {
      if (this.$storage.get('Token')) {
        this.$http({
          url: `${this.$storage.get('sessionTable')}/session`,
          method: "get"
        }).then(({ data }) => {
          if (data && data.code != 0) {
            router.push({ name: 'login' })
          }
        });
      } else {
        router.push({ name: 'login' })
      }
    },
    getshenqingjiluCount() {
      this.$http({
        url: `shenqingjilu/count`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code == 0) {
          this.shenqingjiluCount = data.data
        }
      })
    },
    getchurujiluCount() {
      // 外卖员只显示自己的出入记录
      if (this.currentRole === '外卖员') {
        this.$http({
          url: `churujilu/list`,
          method: "get",
          params: { page: 1, limit: 100 }
        }).then(({ data }) => {
          if (data && data.code == 0) {
            // 过滤出当前外卖员的记录
            let waimaiAccount = this.$storage.get('adminName');
            let myRecords = data.data.list.filter(item => item.waimaizhanghao === waimaiAccount);
            this.churujiluCount = myRecords.length;
          }
        });
      } else {
        // 管理员和小区管理员显示全部
        this.$http({
          url: `churujilu/count`,
          method: "get"
        }).then(({ data }) => {
          if (data && data.code == 0) {
            this.churujiluCount = data.data
          }
        })
      }
    },
    // 获取外卖员个人信息
    getWaimaiInfo() {
      this.$http({
        url: `waimaiyuan/session`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0 && data.data) {
          this.waimaiInfo = {
            waimaixingming: data.data.waimaixingming,
            peisongpingtai: data.data.peisongpingtai,
            lianxidianhua: data.data.lianxidianhua,
            xinyuqingkuang: data.data.xinyuqingkuang
          };
        }
      });
    },
    churujiluChat1() {
      this.$nextTick(() => {
        var churujiluChart1 = echarts.init(document.getElementById("churujiluChart1"), 'macarons');
        
        // 外卖员显示个人配送平台统计
        if (this.currentRole === '外卖员') {
          let title = '配送平台分布';
          let waimaiAccount = this.$storage.get('adminName');
          this.$http({
            url: `churujilu/list`,
            method: "get",
            params: { page: 1, limit: 100 }
          }).then(({ data }) => {
            if (data && data.code === 0) {
              let myRecords = data.data.list.filter(item => item.waimaizhanghao === waimaiAccount);
              let platformCount = {};
              myRecords.forEach(item => {
                if (item.peisongpingtai) {
                  platformCount[item.peisongpingtai] = (platformCount[item.peisongpingtai] || 0) + 1;
                }
              });
              
              let chartData = [];
              for (let platform in platformCount) {
                chartData.push({
                  name: platform,
                  value: platformCount[platform]
                });
              }
              
              if (chartData.length === 0) {
                chartData = [{ name: '暂无数据', value: 0 }];
              }
              
              this.renderPieChart(churujiluChart1, title, chartData);
            }
          });
        } else if (this.currentRole === '小区管理员') {
          // 小区管理员：显示所管理楼栋的申请情况
          let title = '申请审核情况统计';
          let guanliAccount = this.$storage.get('adminName');
          this.$http({
            url: `shenqingjilu/list`,
            method: "get",
            params: { page: 1, limit: 100 }
          }).then(({ data }) => {
            if (data && data.code === 0) {
              // 过滤出该管理员管理的记录
              let myRecords = data.data.list.filter(item => item.guanlizhanghao === guanliAccount);
              
              // 统计审核状态
              let statusCount = {
                '已审核': 0,
                '待审核': 0,
                '已拒绝': 0
              };
              myRecords.forEach(item => {
                if (item.sfsh === '是') {
                  statusCount['已审核']++;
                } else if (item.sfsh === '否') {
                  statusCount['待审核']++;
                } else if (item.sfsh === '拒绝') {
                  statusCount['已拒绝']++;
                }
              });
              
              let chartData = [];
              for (let status in statusCount) {
                if (statusCount[status] > 0) {
                  chartData.push({
                    name: status,
                    value: statusCount[status]
                  });
                }
              }
              
              if (chartData.length === 0) {
                chartData = [{ name: '暂无数据', value: 0 }];
              }
              
              this.renderPieChart(churujiluChart1, title, chartData);
            }
          });
        } else {
          // 管理员显示全部数据
          let title = '配送平台分布';
          let url = "churujilu/group/peisongpingtai";
          this.$http({
            url: url,
            method: "get",
          }).then(({ data }) => {
            if (data && data.code === 0) {
              let res = data.data;
              let chartData = [];
              for (let i = 0; i < res.length; i++) {
                if (this.boardBase && i == this.boardBase.pieNum) {
                  break;
                }
                chartData.push({
                  name: res[i].peisongpingtai,
                  value: parseFloat(res[i].total)
                });
              }
              this.renderPieChart(churujiluChart1, title, chartData);
            }
          });
        }
      })
    },
    churujiluChat2() {
      this.$nextTick(() => {
        var churujiluChart2 = echarts.init(document.getElementById("churujiluChart2"), 'macarons');
        let title = '每日出入人数统计';
        let waimaiAccount = this.$storage.get('adminName');
        
        this.$http({
          url: "churujilu/list",
          method: "get",
          params: { page: 1, limit: 100 }
        }).then(({ data }) => {
          if (data && data.code === 0) {
            let res = data.data.list;
            
            // 外卖员过滤出个人数据
            if (this.currentRole === '外卖员') {
              res = res.filter(item => item.waimaizhanghao === waimaiAccount);
            } else if (this.currentRole === '小区管理员') {
              // 小区管理员过滤出自己管理的楼栋数据
              let guanliAccount = this.$storage.get('adminName');
              res = res.filter(item => item.guanlizhanghao === guanliAccount);
              title = '所管理楼栋出入趋势';
            }
            
            // 前端按日期分组统计
            let dateMap = {};
            res.forEach(item => {
              let dateStr = item.jinrushijian;
              if (dateStr && dateStr.length > 10) {
                dateStr = dateStr.substring(0, 10);
              }
              if (dateMap[dateStr]) {
                dateMap[dateStr]++;
              } else {
                dateMap[dateStr] = 1;
              }
            });
            
            // 转换为图表数据
            let xAxis = [];
            let yAxis = [];
            for (let date in dateMap) {
              xAxis.push(date);
              yAxis.push(dateMap[date]);
            }
            
            // 按日期排序
            xAxis.sort();
            yAxis = xAxis.map(date => dateMap[date]);
            
            // 如果没有数据，显示空提示
            if (xAxis.length === 0) {
              xAxis = ['暂无数据'];
              yAxis = [0];
            }
            
            // 优化图表配置 - 折线图
            let option = {
              backgroundColor: '#fff',
              title: { text: title, left: 'center', textStyle: { fontSize: 16, fontWeight: 'bold' } },
              tooltip: { trigger: 'axis' },
              xAxis: { 
                type: 'category', 
                data: xAxis,
                boundaryGap: false
              },
              yAxis: { 
                type: 'value',
                minInterval: 1
              },
              series: [{
                data: yAxis,
                type: 'line',
                smooth: true,
                areaStyle: {
                   color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [{
                    offset: 0,
                    color: 'rgba(24, 144, 255, 0.3)'
                  }, {
                    offset: 1,
                    color: 'rgba(24, 144, 255, 0)'
                  }])
                },
                itemStyle: {
                  color: '#1890ff'
                },
                label: {
                  show: true,
                  position: 'top',
                  formatter: '{c}人'
                }
              }],
              grid: { top: 50, right: 20, bottom: 50, left: 40, containLabel: true }
            };
            churujiluChart2.setOption(option);
            window.addEventListener('resize', () => {
              churujiluChart2.resize();
            });
          }
        });
      })
    },
    getshipinjiankongCount() {
      this.$http({
        url: `shipinjiankong/count`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code == 0) {
          this.shipinjiankongCount = data.data
        }
      })
    },
    getbaojingxinxiCount() {
      this.$http({
        url: `baojingxinxi/count`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code == 0) {
          this.baojingxinxiCount = data.data
        }
      })
    },
  }
};
</script>

<style lang="scss" scoped>
.home-container {
  padding: 20px;
  background-color: #f0f2f5;
  min-height: 100vh;
}

.home-title {
  text-align: center;
  margin-bottom: 30px;
  h2 {
    color: #303133;
    font-size: 28px;
    font-weight: 600;
    margin: 0;
  }
}

.statis-row {
  margin-bottom: 30px;
}

.statis-card {
  background: #fff;
  border-radius: 8px;
  padding: 20px;
  display: flex;
  align-items: center;
  justify-content: space-between;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
  height: 100px;
  cursor: pointer;

  &:hover {
    transform: translateY(-5px);
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  }

  .card-icon {
    width: 60px;
    height: 60px;
    border-radius: 50%;
    display: flex;
    align-items: center;
    justify-content: center;
    
    .iconfont {
      font-size: 30px;
      color: #fff;
    }
  }

  .card-info {
    text-align: right;
    
    .num {
      font-size: 28px;
      font-weight: bold;
      color: #303133;
      margin-bottom: 5px;
    }
    
    .name {
      font-size: 14px;
      color: #909399;
    }
  }
}

.card-blue {
  .card-icon {
    background: linear-gradient(135deg, #1890ff 0%, #36cfc9 100%);
  }
}

.card-orange {
  .card-icon {
    background: linear-gradient(135deg, #ff7a45 0%, #ffc53d 100%);
  }
}

.card-cyan {
  .card-icon {
    background: linear-gradient(135deg, #13c2c2 0%, #5cdbd3 100%);
  }
}

.card-green {
  .card-icon {
    background: linear-gradient(135deg, #52c41a 0%, #95de64 100%);
  }
}

.charts-row {
  margin-bottom: 20px;
  
  .el-col {
    margin-bottom: 20px;
  }
}

.chart-box {
  background: #fff;
  border-radius: 8px;
  padding: 20px;
  height: 350px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;

  &:hover {
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  }
}

// 外卖员个人信息卡片
.profile-card {
  background: #fff;
  border-radius: 8px;
  padding: 24px;
  height: 350px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;
  display: flex;
  flex-direction: column;

  &:hover {
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  }

  .profile-header {
    h3 {
      margin: 0 0 20px 0;
      font-size: 18px;
      font-weight: 600;
      color: #1890ff;
      text-align: center;
      border-bottom: 2px solid #f0f0f0;
      padding-bottom: 12px;
    }
  }

  .profile-body {
    flex: 1;
    display: flex;
    flex-direction: column;
    justify-content: space-around;

    .profile-item {
      display: flex;
      justify-content: space-between;
      align-items: center;
      padding: 12px 0;
      border-bottom: 1px solid #f5f5f5;

      &:last-child {
        border-bottom: none;
      }

      .item-label {
        font-size: 14px;
        color: #666;
        font-weight: 500;
      }

      .item-value {
        font-size: 14px;
        color: #333;
        font-weight: 600;

        &.notice-text {
          color: #ff4d4f;
        }

        .star-rating {
          display: inline-flex;
          gap: 4px;

          .star {
            font-size: 20px;
            color: #d9d9d9;
            transition: all 0.3s ease;

            &.active {
              color: #faad14;
            }
          }
        }
      }
    }
  }
}
</style>
