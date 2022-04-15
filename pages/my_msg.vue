<template>
  <div class="layui-fulid" id="house-login" style="height: 1020px">
    <div id="PerCenter">
      <el-container>
        <el-main>
          <div>
            <div>
              <!--            <img src="../../public/imgs/1.jpg">-->
              <img :src="ruleForm.userpic">
              <div id="active_hover" @click="hover_click">
                <img :src="ruleForm.userpic">
              </div>
            </div>
            <div class="baseInfo">
              <div>
                <h3>基本信息</h3>
              </div>
              <div>
                <ul>
                  <li>
                    <P>昵称:&nbsp;<span>{{ruleForm.username}}</span></P>
                  </li>
                  <li>
                    <P>ID:&nbsp;<span>{{ruleForm.userid}}</span></P>
                  </li>
                  <li>
                    <P>性别:&nbsp;<span>男</span></P>
                  </li>
                  <li>
                    <P>等级:&nbsp;<span>Lv: {{points_grade}}</span></P>
                  </li>
                  <li>
                    <P>积分:&nbsp;<span>{{points_count}}</span></P>
                  </li>
                  <li>
                    <P>地区:&nbsp;<span>天津</span></P>
                  </li>
                  <li>
                    <P>出生日期:&nbsp;<span>1997.8.28</span></P>
                  </li>
                  <li>
                    <P>兴趣爱好:&nbsp;<span>无</span></P>
                  </li>
                  <li>
                    <P>个人简介:&nbsp;<span>无</span></P>
                  </li>
                  <li>
                    <P @click="address_list()">地址信息:&nbsp;<span>点击查看</span></P>
                  </li>
                  <li>
                    <p>
                      <el-button type="primary" class="edit" @click="EditInfo">编辑</el-button>
                    </p>
                  </li>
                </ul>
              </div>
            </div>
          </div>
        </el-main>
      </el-container>
      <el-dialog title="请上传图片" :visible.sync="dialogVisible" width="30%" :before-close="handleClose">
        <el-upload class="upload-demo" drag action="https://jsonplaceholder.typicode.com/posts/" multiple>
          <i class="el-icon-upload"></i>
          <div class="el-upload__text">将文件拖到此处，或<em>点击上传</em></div>
          <div class="el-upload__tip" slot="tip">只能上传jpg/png文件，且不超过500kb</div>
        </el-upload>
        <span slot="footer" class="dialog-footer">
				<el-button @click="dialogVisible = false">取 消</el-button>
				<el-button type="primary" @click="dialogVisible = false">确 定</el-button>
			</span>
      </el-dialog>
      <el-dialog title="个人信息编辑区域" :visible.sync="editFlag" width="30%" :before-close="handleClose">
        <el-form :model="ruleForm" :rules="rules" ref="ruleForm" label-width="100px" class="demo-ruleForm">
          <el-form-item label="用户昵称:" prop="name">
            <el-input v-model="ruleForm.name"></el-input>
          </el-form-item>
          <el-form-item label="性别:" prop="resource">
            <el-radio-group v-model="ruleForm.resource">
              <el-radio label="男"></el-radio>
              <el-radio label="女"></el-radio>
            </el-radio-group>
          </el-form-item>
          <el-form-item label="所在地区:" prop="region">
            <el-cascader v-model="ruleForm.region" :options="options" :props="{ expandTrigger: 'hover' }"
                         @change="handleChange"></el-cascader>
          </el-form-item>
          <el-form-item label="出生日期:" required>
            <el-col :span="13">
              <el-date-picker type="date" value-format="yyyy-MM-dd" @change="getTime" placeholder="选择日期"
                              v-model="ruleForm.date1" style="width: 100%;">
              </el-date-picker>
            </el-col>
          </el-form-item>
          <el-form-item label="兴趣爱好:" prop="type">
            <el-checkbox-group v-model="ruleForm.type">
              <el-checkbox label="看书" name="type"></el-checkbox>
              <el-checkbox label="游泳" name="type"></el-checkbox>
              <el-checkbox label="打羽毛球" name="type"></el-checkbox>
              <el-checkbox label="打篮球" name="type"></el-checkbox>
              <el-checkbox label="其他" name="type"></el-checkbox>
            </el-checkbox-group>
          </el-form-item>
          <el-form-item label="个人简介" prop="desc">
            <el-input type="textarea" v-model="ruleForm.desc"></el-input>
          </el-form-item>
          <el-form-item class="last_footer">
            <el-button type="primary" @click="submitForm('ruleForm')" class="edit">提交</el-button>
            <el-button @click="resetForm('ruleForm')" class="edit">重置</el-button>
            <el-button type="primary" @click="editFlag=false" class="edit">取消</el-button>
          </el-form-item>
        </el-form>
      </el-dialog>
    </div>
  </div>
</template>
<script>
  import utilApi from '@/utils/utils'
  import sysConfig from '@/utils/sysConfig'
  import util from "../utils/utils";
  import points from "../api/points";
  import utils from "../utils/utils";

  export default {
    data() {
      return {
        dialogVisible: false,
        editFlag: false,
        ruleForm: {},
        activeIndex: '1',
        rules: {
          name: [{
            required: true,
            message: '请输入昵称',
            trigger: 'blur'
          },
            {
              min: 3,
              max: 10,
              message: '长度在 3 到 10 个字符',
              trigger: 'blur'
            }
          ],
          region: [{
            required: true,
            message: '请选择地区',
            trigger: 'change'
          }],
          date1: [{
            // type: 'string',
            required: true,
            message: '请选择出生日期',
            trigger: 'change'
          }],
          type: [{
            type: 'array',
            required: true,
            message: '请至少选择一项爱好',
            trigger: 'change'
          }],
          resource: [{
            required: true,
            message: '请选择性别',
            trigger: 'change'
          }],
          desc: [{
            required: true,
            message: '请填写个人简介',
            trigger: 'blur'
          }],
        },
        value: [],
        options: [{
          value: '广东',
          label: '广东',
          children: []
        }, {
          value: '上海',
          label: '上海',
          children: [{
            value: '黄浦区',
            label: '黄浦区',
          }, {
            value: '卢湾区',
            label: '卢湾区',
          }, {
            value: '长宁区',
            label: '长宁区',
          }, {
            value: '其他',
            label: '其他',
          }]
        }, {
          value: '北京',
          label: '北京',
          children: [{
            value: '东城区',
            label: '东城区'
          }, {
            value: '西城区',
            label: '西城区'
          }, {
            value: '朝阳区',
            label: '朝阳区'
          }, {
            value: '其他',
            label: '其他'
          }]
        }],
        //数据库
        db: null,
        // 全部任务清单
        List: [],
        points_count: '',
        points_grade: '',
        // 添加任务清单
        addList: {
          id: '2018324141',
          name: 'Amy',
          password: '123456',
          sex: '',
          address: '',
          birth: '',
          hobby: '',
          introduction: '',
        },
      };
    },
    created() {
      //获取用户等级积分信息
      this.get_grade_count();
    },
    mounted() {
      this.refresh_user();
    },
    methods: {
      address_list() {
        this.$router.push("address_list")
      },
      get_grade_count() {
        points.get_points_id(utils.getCookie("id")).then(res => {
          if (res.success) {
            this.points_count = res.points.count;
            this.points_grade = res.points.grade;
          }
        })
      },
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.logined = true;
          this.ruleForm = activeUser;
          this.ruleForm.userpic = sysConfig.imgApi + this.ruleForm.userpic;
          this.ruleForm.userid = util.getCookie("id")
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          console.log("您尚未登录！")
        }

      },

      getTime(date) {
        this.ruleForm.date1 = date;
        // console.log(this.ruleForm.date1); //这个数据就可以直接拿过去传给后台用
      },
      //头像遮罩层点击事件
      //点击上传头像
      hover_click() {
        this.dialogVisible = true;
      },
      //关闭对话框
      handleClose(done) {
        this.$confirm('确认关闭？')
          .then(_ => {
            done();
          })
          .catch(_ => {
          });
      },

      //修改个人信息
      EditInfo() {
        this.editFlag = true;
      },
      //更新用户信息
      updateUserInfor() {
        this.addList.id = this.ruleForm.id;
        this.addList.name = this.ruleForm.name;
        this.addList.password = this.ruleForm.checkPass;
        this.addList.address = this.ruleForm.region;
        this.addList.birth = this.ruleForm.date1;
        this.addList.sex = this.ruleForm.resource;
        this.addList.hobby = this.ruleForm.type;
        // console.log(this.ruleForm.type);
        this.addList.introduction = this.ruleForm.desc;
        if (this.addList.name !== '') {
          var request = this.db.transaction('UserList', 'readwrite')
            .objectStore('UserList')
            .put(this.addList)
        } else {
          this.$message.error('内容不能为空哦')
        }
      },
      //提交需要修改的数据
      submitForm(formName) {
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // alert('submit!');
            this.editFlag = false;
            this.updateUserInfor();
            // this.$message.success("更新成功!");

          } else {
            console.log('error submit!!');
            return false;
          }
        });
      },
      resetForm(formName) {
        this.$refs[formName].resetFields();
      },
      handleChange(value) {
        // console.log(value);
      },
    }
  }
</script>

<style scoped>
  * {
    box-sizing: border-box;
    margin: 0;
    padding: 0;
  }

  #PerCenter {
    /*position: absolute;*/
    /*display: flex;*/
    /*top: 0;*/
    /*left: 0;*/
    /*width: 100%;*/
    /*height: 100%;*/
    /*!* background-color: #FF0000; *!*/
    /*!*background-image: url();*!*/
    /*background-repeat: no-repeat;*/
    /*background-size: 100% 100%;*/
  }

  .el-header {
    background-color: #cccccc;
    color: #333;
    text-align: center;
    height: 5%;
    line-height: 25px;
  }

  .el-main {
    background-color: rgba(255, 255, 255, 0.5);
    color: #000000;
    text-align: center;
    height: 100%;
    width: 100%;
  }

  .el-container {
    width: 100%;
    height: 100%;
    padding: 0;
    margin: 0;
  }

  .el-header > ul {
    position: absolute;
    right: 5px;
  }

  .el-header > ul > li {
    float: left;
    list-style: none;
    margin: 5px;
    user-select: none;
  }

  .el-header > ul > li:not(:first-child):hover {
    color: red;
    text-decoration: underline;
  }

  .el-avatar {
    position: absolute;
    left: -30px;
    top: 2px;
    width: 33px;
    height: 30px;
    color: #42B983;
    /* border: 1px solid #0000FF; */
  }

  .el-avatar--icon {
    font-size: 35px;
  }

  .el-main > div {
    /* display: flex; */
    width: 60%;
    height: 100%;
    min-width: 800px;
    margin: 0 auto;
    background-color: rgba(255, 255, 255, .6);
  }

  .el-main > div > div:nth-child(1) {
    display: block;
    position: relative;
    width: 150px;
    height: 150px;
    margin: 0 auto;
    border: 1px solid #FF0000;
    border-radius: 50%;
    background-color: #ffff00;
  }

  .el-main > div > div:nth-child(1) > img {
    position: relative;
    width: 100%;
    height: 100%;
    border-radius: 50%;
  }

  .el-main > div > div:nth-child(1) > div {
    display: none;
    position: absolute;
    width: 149px;
    height: 149px;
    left: 0px;
    top: 0px;
    border-radius: 50%;
    background-color: rgba(0, 0, 0, .5);
  }

  .el-main > div > div:nth-child(1) > div > img {
    position: relative;
    width: 50%;
    height: 50%;
    left: 25%;
    top: 50%;
    transform: translate(-50%, -50%);
    border-radius: 50%;
  }

  .el-main > div > div:nth-child(1):hover #active_hover {
    display: block;
  }

  .el-main > div > div:nth-child(2) {
    width: 100%;
    height: 100%;
    /* border: 2px solid #0000FF; */
  }

  .baseInfo > div:nth-child(1) {
    height: 35px;
    border-bottom: 2px solid #bababa;
  }

  .baseInfo > div:nth-child(2) {
    text-align: left;
    padding: 10px 300px;
  }

  .baseInfo > div:nth-child(2) > ul {
    /* background-color: #0000FF; */
  }

  .baseInfo > div:nth-child(2) > ul > li {
    text-align: left;
    line-height: 50px;
    list-style: none;
  }

  .edit {
    /* position: absolute; */
    width: 50px;
    height: 20px;
    /* margin: 0px 120px; */
    font-size: 20px;
  }

  .demo-ruleForm {
    text-align: left;
  }

  .el-form-item {
    margin: 15px 5px;
  }

  .last_footer {
    padding-left: 50px;
  }
</style>
