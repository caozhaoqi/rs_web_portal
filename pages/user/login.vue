<template>

  <div class="layui-fulid" id="house-login">
    <div class="layui-form">
      <p>手机号登录  </p>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-username"></i>
        <input type="text" required lay-verify="required" v-model="pojo.username" placeholder="请输入用户名" class="layui-input">
      </div>

      <div class="layui-input-block login">
        <i class="layui-icon layui-icon-vercode"></i>
        <input type="text" required lay-verify="required" v-model="pojo.password"  placeholder="请输入密码" class="layui-input">
      </div>

      <div class="layui-input-block getCode">
        <input type="text" v-model="code" required lay-verify="required" placeholder="请输入验证码" class="layui-input">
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
    data(){
      return {
        pojo: {
          username: '',
          password: ''
        },
        returnUrl: '',
        img:'',
        code:'',
        true_code:''
      }
    },
    mounted() {
    //  生成验证码
      this.get_verifycode();
    },
    methods: {
      get_verifycode(){
        manage.get_captcha().then(res => {
          if (res != null){
            this.img = "data:image/jpeg;base64," + res;
            this.true_code = Base64.encode(res);
            console.log(this.true_code)
          }else {
            this.$message.error("获取验证码失败！")
          }
        })
      },
      login(){
        if (code == ''){
        userApi.userlogin( this.pojo ).then(res => {
          // console.log(res)
          if(res.success){
            this.$message({
              message: '登录成功',
              type: 'success'
            })
            //保存用户信息
            utilApi.setCookie("uid",res.token)
            this.pojo={}
            // console.log(res)

              window.location = '/'

          }else{
            this.$message({
              message: res.msg,
              type: 'error'
            })
          }
        })
        }else {
          this.$message.error("验证码错误，请重新输入！");
          this.get_verifycode();
        }
      }
    }
  }
</script>
