/*
* 与用户相关的请求
* */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'auth-service/auth' //服务名称
export default {
  /*
  * 用户登录
  * */
  userlogin(user) {
    return request({
      url: `/${api_group}/${api_name}/userlogin`,
      method: 'post',
      params: user
    })
  },
  /*
* 令牌获取
* */
  jwt() {
    return request({
      url: `/${api_group}/${api_name}/userjwt`,
      method: 'get'
    })
  },
  /*
* 用户登出
* */
  logout() {
    return request({
      url: `/${api_group}/${api_name}/userlogout`,
      method: 'post',
    })
  }
}
