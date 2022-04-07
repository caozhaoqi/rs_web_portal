/*
* 与用户相关的请求
* */
import request from '@/utils/request'
const api_group = 'api' //网关前缀
const api_name = 'points' //服务名称
export default{
  /*
  *查询积分信息
  * */
  find_grade_goods_list(page,size) {
    return request({
      url: `/${api_group}/${api_name}/gradegoods/getgoodsgrade/list/${page}/${size}`,
      method: 'get',
      })
  },

}
