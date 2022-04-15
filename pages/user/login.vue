<template>

  <div class="layui-fulid" id="house-login">
    <div class="layui-form" style="width: 380px">
      <p>用户登录 </p>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-username"></i>
        <input type="text" required lay-verify="required" v-model="pojo.username" placeholder="请输入用户名"
               class="layui-input">
      </div>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-vercode"></i>
        <input type="password" required lay-verify="required" v-model="pojo.password" placeholder="请输入密码"
               class="layui-input">
      </div>

      <div class="layui-input-block login">
        <div class="layui-input-inline">
          <i class="layui-icon layui-icon-code-circle"></i>

          <input type="text" v-model="code" required lay-verify="required" placeholder="请输入验证码"
                 style="margin-bottom: 38px" class="layui-input">

        </div>
        <el-image :src="img" @click="get_verifycode"></el-image>
      </div>
      <button class="layui-btn" @click="login" lay-submit lay-filter="user-login">登录</button>
    </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import utilApi from '@/utils/utils';
  import manage from "../../api/manage";
  import * as Base64 from 'js-base64';

  export default {
    data() {
      return {
        pojo: {
          username: '',
          password: ''
        },
        returnUrl: '',
        img: '',
        code: '',
        key: ''
      }
    },
    mounted() {
      //  生成验证码
      this.get_verifycode();
    },
    methods: {
      get_verifycode() {
        manage.get_verify_code().then(res => {
          if (res.code === 200) {
            this.img = res.data.image;
            this.key = res.data.key;

          } else {
            this.$message.error("获取验证码失败！")
          }
        })
      },
      login_api() {
        userApi.userlogin(this.pojo).then(res => {
          // console.log(res)
          if (res.success) {
            this.$message({
              message: '登录成功',
              type: 'success'
            })
            //保存用户信息
            utilApi.setCookie("uid", res.token)
            this.pojo = {}
            // console.log(res)

            window.location = '/'
          }

        })
      },
      login() {
        if (this.code !== '') {
          manage.validata_code(this.code, this.key).then(res => {
            if (res) {
              this.login_api();
            } else {
              this.$message.error("您输入的验证码有误，请重新输入！")
              //刷新验证码
              this.get_verifycode();
            }
          })
        } else {
          this.$message({
            message: res.msg,
            type: 'error'
          })
        }


      }

    }
  }
</script>
