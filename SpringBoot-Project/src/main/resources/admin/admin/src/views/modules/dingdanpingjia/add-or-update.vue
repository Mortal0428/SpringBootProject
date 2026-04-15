<template>
  <div class="addEdit-block">
    <el-form
      class="detail-form-content"
      ref="ruleForm"
      :model="ruleForm"
      :rules="rules"
      label-width="80px"
	  :style="{backgroundColor:addEditForm.addEditBoxColor}"
    >
      <el-row>
      <el-col :span="12">
        <el-form-item class="select" v-if="type!='info'"  :label="'\u8ba2\u5355\u7f16\u53f7'" prop="dingdanbianhao">
          <el-select v-model="ruleForm.dingdanbianhao" @change="orderSelectChange" :placeholder="'\u8bf7\u9009\u62e9\u5df2\u5b8c\u6210\u8ba2\u5355'" style="width:100%">
            <el-option
                v-for="(item,index) in completedOrders"
                v-bind:key="index"
                :label="item.orderid + ' - ' + item.goodname"
                :value="item.orderid">
            </el-option>
          </el-select>
        </el-form-item>
        <div v-else>
          <el-form-item class="input" :label="'\u8ba2\u5355\u7f16\u53f7'" prop="dingdanbianhao">
              <el-input v-model="ruleForm.dingdanbianhao" 
                :placeholder="'\u8ba2\u5355\u7f16\u53f7'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="input" v-if="type!='info'" :label="'\u5546\u54c1\u540d\u79f0'" prop="shangpinmingcheng">
          <el-input v-model="ruleForm.shangpinmingcheng" 
              :placeholder="'\u5546\u54c1\u540d\u79f0'" readonly></el-input>
        </el-form-item>
        <div v-else>
          <el-form-item class="input"v-if="ruleForm.shangpinmingcheng" :label="'\u5546\u54c1\u540d\u79f0'" prop="shangpinmingcheng">
              <el-input v-model="ruleForm.shangpinmingcheng" 
                :placeholder="'\u5546\u54c1\u540d\u79f0'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="input" v-if="type!='info'"  :label="'\u5546\u54c1\u5206\u7c7b'" prop="shangpinfenlei">
          <el-input v-model="ruleForm.shangpinfenlei" 
              :placeholder="'\u5546\u54c1\u5206\u7c7b'" readonly></el-input>
        </el-form-item>
        <div v-else>
          <el-form-item class="input" :label="'\u5546\u54c1\u5206\u7c7b'" prop="shangpinfenlei">
              <el-input v-model="ruleForm.shangpinfenlei" 
                :placeholder="'\u5546\u54c1\u5206\u7c7b'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="select" v-if="type!='info'"  :label="'\u8bc4\u5206'" prop="pingfen">
          <el-select v-model="ruleForm.pingfen" :placeholder="'\u8bf7\u9009\u62e9\u8bc4\u5206'">
            <el-option
                v-for="(item,index) in pingfenOptions"
                v-bind:key="index"
                :label="item"
                :value="item">
            </el-option>
          </el-select>
        </el-form-item>
        <div v-else>
          <el-form-item class="input" :label="'\u8bc4\u5206'" prop="pingfen">
	      <el-input v-model="ruleForm.pingfen"
                :placeholder="'\u8bc4\u5206'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="24">  
        <el-form-item class="upload" v-if="type!='info' && !ro.tianjiatupian" :label="'\u6dfb\u52a0\u56fe\u7247'" prop="tianjiatupian">
          <file-upload
          :tip="'\u70b9\u51fb\u4e0a\u4f20\u56fe\u7247'"
          action="file/upload"
          :limit="3"
          :multiple="true"
          :fileUrls="ruleForm.tianjiatupian?ruleForm.tianjiatupian:''"
          @change="tianjiatupianUploadChange"
          ></file-upload>
        </el-form-item>
        <div v-else>
          <el-form-item v-if="ruleForm.tianjiatupian" :label="'\u6dfb\u52a0\u56fe\u7247'" prop="tianjiatupian">
            <img style="margin-right:20px;" v-bind:key="index" v-for="(item,index) in ruleForm.tianjiatupian.split(',')" :src="item" width="100" height="100">
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="date" v-if="type!='info'" :label="'\u8bc4\u4ef7\u65e5\u671f'" prop="pingjiariqi">
            <el-date-picker
                :format="'yyyy \u5e74 MM \u6708 dd \u65e5'"
                value-format="yyyy-MM-dd"
                v-model="ruleForm.pingjiariqi" 
                type="date"
                :placeholder="'\u8bc4\u4ef7\u65e5\u671f'">
            </el-date-picker> 
        </el-form-item>
        <div v-else>
          <el-form-item class="input" v-if="ruleForm.pingjiariqi" :label="'\u8bc4\u4ef7\u65e5\u671f'" prop="pingjiariqi">
              <el-input v-model="ruleForm.pingjiariqi" 
                :placeholder="'\u8bc4\u4ef7\u65e5\u671f'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="input" v-if="type!='info'"  :label="'\u7528\u6237\u540d'" prop="yonghuming">
          <el-input v-model="ruleForm.yonghuming" 
              :placeholder="'\u7528\u6237\u540d'" clearable  :readonly="ro.yonghuming"></el-input>
        </el-form-item>
        <div v-else>
          <el-form-item class="input" :label="'\u7528\u6237\u540d'" prop="yonghuming">
              <el-input v-model="ruleForm.yonghuming" 
                :placeholder="'\u7528\u6237\u540d'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      <el-col :span="12">
        <el-form-item class="input" v-if="type!='info'"  :label="'\u624b\u673a'" prop="shouji">
          <el-input v-model="ruleForm.shouji" 
              :placeholder="'\u624b\u673a'" clearable  :readonly="ro.shouji"></el-input>
        </el-form-item>
        <div v-else>
          <el-form-item class="input" :label="'\u624b\u673a'" prop="shouji">
              <el-input v-model="ruleForm.shouji" 
                :placeholder="'\u624b\u673a'" readonly></el-input>
          </el-form-item>
        </div>
      </el-col>
      </el-row>
          <el-row>
            <el-col :span="24">
              <el-form-item class="textarea" v-if="type!='info'" :label="'\u8bc4\u4ef7\u5185\u5bb9'" prop="pingjianeirong">
                <el-input
                  style="min-width: 200px; max-width: 600px;"
                  type="textarea"
                  :rows="8"
                  :placeholder="'\u8bc4\u4ef7\u5185\u5bb9'"
                  v-model="ruleForm.pingjianeirong" >
                </el-input>
              </el-form-item>
              <div v-else>
                <el-form-item v-if="ruleForm.pingjianeirong" :label="'\u8bc4\u4ef7\u5185\u5bb9'" prop="pingjianeirong">
                    <span>{{ruleForm.pingjianeirong}}</span>
                </el-form-item>
              </div>
            </el-col>
          </el-row>
      <el-form-item class="btn">
        <el-button v-if="type!='info'" type="primary" class="btn-success" @click="onSubmit"><span v-text="'\u63d0\u4ea4'"></span></el-button>
        <el-button v-if="type!='info'" class="btn-close" @click="back()"><span v-text="'\u53d6\u6d88'"></span></el-button>
        <el-button v-if="type=='info'" class="btn-close" @click="back()"><span v-text="'\u8fd4\u56de'"></span></el-button>
      </el-form-item>
    </el-form>
    

  </div>
</template>
<script>
// 鏁板瓧锛岄偖浠讹紝鎵嬫満锛寀rl锛岃韩浠借瘉鏍￠獙
import { isNumber,isIntNumer,isEmail,isPhone, isMobile,isURL,checkIdCard } from "@/utils/validate";
export default {
  data() {
    let self = this
    var validateIdCard = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!checkIdCard(value)) {
        callback(new Error("请输入正确的身份证号码"));
      } else {
        callback();
      }
    };
    var validateUrl = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isURL(value)) {
        callback(new Error("请输入正确的URL地址"));
      } else {
        callback();
      }
    };
    var validateMobile = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isMobile(value)) {
        callback(new Error("请输入正确的手机号码"));
      } else {
        callback();
      }
    };
    var validatePhone = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isPhone(value)) {
        callback(new Error("请输入正确的电话号码"));
      } else {
        callback();
      }
    };
    var validateEmail = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isEmail(value)) {
        callback(new Error("请输入正确的邮箱地址"));
      } else {
        callback();
      }
    };
    var validateNumber = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isNumber(value)) {
        callback(new Error("请输入数字"));
      } else {
        callback();
      }
    };
    var validateIntNumber = (rule, value, callback) => {
      if(!value){
        callback();
      } else if (!isIntNumer(value)) {
        callback(new Error("请输入整数"));
      } else {
        callback();
      }
    };
    return {
	  addEditForm: {"btnSaveFontColor":"#fff","selectFontSize":"14px","btnCancelBorderColor":"#DCDFE6","inputBorderRadius":"4px","inputFontSize":"14px","textareaBgColor":"#fff","btnSaveFontSize":"14px","textareaBorderRadius":"4px","uploadBgColor":"#fff","textareaBorderStyle":"solid","btnCancelWidth":"88px","textareaHeight":"120px","dateBgColor":"#fff","btnSaveBorderRadius":"20px","uploadLableFontSize":"14px","textareaBorderWidth":"1px","inputLableColor":"#606266","addEditBoxColor":"#fff","dateIconFontSize":"14px","btnSaveBgColor":"rgba(0, 150, 136, 1)","uploadIconFontColor":"#8c939d","textareaBorderColor":"#DCDFE6","btnCancelBgColor":"#ecf5ff","selectLableColor":"#606266","btnSaveBorderStyle":"solid","dateBorderWidth":"1px","dateLableFontSize":"14px","dateBorderRadius":"4px","btnCancelBorderStyle":"solid","selectLableFontSize":"14px","selectBorderStyle":"solid","selectIconFontColor":"#C0C4CC","btnCancelHeight":"44px","inputHeight":"40px","btnCancelFontColor":"#606266","dateBorderColor":"#DCDFE6","dateIconFontColor":"#C0C4CC","uploadBorderStyle":"solid","dateBorderStyle":"solid","dateLableColor":"#606266","dateFontSize":"14px","inputBorderWidth":"1px","uploadIconFontSize":"28px","selectHeight":"40px","inputFontColor":"#606266","uploadHeight":"148px","textareaLableColor":"#606266","textareaLableFontSize":"14px","btnCancelFontSize":"14px","inputBorderStyle":"solid","btnCancelBorderRadius":"20px","inputBgColor":"#fff","inputLableFontSize":"14px","uploadLableColor":"#606266","uploadBorderRadius":"4px","btnSaveHeight":"44px","selectBgColor":"#fff","btnSaveWidth":"88px","selectIconFontSize":"14px","dateHeight":"40px","selectBorderColor":"#DCDFE6","inputBorderColor":"#DCDFE6","uploadBorderColor":"#DCDFE6","textareaFontColor":"#606266","selectBorderWidth":"1px","dateFontColor":"#606266","btnCancelBorderWidth":"1px","uploadBorderWidth":"1px","textareaFontSize":"14px","selectBorderRadius":"4px","selectFontColor":"#606266","btnSaveBorderColor":"#409EFF","btnSaveBorderWidth":"1px"},
      id: '',
      type: '',
      ro:{
	dingdanbianhao : false,
	shangpinmingcheng : false,
	shangpinfenlei : false,
	pingfen : false,
	tianjiatupian : false,
	pingjianeirong : false,
	pingjiariqi : false,
	yonghuming : false,
	shouji : false,
	sfsh : false,
	shhf : false,
      },
      ruleForm: {
        dingdanbianhao: '',
        shangpinmingcheng: '',
        shangpinfenlei: '',
        pingfen: '',
        tianjiatupian: '',
        pingjianeirong: '',
        pingjiariqi: '',
        yonghuming: '',
        shouji: '',
        shhf: '',
      },
          shangpinmingchengOptions: [],
          completedOrders: [],
          pingfenOptions: [],
      rules: {
          dingdanbianhao: [
          ],
          shangpinmingcheng: [
          ],
          shangpinfenlei: [
          ],
          pingfen: [
          ],
          tianjiatupian: [
          ],
          pingjianeirong: [
          ],
          pingjiariqi: [
          ],
          yonghuming: [
          ],
          shouji: [
          ],
          sfsh: [
          ],
          shhf: [
          ],
      }
    };
  },
  props: ["parent"],
  computed: {
  },
  created() {
	this.ruleForm.pingjiariqi = this.getCurDate()
	this.addEditStyleChange()
	this.addEditUploadStyleChange()
  },
  methods: {
    // 涓嬭浇
    download(file){
      window.open(`${file}`)
    },
    // 鍒濆鍖?
    init(id,type) {
      if (id) {
        this.id = id;
        this.type = type;
      }
      if(this.type=='info'||this.type=='else'){
        this.info(id);
      }else if(this.type=='cross'){
        var obj = this.$storage.getObj('crossObj');
        for (var o in obj){
          if(o=='dingdanbianhao'){
            this.ruleForm.dingdanbianhao = obj[o];
	    this.ro.dingdanbianhao = true;
            continue;
          }
          if(o=='shangpinmingcheng'){
            this.ruleForm.shangpinmingcheng = obj[o];
	    this.ro.shangpinmingcheng = true;
            continue;
          }
          if(o=='shangpinfenlei'){
            this.ruleForm.shangpinfenlei = obj[o];
	    this.ro.shangpinfenlei = true;
            continue;
          }
          if(o=='pingfen'){
            this.ruleForm.pingfen = obj[o];
	    this.ro.pingfen = true;
            continue;
          }
          if(o=='tianjiatupian'){
            this.ruleForm.tianjiatupian = obj[o];
	    this.ro.tianjiatupian = true;
            continue;
          }
          if(o=='pingjianeirong'){
            this.ruleForm.pingjianeirong = obj[o];
	    this.ro.pingjianeirong = true;
            continue;
          }
          if(o=='pingjiariqi'){
            this.ruleForm.pingjiariqi = obj[o];
	    this.ro.pingjiariqi = true;
            continue;
          }
          if(o=='yonghuming'){
            this.ruleForm.yonghuming = obj[o];
	    this.ro.yonghuming = true;
            continue;
          }
          if(o=='shouji'){
            this.ruleForm.shouji = obj[o];
	    this.ro.shouji = true;
            continue;
          }
        }
      }
      // 鑾峰彇鐢ㄦ埛淇℃伅
      this.$http({
        url: `${this.$storage.get('sessionTable')}/session`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
          var json = data.data;
		if(json.yonghuming!=''&&json.yonghuming){
              		this.ruleForm.yonghuming = json.yonghuming
		}
		if(json.shouji!=''&&json.shouji){
              		this.ruleForm.shouji = json.shouji
		}
        } else {
          this.$message.error(data.msg);
        }
      });
            this.$http({
              url: `option/shangpinxinxi/shangpinmingcheng`,
              method: "get"
            }).then(({ data }) => {
              if (data && data.code === 0) {
                this.shangpinmingchengOptions = data.data;
              } else {
                this.$message.error(data.msg);
              }
            });
            this.pingfenOptions = "1,2,3,4,5".split(',')
            // Load completed orders for current user
            this.$http({
              url: `orders/list`,
              method: "get",
              params: {
                page: 1,
                limit: 100,
                userid: this.$storage.get('userid') || '',
                status: '已完成'
              }
            }).then(({ data }) => {
              if (data && data.code === 0) {
                this.completedOrders = data.data.list || [];
              }
            });
    },
    // 涓嬩簩闅?
    shangpinmingchengChange () {
      this.$http({
        url: `follow/shangpinxinxi/shangpinmingcheng?columnValue=`+ this.ruleForm.shangpinmingcheng,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
              if(data.data.shangpinfenlei){
                this.ruleForm.shangpinfenlei = data.data.shangpinfenlei
              }
        } else {
          this.$message.error(data.msg);
        }
      });
    },
    // 订单选择联动
    orderSelectChange(orderid) {
      let selectedOrder = this.completedOrders.find(o => o.orderid === orderid);
      if (selectedOrder) {
        this.ruleForm.shangpinmingcheng = selectedOrder.goodname;
        // Fetch category from shangpinxinxi
        this.$http({
          url: `follow/shangpinxinxi/shangpinmingcheng?columnValue=` + selectedOrder.goodname,
          method: "get"
        }).then(({ data }) => {
          if (data && data.code === 0) {
            if(data.data.shangpinfenlei){
              this.ruleForm.shangpinfenlei = data.data.shangpinfenlei;
            }
          }
        });
      }
    },
    // 澶氱骇鑱斿姩鍙傛暟
    info(id) {
      this.$http({
        url: `dingdanpingjia/info/${id}`,
        method: "get"
      }).then(({ data }) => {
        if (data && data.code === 0) {
        this.ruleForm = data.data;
	//瑙ｅ喅鍓嶅彴涓婁紶鍥剧墖鍚庡彴涓嶆樉绀虹殑闂
	let reg=new RegExp('../../../upload','g')//g浠ｈ〃鍏ㄩ儴
        } else {
          this.$message.error(data.msg);
        }
      });
    },
    // 鎻愪氦
    onSubmit() {
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}
      // ${column.compare}











      this.$refs["ruleForm"].validate(valid => {
        if (valid) {
          this.$http({
            url: `dingdanpingjia/${!this.ruleForm.id ? "save" : "update"}`,
            method: "post",
            data: this.ruleForm
          }).then(({ data }) => {
            if (data && data.code === 0) {
              this.$message({
                message: "\u64cd\u4f5c\u6210\u529f",
                type: "success",
                duration: 1500,
                onClose: () => {
                  this.parent.showFlag = true;
                  this.parent.addOrUpdateFlag = false;
                  this.parent.dingdanpingjiaCrossAddOrUpdateFlag = false;
                  this.parent.search();
                  this.parent.contentStyleChange();
                }
              });
            } else {
              this.$message.error(data.msg);
            }
          });
        }
      });
    },
    // 鑾峰彇uuid
    getUUID () {
      return new Date().getTime();
    },
    // 杩斿洖
    back() {
      this.parent.showFlag = true;
      this.parent.addOrUpdateFlag = false;
      this.parent.dingdanpingjiaCrossAddOrUpdateFlag = false;
      this.parent.contentStyleChange();
    },
    tianjiatupianUploadChange(fileUrls) {
	this.ruleForm.tianjiatupian = fileUrls;
			this.addEditUploadStyleChange()
    },
	addEditStyleChange() {
	  this.$nextTick(()=>{
	    // input
	    document.querySelectorAll('.addEdit-block .input .el-input__inner').forEach(el=>{
	      el.style.height = this.addEditForm.inputHeight
	      el.style.color = this.addEditForm.inputFontColor
	      el.style.fontSize = this.addEditForm.inputFontSize
	      el.style.borderWidth = this.addEditForm.inputBorderWidth
	      el.style.borderStyle = this.addEditForm.inputBorderStyle
	      el.style.borderColor = this.addEditForm.inputBorderColor
	      el.style.borderRadius = this.addEditForm.inputBorderRadius
	      el.style.backgroundColor = this.addEditForm.inputBgColor
	    })
	    document.querySelectorAll('.addEdit-block .input .el-form-item__label').forEach(el=>{
	      el.style.lineHeight = this.addEditForm.inputHeight
	      el.style.color = this.addEditForm.inputLableColor
	      el.style.fontSize = this.addEditForm.inputLableFontSize
	    })
	    // select
	    document.querySelectorAll('.addEdit-block .select .el-input__inner').forEach(el=>{
	      el.style.height = this.addEditForm.selectHeight
	      el.style.color = this.addEditForm.selectFontColor
	      el.style.fontSize = this.addEditForm.selectFontSize
	      el.style.borderWidth = this.addEditForm.selectBorderWidth
	      el.style.borderStyle = this.addEditForm.selectBorderStyle
	      el.style.borderColor = this.addEditForm.selectBorderColor
	      el.style.borderRadius = this.addEditForm.selectBorderRadius
	      el.style.backgroundColor = this.addEditForm.selectBgColor
	    })
	    document.querySelectorAll('.addEdit-block .select .el-form-item__label').forEach(el=>{
	      el.style.lineHeight = this.addEditForm.selectHeight
	      el.style.color = this.addEditForm.selectLableColor
	      el.style.fontSize = this.addEditForm.selectLableFontSize
	    })
	    document.querySelectorAll('.addEdit-block .select .el-select__caret').forEach(el=>{
	      el.style.color = this.addEditForm.selectIconFontColor
	      el.style.fontSize = this.addEditForm.selectIconFontSize
	    })
	    // date
	    document.querySelectorAll('.addEdit-block .date .el-input__inner').forEach(el=>{
	      el.style.height = this.addEditForm.dateHeight
	      el.style.color = this.addEditForm.dateFontColor
	      el.style.fontSize = this.addEditForm.dateFontSize
	      el.style.borderWidth = this.addEditForm.dateBorderWidth
	      el.style.borderStyle = this.addEditForm.dateBorderStyle
	      el.style.borderColor = this.addEditForm.dateBorderColor
	      el.style.borderRadius = this.addEditForm.dateBorderRadius
	      el.style.backgroundColor = this.addEditForm.dateBgColor
	    })
	    document.querySelectorAll('.addEdit-block .date .el-form-item__label').forEach(el=>{
	      el.style.lineHeight = this.addEditForm.dateHeight
	      el.style.color = this.addEditForm.dateLableColor
	      el.style.fontSize = this.addEditForm.dateLableFontSize
	    })
	    document.querySelectorAll('.addEdit-block .date .el-input__icon').forEach(el=>{
	      el.style.color = this.addEditForm.dateIconFontColor
	      el.style.fontSize = this.addEditForm.dateIconFontSize
	      el.style.lineHeight = this.addEditForm.dateHeight
	    })
	    // upload
	    let iconLineHeight = parseInt(this.addEditForm.uploadHeight) - parseInt(this.addEditForm.uploadBorderWidth) * 2 + 'px'
	    document.querySelectorAll('.addEdit-block .upload .el-upload--picture-card').forEach(el=>{
	      el.style.width = this.addEditForm.uploadHeight
	      el.style.height = this.addEditForm.uploadHeight
	      el.style.borderWidth = this.addEditForm.uploadBorderWidth
	      el.style.borderStyle = this.addEditForm.uploadBorderStyle
	      el.style.borderColor = this.addEditForm.uploadBorderColor
	      el.style.borderRadius = this.addEditForm.uploadBorderRadius
	      el.style.backgroundColor = this.addEditForm.uploadBgColor
	    })
	    document.querySelectorAll('.addEdit-block .upload .el-form-item__label').forEach(el=>{
	      el.style.lineHeight = this.addEditForm.uploadHeight
	      el.style.color = this.addEditForm.uploadLableColor
	      el.style.fontSize = this.addEditForm.uploadLableFontSize
	    })
	    document.querySelectorAll('.addEdit-block .upload .el-icon-plus').forEach(el=>{
	      el.style.color = this.addEditForm.uploadIconFontColor
	      el.style.fontSize = this.addEditForm.uploadIconFontSize
	      el.style.lineHeight = iconLineHeight
	      el.style.display = 'block'
	    })
	    // 澶氭枃鏈緭鍏ユ
	    document.querySelectorAll('.addEdit-block .textarea .el-textarea__inner').forEach(el=>{
	      el.style.height = this.addEditForm.textareaHeight
	      el.style.color = this.addEditForm.textareaFontColor
	      el.style.fontSize = this.addEditForm.textareaFontSize
	      el.style.borderWidth = this.addEditForm.textareaBorderWidth
	      el.style.borderStyle = this.addEditForm.textareaBorderStyle
	      el.style.borderColor = this.addEditForm.textareaBorderColor
	      el.style.borderRadius = this.addEditForm.textareaBorderRadius
	      el.style.backgroundColor = this.addEditForm.textareaBgColor
	    })
	    document.querySelectorAll('.addEdit-block .textarea .el-form-item__label').forEach(el=>{
	      // el.style.lineHeight = this.addEditForm.textareaHeight
	      el.style.color = this.addEditForm.textareaLableColor
	      el.style.fontSize = this.addEditForm.textareaLableFontSize
	    })
	    // 淇濆瓨
	    document.querySelectorAll('.addEdit-block .btn .btn-success').forEach(el=>{
	      el.style.width = this.addEditForm.btnSaveWidth
	      el.style.height = this.addEditForm.btnSaveHeight
	      el.style.color = this.addEditForm.btnSaveFontColor
	      el.style.fontSize = this.addEditForm.btnSaveFontSize
	      el.style.borderWidth = this.addEditForm.btnSaveBorderWidth
	      el.style.borderStyle = this.addEditForm.btnSaveBorderStyle
	      el.style.borderColor = this.addEditForm.btnSaveBorderColor
	      el.style.borderRadius = this.addEditForm.btnSaveBorderRadius
	      el.style.backgroundColor = this.addEditForm.btnSaveBgColor
	    })
	    // 杩斿洖
	    document.querySelectorAll('.addEdit-block .btn .btn-close').forEach(el=>{
	      el.style.width = this.addEditForm.btnCancelWidth
	      el.style.height = this.addEditForm.btnCancelHeight
	      el.style.color = this.addEditForm.btnCancelFontColor
	      el.style.fontSize = this.addEditForm.btnCancelFontSize
	      el.style.borderWidth = this.addEditForm.btnCancelBorderWidth
	      el.style.borderStyle = this.addEditForm.btnCancelBorderStyle
	      el.style.borderColor = this.addEditForm.btnCancelBorderColor
	      el.style.borderRadius = this.addEditForm.btnCancelBorderRadius
	      el.style.backgroundColor = this.addEditForm.btnCancelBgColor
	    })
	  })
	},
	addEditUploadStyleChange() {
		this.$nextTick(()=>{
		  document.querySelectorAll('.addEdit-block .upload .el-upload-list--picture-card .el-upload-list__item').forEach(el=>{
			el.style.width = this.addEditForm.uploadHeight
			el.style.height = this.addEditForm.uploadHeight
			el.style.borderWidth = this.addEditForm.uploadBorderWidth
			el.style.borderStyle = this.addEditForm.uploadBorderStyle
			el.style.borderColor = this.addEditForm.uploadBorderColor
			el.style.borderRadius = this.addEditForm.uploadBorderRadius
			el.style.backgroundColor = this.addEditForm.uploadBgColor
		  })
	  })
	},
  }
};
</script>
<style lang="scss">
.editor{
  height: 500px;
  
  ::v-deep .ql-container {
	  height: 310px;
  }
}
.amap-wrapper {
  width: 100%;
  height: 500px;
}
.search-box {
  position: absolute;
}
.addEdit-block {
	margin: -10px;
}
.detail-form-content {
	padding: 12px;
}
.btn .el-button {
  padding: 0;
}
</style>

