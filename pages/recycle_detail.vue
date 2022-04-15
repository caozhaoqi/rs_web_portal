<template>
  <div id="details" class="layui-container">
    <!-- 头部 -->
    <div class="page-header">
      <div class="title">
        <p>商品名：{{productDetails.goods_name}}</p>
        <div class="list">
          <ul>

          </ul>
        </div>
      </div>
    </div>
    <!-- 头部END -->

    <!-- 主要内容 -->
    <div class="main">
      <!-- 左侧商品轮播图 -->
      <div class="block" style="margin-right: 20px">
        <el-carousel height="560px" v-if="productPicture.length>0">
          <el-carousel-item>
            <img style="height:560px;" :src="productPicture"/>
          </el-carousel-item>
        </el-carousel>
        <div>
          <!--          <img-->
          <!--            style="height:560px;"-->
          <!--            :src="productPicture"-->

          <!--          />-->
        </div>
      </div>
      <!-- 左侧商品轮播图END -->

      <!-- 右侧内容区 -->
      <div class="content">
        <h1 class="name">商品名：{{productDetails.goods_name}}</h1>
        <p class="intro">描述：{{productDetails.description}}</p>

        <p class="store">二手商城</p>
        <div class="price">
          <span>现价：{{productDetails.single_price}}元</span>
          <span
            v-show="productDetails.single_price !== productDetails.old_price"
            class="del"
          >原价：{{productDetails.old_price}}元</span>
        </div>
        <div class="pro-list">
          <span class="pro-name">{{productDetails.goods_name}}</span>
          <span class="pro-price">
            <span>{{productDetails.old_price}}元</span>
            <span
              v-show="productDetails.single_price < productDetails.old_price"
              class="pro-del"
            >{{productDetails.single_price}}元</span>
          </span>
          <p class="price-sum">现有数量 : {{productDetails.count}}个</p>

          <div class="price" v-if="productDetails.postage_price">
            <el-tag>{{productDetails.is_postage}}</el-tag>
            <span>邮费：{{productDetails.postage_price}}元</span>
          </div>
        </div>
        <!-- 内容区底部按钮 -->
        <div class="button">
          <el-button class="shop-cart" :disabled="dis" @click="addShoppingCart">加入购物车</el-button>
          <el-button class="like" @click="buy">立即购买</el-button>
        </div>
        <!-- 内容区底部按钮END -->
        <div class="pro-policy">
          <ul>
            <li>
              <i class="el-icon-circle-check"></i> 二手回收
            </li>
            <li>
              <i class="el-icon-circle-check"></i> 品质保证
            </li>
            <li>
              <i class="el-icon-circle-check"></i> 7天无理由退货
            </li>
            <li>
              <i class="el-icon-circle-check"></i> 7天价格保护
            </li>
            <li>
              <i class="el-icon-s-comment" @click="comment()"></i> 查看评价
            </li>
          </ul>
        </div>
      </div>
      <!-- 右侧内容区END -->
    </div>
    <!-- 主要内容END -->
  </div>
</template>
<script>
  import {mapActions} from "vuex";
  import manageApi from "../api/manage";
  import sysConfig from '@/utils/sysConfig'
  import utils from "../utils/utils";
  import orderApi from "../api/order";

  export default {
    data() {
      return {
        dis: false, // 控制“加入购物车按钮是否可用”
        productID: '', // 商品id
        productDetails: '', // 商品详细信息
        productPicture: "", // 商品图片,
        shopcart: {
          user_id: '',
          name: '',
          img: '',
          title: '',
          amount: 0,
          type: 'recycle_goods',
          price: ''
        }
      };
    },
    // 通过路由获取商品id
    created() {
      // if (this.$route.query.productID != undefined) {
      this.productID = this.$route.query.id
      // console.log(this.productID)

      this.getDetails(this.productID);


      // this.getDetailsPicture(val);
      // }
    },
    watch: {
      // 监听商品id的变化，请求后端获取商品数据
      // productID: function(val) {

      // }
    },
    methods: {
      buy() {
        this.$router.push({
          name: 'buy',
          query: {
            goods_id: this.productID
          }
        })
      },
      comment() {
        this.$router.push({
          name: 'evaluate',
          query: {
            goods_id: this.productID,

          }
        })
      },
      // ...mapActions(["unshiftShoppingCart"a, "addShoppingCartNum"]),
      // 获取商品详细信息
      getDetails(id) {
        // console.log(id)
        manageApi.get_recycle_goods_details(id).then(res => {
          if (res.success) {
            this.productPicture = sysConfig.imgApi + res.recycleGoodsList.goodsPic.src;
            this.productDetails = res.recycleGoodsList;
            // console.log(this.productDetails)
          }
        })
      },
      // 获取商品图片
      getDetailsPicture(val) {

      },
      // 加入购物车
      addShoppingCart() {
        //调用接口
        this.addCollect()

      },
      addCollect() {
        // 判断是否登录,没有登录则显示登录组件
        if (utils.getActiveUser() == null) {
          alert("您未登录。请登录后操作！")
          this.$router.push("/user/login");
        } else {
          //每次加入一个
          this.shopcart.amount = 1;
          this.shopcart.img = this.productPicture;
          this.shopcart.title = this.productDetails.goods_name;
          this.shopcart.name = this.productDetails.description;
          this.shopcart.user_id = utils.getCookie("id");
          this.shopcart.price = this.productDetails.single_price;
          //  加入购物车
          orderApi.addShopCart(this.shopcart).then(res => {
            if (res.success) {
              alert("添加成功！")
            }
          })
        }
      }
    }
  };
</script>
<style>
  /* 头部CSS */
  #details .page-header {
    height: 64px;
    margin-top: 60px;
    margin-left: 100px;
    margin-right: 100px;
    z-index: 4;
    background: #fff;
    border-bottom: 1px solid #e0e0e0;
    -webkit-box-shadow: 0px 5px 5px rgba(0, 0, 0, 0.07);
    box-shadow: 0px 5px 5px rgba(0, 0, 0, 0.07);
  }

  #details .page-header .title {
    width: 100%;
    height: 64px;
    line-height: 64px;
    font-size: 18px;
    font-weight: 400;
    color: #212121;
    margin: 0 auto;
  }

  #details .page-header .title p {
    float: left;
  }

  #details .page-header .title .list {
    height: 64px;
    float: right;
  }

  #details .page-header .title .list li {
    float: left;
    margin-left: 20px;
  }

  #details .page-header .title .list li a {
    font-size: 14px;
    color: #616161;
  }

  #details .page-header .title .list li a:hover {
    font-size: 14px;
    color: #ff6700;
  }

  /* 头部CSS END */

  /* 主要内容CSS */
  #details .main {
    width: 100%;
    height: 560px;
    padding-top: 30px;
    margin-bottom: 120px;
    /*margin-left: 100px;*/
    /*margin-right: 100px;*/
    /*margin: 0 auto;*/
  }

  #details .main .block {
    float: left;
    width: 450px;
    height: 460px;
    margin-left: 100px;
  }

  #details .el-carousel .el-carousel__indicator .el-carousel__button {
    background-color: rgba(163, 163, 163, 0.8);
  }

  #details .main .content {
    float: left;
    margin-left: 25px;
    width: 540px;
  }

  #details .main .content .name {
    height: 30px;
    line-height: 30px;
    font-size: 24px;
    font-weight: normal;
    color: #212121;
  }

  #details .main .content .intro {
    color: #b0b0b0;
    padding-top: 10px;
  }

  #details .main .content .store {
    color: #ff6700;
    padding-top: 10px;
  }

  #details .main .content .price {
    display: block;
    font-size: 18px;
    color: #ff6700;
    border-bottom: 1px solid #e0e0e0;
    padding: 25px 0 25px;
  }

  #details .main .content .price .del {
    font-size: 14px;
    margin-left: 10px;
    color: #b0b0b0;
    text-decoration: line-through;
  }

  #details .main .content .pro-list {
    background: #f9f9fa;
    padding: 30px 60px;
    margin: 50px 0 50px;
  }

  #details .main .content .pro-list span {
    line-height: 30px;
    color: #616161;
  }

  #details .main .content .pro-list .pro-price {
    float: right;
  }

  #details .main .content .pro-list .pro-price .pro-del {
    margin-left: 10px;
    text-decoration: line-through;
  }

  #details .main .content .pro-list .price-sum {
    color: #ff6700;
    font-size: 24px;
    padding-top: 20px;
  }

  #details .main .content .button {
    height: 55px;
    margin: 10px 0 20px 0;
  }

  #details .main .content .button .el-button {
    float: left;
    height: 55px;
    font-size: 16px;
    color: #fff;
    border: none;
    text-align: center;
  }

  #details .main .content .button .shop-cart {
    width: 240px;
    background-color: #ff6700;
  }

  #details .main .content .button .shop-cart:hover {
    background-color: #f25807;
  }

  #details .main .content .button .like {
    width: 260px;
    margin-left: 40px;
    background-color: #b0b0b0;
  }

  #details .main .content .button .like:hover {
    background-color: #757575;
  }

  #details .main .content .pro-policy li {
    float: left;
    margin-right: 20px;
    color: #b0b0b0;
  }

  /* 主要内容CSS END */
</style>
