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
        <input type="text" required lay-verify="required" placeholder="请输入验证码" class="layui-input">
        <button class="layui-btn">获取验证码</button>
      </div>
      <button class="layui-btn" @click="login" lay-submit lay-filter="user-login">登录</button>
    </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import utilApi from '@/utils/utils';
  export default {
    data(){
      return {
        pojo: {
          username: '',
          password: ''
        },
        returnUrl: ''
      }
    },
    mounted() {
      this.refresh_user();
    },
    methods: {
      refresh_user: function () {

          let activeUser = utilApi.getActiveUser();
          if (activeUser) {
            // this.logined = true;
            this.user = activeUser;
            this.$router.push('/');
          } else {
            this.$router.push('/user/login');
          }

      },
      login(){
        userApi.userlogin( this.pojo ).then(res => {
          console.log(res)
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
      }
    }
  }
</script>
