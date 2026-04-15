const base = {
    get() {
        return {
            url : "http://localhost:8080/SpringBootproject/",
            name: "SpringBootproject",
            // 退出到首页链接
            indexUrl: 'http://localhost:8080/SpringBootproject/front/front/index.html'
        };
    },
    getProjectName(){
        return {
            projectName: "明星周边产品销售网站"
        }
    }
}
export default base
