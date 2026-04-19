const base = {
    get() {
        return {
            url : "http://localhost:8080/ShuiJing/",
            name: "ShuiJing",
            // 退出到首页链接
            indexUrl: ''
        };
    },
    getProjectName(){
        return {
            projectName: "水径小区外卖管理系统"
        } 
    }
}
export default base
