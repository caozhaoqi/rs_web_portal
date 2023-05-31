/*
* 与用户相关的请求
* */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'user-service/users' //服务名称
export default {

  /*
* 用注册let addUser = '/api/users/adduser'
* */
  register_user(user) {
    return request({
      url: `/${api_group}/${api_name}/adduser`,
      method: 'post',
      params: user
    })
  }
}
