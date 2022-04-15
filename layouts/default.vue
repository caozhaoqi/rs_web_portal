<template>
  <div>
    <!--通用头部-->
    <div class="house-header">
      <div class="layui-container">
        <div class="house-nav">
        <span class="layui-breadcrumb visibility-unset">
            <span v-if="user.username === undefined">
              <router-link to="/register"><a>注册</a></router-link>
              <a class="margin-left-right10">|</a>
              <router-link to="/user/login"><a>登录</a></router-link>
              <a class="margin-left-right10">|</a>
              <a href="http://wpa.qq.com/msgrd?v=3&uin=1150118968&site=qq&menu=yes">在线客服</a>
              <a class="margin-left-right10">|</a>
              <a href="http://app.zdyouxian.com">后台系统</a>
            </span>
            <span v-if="user.username !== undefined">
              <router-link to="/my_msg"> <a href="javascript:void(0);">用户:{{user.username}},你好！</a></router-link>
              <a class="margin-left-right10">|</a>
              <router-link to="/my_order"> <a href="javascript:void(0);">我的订单</a></router-link>
              <a class="margin-left-right10">|</a>
              <router-link to="/user/logout"><a href="javascript:void(0);">退出</a></router-link>
              <a class="margin-left-right10">|</a>
              <a href="http://wpa.qq.com/msgrd?v=3&uin=483966038&site=qq&menu=yes">在线客服</a>

              <a class="margin-left-right10">|</a>
              <a href="http://app.zdyouxian.com">后台系统</a>

            </span>
          </span>
          <span class="layui-breadcrumb house-breadcrumb-icon" style="visibility: unset">
            <a id="search"><i class="layui-icon layui-icon-house-find"></i></a>
            <router-link to="/user/login"><i class="layui-icon layui-icon-username"></i></router-link>
            <a href="javascript:void(0);"><i class="layui-icon layui-icon-house-shop"></i></a>
          </span>
        </div>

        <div class="house-banner layui-form">
          <router-link to="/">
            <a class="banner">
              <img src="~/assets/static/img/banner.png" alt="有闲商城">
            </a>
          </router-link>

          <div class="layui-input-inline">
            <input type="text" placeholder="搜索所需服务或物品" class="layui-input"><i
            class="layui-icon layui-icon-house-find"></i>
          </div>
          <router-link to="/ShopCart"><a class="shop"><i class="layui-icon layui-icon-house-shop"></i><span
            class="layui-badge">{{count}}</span></a></router-link>
        </div>
        <ul class="layui-nav close">
          <router-link to="/" tag="li" class="layui-nav-item layui-this" active-class="active" exact><a>首页</a>
          </router-link>
          <router-link to="/recycle" tag="li" class="layui-nav-item" active-class="active" exact><a>物品回收</a>
          </router-link>
          <router-link to="/fix" class="layui-nav-item" tag="li" active-class="active" exact><a>物品寄修</a></router-link>
          <router-link to="/donate" class="layui-nav-item" tag="li" active-class="active" exact><a>爱心捐赠</a>
          </router-link>
          <router-link to="/count" class="layui-nav-item" tag="li" active-class="active" exact><a>积分兑换</a></router-link>
          <router-link to="" class="layui-nav-item" tag="li" active-class="active" exact><a>更多</a></router-link>
        </ul>
        <button id="switch">
          <span></span><span class="second"></span><span class="third"></span>
        </button>
      </div>
    </div>

    <!--核心部分-->
    <nuxt/>

    <!--通用尾部-->
    <div class="house-footer">
      <div class="layui-container">
        <div class="intro">
          <span class="first"><i class="layui-icon layui-icon-house-shield"></i>7天无理由退换货</span>
          <span class="second"><i class="layui-icon layui-icon-house-car"></i>满99元全场包邮</span>
          <span class="third"><i class="layui-icon layui-icon-house-diamond"></i>100%品质保证</span>
          <span class="last"><i class="layui-icon layui-icon-house-tel"></i>电话：166****9614</span>
        </div>
        <div class="about">
          <span class="layui-breadcrumb visibility-unset">
            <a href="javascript:void(0);">关于我</a>
            <a class="margin-left-right10">|</a>
            <a href="javascript:void(0);">帮助</a>
            <a class="margin-left-right10">|</a>
            <a href="javascript:void(0);">维修服务</a>
            <a class="margin-left-right10">|</a>
            <a href="javascript:void(0);">回收服务</a>
            <a class="margin-left-right10">|</a>
            <a href="javascript:void(0);">捐赠服务</a>
          </span>
          <a href="https://beian.miit.gov.cn"><p><img src="~/assets/static/img/beian.png" alt="备案信息">
            备案号：津ICP备2021002625号-2</p>
          </a>
          <p>开发者：曹兆祺 | Designed By ZhaoQi Cao | 版权所有 侵权必究 | &copy; 2021-2022 </p>
        </div>
      </div>
    </div>
  </div>

</template>

<script>
  import '~/assets/layui/css/layui.css'
  import '~/assets/static/css/index.css'
  import {getUser} from '@/utils/auth'
  import utilApi from '@/utils/utils'
  import order from "../api/order";
  import utils from "../utils/utils";

  export default {
    data() {
      return {
        user: {},
        count: 0,
      }
    },
    created() {
      // this.user = getUser();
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
          // this.$router.push('/');
          // http://zdyouxian.com:43000/order/getshopCart/count?
          //用户登录后  调用查询购物车接口
          order.find_shopcart_count(utils.getCookie("id")).then(res => {
            if (res.success) {
              this.count = res.shopCartCount.count;
            }
          })

        } else {
          // this.$router.push('/user/login');
          console.log("您尚未登录！")
        }


      },
    }
  }
</script>
<style>
  .margin-left-right10 {
    margin-left: 10px;
    margin-right: 10px;
  }

  .visibility-unset {
    visibility: unset
  }
</style>

