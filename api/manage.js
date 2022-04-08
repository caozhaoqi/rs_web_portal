/**
 * 具体发起请求的方法案例demo
 * 请求样例：4种请求方式
 */
import request from '@/utils/request'

const api_group = 'api' //网关前缀
const api_name = 'manage'  //具体服务名称
export default {

  /**
   * get 请求方式，通常用作查询GET /manage/getrecyclegoodscategory/list/{page}/{size}
   * banner 查询
   */
  get_recycle_goods_details(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoods?id='+id,
      method: 'get'
    });
  },
  get_activity_details(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/activity/getactivitybyid?id='+id,
      method: 'get'
    });
  },
//  getrecyclegoodscategory
  get_recycle_goods_category(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/getrecyclegoodscategory/list/1/10',
      method: 'get'
    });
  },
//  addrecyclegoods

  add_recycle_goods(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/addrecyclegoods',
      method: 'post',
      params:data
    });
  },
//manage/goodspic/add
  add_recycle_pic(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/goodspic/add',
      method: 'post',
      params:data
    });
  },
//  addfixgoods
  add_fix_goods(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/addfixgoods',
      method: 'post',
      params:data
    });
  },
//  donate/adddonate
  add_manage_api(data) {
    return request({
      url: '/' + api_group + '/' + api_name + '/donate/adddonate',
      method: 'post',
      params:data
    });
  },
//  manage/dict/getdictbycode 数据字典查询接口
  get_dict_code(id) {
    return request({
      url: '/' + api_group + '/' + api_name + '/dict/getdictbycode/'+id,
      method: 'get'
    });
  },

  /**
   * <input type="text" value="" id="code"  placeholder="请输入验证码">
   <img id="checkImg"  onclick="changeCheckCode(this)"> <br/><br/>
   <button onclick="ValidataCode()">验证</button>

   <script>

   var verKey;  //验证码key
   //图片点击事件切换图片
   function changeCheckCode(img) {
    $.get('/captcha', function(res) {
        verKey = res.data.key;
        $(img).attr('src', res.data.image);
    },'json');
}
   //验证码
   $.get('/captcha', function(res) {
    verKey = res.data.key;
    $('#checkImg').attr('src', res.data.image);
}, 'json');

   //验证
   function ValidataCode() {
    var code = $("#Code").val();
    $.post("/verification", {verKey:verKey,verCode: code}, 				                   function (data) {
            if (data) {
                alert("验证码正确")
            } else {
                 alert("验证码错误")
            }
        });
}
   </script>

   * */
}
