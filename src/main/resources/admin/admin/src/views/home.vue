<template>
  <div class="home-container">
    <!-- Title -->
    <div class="home-title animate__animated animate__fadeInDown">
      <h2>{{ this.$project.projectName }}</h2>
    </div>

    <!-- Statistics Cards -->
    <el-row :gutter="20" class="statis-row">
      <el-col :xs="24" :sm="12" :md="6" v-if="isAuth('shenqingjilu', '首页总数')">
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
      <el-col :xs="24" :sm="12" :md="6" v-if="isAuth('churujilu', '首页总数')">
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
      <el-col :xs="24" :sm="12" :md="6" v-if="isAuth('shipinjiankong', '首页总数')">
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
      <el-col :xs="24" :sm="12" :md="6" v-if="isAuth('baojingxinxi', '首页总数')">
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
    </el-row>

    <!-- ECharts -->
    <el-row :gutter="20" class="charts-row">
      <el-col :span="12" v-if="isAuth('churujilu', '首页统计')">
        <div id="churujiluChart1" class="chart-box animate__animated animate__fadeInUp" style="animation-delay: 0.4s"></div>
      </el-col>
      <el-col :span="12" v-if="isAuth('churujilu', '首页统计')">
        <div id="churujiluChart2" class="chart-box animate__animated animate__fadeInUp" style="animation-delay: 0.5s"></div>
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
      // Chart configurations kept as is to maintain logic
      line: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":15,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#eee","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"grid":{"containLabel":true,"top":"15%","bottom":"5%"}},
      bar: {"backgroundColor":"transparent","yAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":12,"backgroundColor":"transparent","borderColor":"#666","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#eee","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"xAxis":{"axisLabel":{"borderType":"solid","rotate":0,"padding":0,"shadowOffsetX":0,"margin":4,"backgroundColor":"transparent","borderColor":"#000","shadowOffsetY":0,"color":"#333","shadowBlur":0,"show":true,"inside":false,"ellipsis":"...","overflow":"none","borderRadius":0,"borderWidth":0,"width":"","fontSize":12,"lineHeight":24,"shadowColor":"transparent","fontWeight":"normal","height":""},"axisTick":{"show":true,"length":5,"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"inside":false},"splitLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":false},"axisLine":{"lineStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"cap":"butt","color":"#333","shadowBlur":0,"width":1,"type":"solid","opacity":1,"shadowColor":"rgba(0,0,0,.5)"},"show":true},"splitArea":{"show":false,"areaStyle":{"shadowOffsetX":0,"shadowOffsetY":0,"color":"rgba(25,25,25,0.3)","opacity":1,"shadowBlur":10,"shadowColor":"rgba(0,0,0,.5)"}}},"grid":{"containLabel":true,"top":"15%","bottom":"5%"}},
      boardBase: {"funnelNum":8,"lineNum":8,"gaugeNum":8,"barNum":8,"pieNum":8},
    };
  },
  mounted() {
    this.init();
    this.getshenqingjiluCount();
    this.getchurujiluCount();
    if (this.isAuth('churujilu', '首页统计')) {
      this.churujiluChat1();
    }
    if (this.isAuth('churujilu', '首页统计')) {
      this.churujiluChat2();
    }
    this.getshipinjiankongCount();
    this.getbaojingxinxiCount();
  },
  methods: {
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
      this.$http({
        url: `churujilu/count`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code == 0) {
          this.churujiluCount = data.data
        }
      })
    },
    churujiluChat1() {
      this.$nextTick(() => {
        var churujiluChart1 = echarts.init(document.getElementById("churujiluChart1"), 'macarons');
        this.$http({
          url: "churujilu/group/waimaixingming",
          method: "get",
        }).then(({ data }) => {
          if (data && data.code === 0) {
            let res = data.data;
            let xAxis = [];
            let yAxis = [];
            for (let i = 0; i < res.length; i++) {
              if (this.boardBase && i == this.boardBase.barNum) {
                break;
              }
              xAxis.push(res[i].waimaixingming);
              yAxis.push(parseFloat((res[i].total)));
            }
            let titleObj = this.bar.title
            titleObj.text = '出入统计'
            let tooltipObj = { trigger: 'item', formatter: '{b} : {c}' }
            let xAxisObj = this.bar.xAxis
            xAxisObj.type = 'category'
            xAxisObj.data = xAxis
            let yAxisObj = this.bar.yAxis
            yAxisObj.type = 'value'
            let seriesObj = {
              data: yAxis,
              type: 'bar',
              itemStyle: {
                color: new echarts.graphic.LinearGradient(0, 0, 0, 1, [
                  { offset: 0, color: '#83bff6' },
                  { offset: 0.5, color: '#188df0' },
                  { offset: 1, color: '#188df0' }
                ])
              }
            }
            let option = {
              backgroundColor: '#fff',
              title: titleObj,
              tooltip: tooltipObj,
              xAxis: xAxisObj,
              yAxis: yAxisObj,
              series: [seriesObj],
              grid: { top: 40, right: 20, bottom: 40, left: 40, containLabel: true }
            };
            churujiluChart1.setOption(option);
            window.addEventListener('resize', () => {
              churujiluChart1.resize();
            });
          }
        });
      })
    },
    churujiluChat2() {
      this.$nextTick(() => {
        var churujiluChart2 = echarts.init(document.getElementById("churujiluChart2"), 'macarons');
        this.$http({
          url: "churujilu/group/dengjiriqi",
          method: "get",
        }).then(({ data }) => {
          if (data && data.code === 0) {
            let res = data.data;
            let xAxis = [];
            let yAxis = [];
            for (let i = 0; i < res.length; i++) {
              if (this.boardBase && i == this.boardBase.lineNum) {
                break;
              }
              xAxis.push(res[i].dengjiriqi);
              yAxis.push(parseFloat((res[i].total)));
            }
            let titleObj = this.line.title
            titleObj.text = '每日出入人数统计'
            let tooltipObj = { trigger: 'item', formatter: '{b} : {c}' }
            let xAxisObj = this.line.xAxis
            xAxisObj.type = 'category'
            xAxisObj.boundaryGap = false
            xAxisObj.data = xAxis
            let yAxisObj = this.line.yAxis
            yAxisObj.type = 'value'
            let seriesObj = {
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
              }
            }
            let option = {
              backgroundColor: '#fff',
              title: titleObj,
              tooltip: tooltipObj,
              xAxis: xAxisObj,
              yAxis: yAxisObj,
              series: [seriesObj],
              grid: { top: 40, right: 20, bottom: 40, left: 40, containLabel: true }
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
  height: 400px;
  box-shadow: 0 4px 12px rgba(0, 0, 0, 0.05);
  transition: all 0.3s ease;

  &:hover {
    box-shadow: 0 8px 20px rgba(0, 0, 0, 0.1);
  }
}
</style>
