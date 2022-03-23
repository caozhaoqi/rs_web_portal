/*
* 与用户相关的请求
* */
import request from '@/utils/request'
const api_group = 'api' //网关前缀
const api_name = 'api-member' //服务名称
export default{
  /*
  * 用户登录
  * */
  login(user) {
    return request({
      url: `/${api_group}/${api_name}/member/login`,
      method: 'post',
      data:user
    })
  }
}
