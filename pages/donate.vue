<template>

  <div class="layui-main"
       style="height: 400px">
    <div class="layui-form" style="width: 800px; height: 400px">
      <h1 style="margin-top: 40px;margin-bottom: 30px;margin-left: 500px">捐赠您的爱心！ </h1>

      <el-form ref="form" :model="form" label-width="460px">
        <el-form-item label="捐献物品名称">
          <el-input v-model="form.name"></el-input>
        </el-form-item>
        <el-form-item label="选择物品种类">
          <el-select v-model="form.category_id" placeholder="请选择捐赠物品种类" @change="select">
            <el-option
              v-for="item in category"
              :key="item.value"
              :label="item.label"
              :value="item.value">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="物品个数">
          <el-input-number v-model="form.count" @change="handleChange" :min="1" :max="10000000000"
                           label="个数"></el-input-number>
        </el-form-item>
        <el-form-item>

        </el-form-item>
        <el-button style="margin-left: 550px" type="primary" @click="onSubmit">立即创建</el-button>
        <!--          <el-button>取消</el-button>-->
      </el-form>

    </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import utilApi from "../utils/utils";

  export default {
    data() {
      return {
        form: {
          name: '',
          goods_category_id: '',
          count: null,
          user_id: ''
        },
        category: [],
      }
    },
    mounted() {
      this.refresh_user();
    },
    created() {
      //  初始化用户数据
      manageApi.get_recycle_goods_category().then(res => {
        if (res.success) {
          this.category = res.queryResult.list;
          for (let i = 0; i < this.category.length; i++) {
            this.category[i].label = res.queryResult.list[i].name;
            this.category[i].value = res.queryResult.list[i].id;
          }
        }
      })
    },
    methods: {
      select(value) {
        this.form.goods_category_id = value;
      },
      handleChange(value) {
        // console.log(value);
        this.form.count = value;
      },
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          this.user = activeUser;
          this.username = this.user.username;
          this.form.user_id = utils.getCookie("id");
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          this.$message.error("您未登录，请登录后再操作！")
          // this.login = false;
          // console.log("您尚未登录！")
        }
      },
      onSubmit() {
        //  提交物品信息
        manageApi.add_manage_api(this.form).then(res => {
          if (res.success) {
            this.$message.success("添加成功！")
            this.goods_id = res.donateGoods.id;
            this.$router.push({
              name: 'donate_submit',
              query: {
                goods_name: this.form.name,
                // product_count: this.form.count,
                goods_id: this.goods_id
              }
            })
          } else {
            alert(res.message)
          }
        })
      },
    }
  }


</script>
<style>
  .avatar-uploader .el-upload {
    border: 1px dashed #d9d9d9;
    border-radius: 6px;
    cursor: pointer;
    position: relative;
    overflow: hidden;
  }

  .avatar-uploader .el-upload:hover {
    border-color: #409EFF;
  }

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 178px;
    height: 178px;
    line-height: 178px;
    text-align: center;
  }

  .avatar {
    width: 178px;
    height: 178px;
    display: block;
  }
</style>
