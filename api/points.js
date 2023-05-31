/*
* 与用户相关的请求
* */
import request from '@/utils/request'

const api_group = 'api/v1.0.1' //网关前缀
const api_name = 'points-service/points' //服务名称
export default {
  /*
  *查询积分信息
  * */
  find_grade_goods_list(page, size) {
    return request({
      url: `/${api_group}/${api_name}/gradegoods/getgoodsgrade/list/${page}/${size}`,
      method: 'get',
    })
  },
// getPointsByUserId 根据用户id获取用户积分信息
  get_points_id(id) {
    return request({
      url: `/${api_group}/${api_name}/getpointsbyuserid?userid=` + id,
      method: 'get',
    })
  },
//  更新用户积分信息
  update_goods_count_api(id, data) {
    return request({
      url: `/${api_group}/${api_name}/updatepoints/` + id,
      method: 'put',
      data: data
    })
  },
//  points/gradegoods/updategoodsgrade 更新积分物品信息
  update_goods_grade_api(id, data) {
    return request({
      url: `/${api_group}/${api_name}/gradegoods/updategoodsgrade/` + id,
      method: 'put',
      params: data
    })
  },

}
