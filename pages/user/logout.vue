<template>

  <div class="layui-fulid" id="house-login">
    <div class="note-release-success">
      <p class="ico"><img alt="" src="assets/static/img/page-success.png"></p>
      <p class="title" v-if="logoutsuccess">退出成功！</p>
      <p class="title" v-if="!logoutsuccess">退出失败，请尝试刷新页面重新操作！</p>
      <!--<p class="info"></p>-->
      <p class="button"><a class="active" href="/">返回首页</a>
        <router-link :to="{path: '/user/login'}">重新登陆</router-link>
      </p>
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
        returnUrl: '',
        logoutsuccess:false
      }
    },
    mounted() {
      this.logout();
    },
    methods: {
      logout: function () {
          userApi.logout().then(res => {
            if (res.success){
              utilApi.delUserSession("activeUser");
              utilApi.delCookie("uid");
              // alert("退出成功")
              this.logoutsuccess = true
            }else {
              // alert("推出失败！")
              this.logoutsuccess = false
            }
          })


      },
      login(){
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
      }
    }
  }
</script>
<style>
  @import 'assets/static/css/page-learing-note-release-success.css';

  .login-form {
    width: 400px;
    margin: 5% auto 0;
  }
</style>
