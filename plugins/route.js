import { Message, MessageBox } from 'element-ui'
import utilApi from '@/utils/utils'
import axios from 'axios'
import userApi from '@/api/user'

export default ({ app, store }) => {
  app.router.beforeEach((to, from, next) => {
    // console.log(from)
    //***********身份校验***************
    let activeUser;
    let uid;
    try {
      activeUser = utilApi.getActiveUser();
      uid = utilApi.getCookie("uid")
      // console.log(uid)
    } catch (e) {
      //alert(e)
    }
    if (activeUser && uid && uid === activeUser.uid) {//有权限
      next();
    } else if (to.path === '/user/login' || to.path === '/user/logout') {//无则登录
      next();
    } else if (uid) {//已登录 获取jwt令牌
      //请求获取jwt
      // console.log("uid获取成功")
      userApi.jwt().then((res) => {
        if (res.success) {
          let jwt = res.jwt;
          // console.log(jwt+"sssss")
          utilApi.jwtparse(jwt);
          let activeUser = utilApi.getActiveUser();
          // console.log(activeUser);
          if (activeUser) {
            utilApi.setUserSession("activeUser", JSON.stringify(activeUser))
            // localStorage.setItem('ms_username', this.ruleForm.phone);
            // localStorage.setItem('userpic', res.userMessage.userpic);
            // localStorage.setItem('user_id', res.userMessage.id);

          }
          next();
        } else {//不成功重新登陆
          //跳转到统一登陆
          // console.log("window.location")
          // window.location = "/user/login";//?returnUrl=" + Base64.encode(window.location);
          next();
        }
      })
    } else {//没有登陆 重新登陆
      //跳转到统一登陆
      // window.location = "/user/login";//?returnUrl=" + Base64.encode(window.location);
      // console.log(window.location)
      next();

    }
  });
  app.router.afterEach((to,from,next) => {
    let activeUser;
    // console.log(activeUser)
    try {
      activeUser = utilApi.getActiveUser();
      // console.log(activeUser)
    } catch (e) {
      alert(e)
    }
    if (activeUser) {
      //权限校验
      let requiresAuth = to.meta.requiresAuth;
      let permission = to.meta.permission;
      if (requiresAuth && permission) {
        utilApi.checkAuthorities(router, permission);
      }
    }
  })
}
