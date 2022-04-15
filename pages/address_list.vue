<template>

  <div class="layui-main"
       style=" height: 724px">
    <div class="layui-form" style="width: 1100px;height: 724px; margin-bottom: 100px;margin-left: 80px">
      <h2 style="margin-top: 50px">地址信息 </h2>
      <!--      <el-link type="info">您当前积分为：{{沫}}</el-link>-->
      <br>
      <!--      <el-link type="info" style="margin-top: 20px;margin-bottom: 20px">可选择兑换物品：</el-link>-->
      <el-button @click="addClick()" type="text" size="small">新增</el-button>

      <el-table
        :data="tableData"
        border
        style="width: 100%">
        <el-table-column
          fixed
          prop="id"
          label="id"
          width="120">
        </el-table-column>
        <el-table-column
          prop="realname"
          label="真实姓名"
          width="120">
        </el-table-column>
        <el-table-column
          prop="home_phone"
          label="手机号"
          width="120">
        </el-table-column>
        <el-table-column
          prop="address_name"
          label="地址名"
          width="120">
        </el-table-column>
        <el-table-column
          prop="address_details"
          label="地址详情"
          width="120">
        </el-table-column>
        <el-table-column
          prop="is_default"
          label="是否默认"
          width="120">
        </el-table-column>
        <el-table-column
          prop="zip_code"
          label="邮政编码"
          width="120">
        </el-table-column>
        <el-table-column
          prop="email"
          label="email"
          width="120">
        </el-table-column>
        <el-table-column
          fixed="right"
          label="操作"
          width="100">
          <template slot-scope="scope">
            <el-button @click="handleClick(scope.row)" type="text" size="small">修改</el-button>
            <el-button @click="deleteClick(scope.row)" type="text" size="small">删除</el-button>

          </template>
        </el-table-column>

      </el-table>
      <div class="pagination">
        <el-pagination
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="pageParam.page"
          :page-sizes="[10, 20, 30, 40]"
          :page-size="10"
          layout="total, sizes, prev, pager, next, jumper"
          :total="pageParam.total">
        </el-pagination>
      </div>
    </div>
    <!--    添加地址信息-->
    <el-dialog title="添加地址信息" :visible.sync="addShow" width="30%" :before-close="handleClose">
      <el-form :model="ruleForm" :rules="rules" ref="ruleForm" label-width="100px" class="demo-ruleForm">
        <el-form-item label="用户昵称:" prop="realname">
          <el-input v-model="ruleForm.realname"></el-input>
        </el-form-item>
        <el-form-item label="手机号:" prop="mobile">
          <el-input v-model="ruleForm.mobile">
          </el-input>
        </el-form-item>
        <el-form-item label="座机号:" prop="home_phone">
          <el-input v-model="ruleForm.home_phone">
          </el-input>
        </el-form-item>

        <el-form-item label="地址名:" prop="address_name">
          <el-input v-model="ruleForm.address_name">
          </el-input>
        </el-form-item>
        <el-form-item label="地址内容:" prop="address_details">
          <el-input v-model="ruleForm.address_details">
          </el-input>
        </el-form-item>
        <el-form-item label="邮政编码:" prop="zip_code">
          <el-input v-model="ruleForm.zip_code">
          </el-input>
        </el-form-item>
        <el-form-item label="email:" prop="email">
          <el-input v-model="ruleForm.email">
          </el-input>
        </el-form-item>
        <el-form-item label="是否默认:" required prop="is_default">
          <el-switch v-model="ruleForm.is_default"></el-switch>
        </el-form-item>
        <el-form-item class="last_footer">
          <el-button type="primary" @click="submitForm('ruleForm')" class="edit">提交</el-button>
          <el-button @click="resetForm('ruleForm')" class="edit">重置</el-button>
          <el-button type="primary" @click="addShow=false" class="edit">取消</el-button>
        </el-form-item>
      </el-form>
    </el-dialog>
    <!--    编辑-->
    <!--    修改地址信息-->
    <el-dialog title="修改地址信息" :visible.sync="editShow" width="30%" :before-close="handleClose">
      <el-form :model="ruleForm" :rules="rules" ref="ruleForm" label-width="100px" class="demo-ruleForm">
        <el-form-item label="用户昵称:" prop="realname">
          <el-input v-model="ruleForm.realname"></el-input>
        </el-form-item>
        <el-form-item label="手机号:" prop="mobile">
          <el-input v-model="ruleForm.mobile">
          </el-input>
        </el-form-item>
        <el-form-item label="座机号:" prop="home_phone">
          <el-input v-model="ruleForm.home_phone">
          </el-input>
        </el-form-item>

        <el-form-item label="地址名:" prop="address_name">
          <el-input v-model="ruleForm.address_name">
          </el-input>
        </el-form-item>
        <el-form-item label="地址内容:" prop="address_details">
          <el-input v-model="ruleForm.address_details">
          </el-input>
        </el-form-item>
        <el-form-item label="邮政编码:" prop="zip_code">
          <el-input v-model="ruleForm.zip_code">
          </el-input>
        </el-form-item>
        <el-form-item label="email:" prop="email">
          <el-input v-model="ruleForm.email">
          </el-input>
        </el-form-item>
        <el-form-item label="是否默认:" required prop="is_default">
          <el-switch v-model="ruleForm.is_default"></el-switch>
        </el-form-item>
        <el-form-item class="last_footer">
          <el-button type="primary" @click="editForm('ruleForm')" class="edit">提交</el-button>
          <el-button @click="resetForm('ruleForm')" class="edit">重置</el-button>
          <el-button type="primary" @click="editShow=false" class="edit">取消</el-button>
        </el-form-item>
      </el-form>
    </el-dialog>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import {setUser} from '@/utils/auth'
  import points from "../api/points";
  import utils from "../utils/utils";
  import users from "../api/users";

  export default {
    data() {
      return {
        ruleForm: {
          "member_id": "",
          "provinces": 0,
          "city": 0,
          "area": 0,
          "address_name": "",
          "address_details": "",
          "is_default": 0,
          "zip_code": "",
          "realname": "",
          "home_phone": "",
          "mobile": "",
          // "address_status": 0,
          "email": "",
          "userId": "",
          // "status": 1
        },
        editShow: false,
        pageParam: {
          page: 1,
          size: 10,
          total: 0,
        },
        points_count: '',
        tableData: [],
        addShow: false,
        rules: {
          realname: [{
            required: true,
            message: '请输入真实姓名',
            trigger: 'blur'
          },
            {
              min: 3,
              max: 10,
              message: '长度在 3 到 10 个字符',
              trigger: 'blur'
            }
          ],
          zip_code: [{
            required: true,
            message: '输入邮政编码',
            trigger: 'change'
          }],
          home_phone: [{
            // type: 'string',
            required: true,
            message: '座机号',
            trigger: 'change'
          }],
          mobile: [{
            // type: 'array',
            required: true,
            message: '手机号',
            trigger: 'change'
          }],
          address_name: [{
            required: true,
            message: '地址名',
            trigger: 'change'
          }]
        },
      }

    },
    created() {

      this.init_data()
    },
    mounted() {
      this.refresh_user();
    },
    methods: {

      submitForm(formName) {
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // alert('submit!');
            this.ruleForm.userId = utils.getCookie("id");
            if (this.ruleForm.is_default) {
              this.ruleForm.is_default = 1;
            } else {
              this.ruleForm.is_default = 0;
            }
            //add
            users.add_address(this.ruleForm).then(res => {
              if (res.success) {
                this.$message.success("成功！");
                this.addShow = false;
                this.init_data();
              } else {
                this.$message.error("失败！")
              }
            })
            // this.$message.success("更新成功!");

          } else {
            console.log('error submit!!');
            return false;
          }
        });
      },
      editForm(formName) {
        this.$refs[formName].validate((valid) => {
          if (valid) {
            // alert('submit!');
            if (this.ruleForm.is_default) {
              this.ruleForm.is_default = 1;
            } else {
              this.ruleForm.is_default = 0;
            }
            // console.log(this.ruleForm)
            //add
            users.edit_address(this.ruleForm.id, this.ruleForm).then(res => {
              if (res.success) {
                this.$message.success("成功！");
                this.editShow = false;
                this.init_data();
              } else {
                this.$message.error("失败！")
              }
            })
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
        console.log(value);
      },
      refresh_user: function () {

        let activeUser = utils.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          // this.user = activeUser;
          // this.username = this.user.username;
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          // this.login = false;
          console.log("您尚未登录！")
          this.$message.error("您未登录，请登录后再操作！")
        }
      },
      handleClose(done) {
        this.$confirm('确认关闭？')
          .then(_ => {
            done();
          })
          .catch(_ => {
          });
      },
      init_data() {
        //  获取用户id
        let userId = utils.getCookie("id");
        users.find_user_address(this.pageParam.page, this.pageParam.size, userId).then(res => {
          if (res.success) {
            this.tableData = res.queryResult.list;
          } else {
            this.$message.error(res.message);
          }
        })
      },
      handleSizeChange(val) {
        // console.log(`每页 ${val} 条`);
        this.pageParam.size = val;
        this.init_data();
      },
      handleCurrentChange(val) {
        this.pageParam.page = val;
        this.init_data();
      },
      handleClick(row) {
        this.editShow = true;
        this.ruleForm = row;
      },
      deleteClick(row) {
        users.del_useraddress(row.id).then(res => {
          if (res.success) {
            this.$message.success("删除成功！")
            this.init_data();
          } else {
            this.$message.error("删除失败！")
          }
        })

      },
      addClick() {
        this.addShow = true;
      }

    }
  }
</script>
<style>
  .pagination {
    margin: 20px 0;
    text-align: left;
    width: 20px;
  }

</style>
