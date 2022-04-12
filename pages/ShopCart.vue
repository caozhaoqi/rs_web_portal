<template>
  <div class="layui-main" style="height: 720px;margin-top: 20px;">
<!--    <div id="ShopCart" style="margin-top: 200px">-->
<!--        <el-main>-->
          <div style="text-align: left;margin-top: 20px" class="layui-form">
            <!--          <p>-->
            <!--            <input type="search" name="" id="" value="" placeholder="请输入搜索内容" />-->
            <!--            <el-button type="primary" icon="el-icon-search">搜索</el-button>-->
            <!--            购物车-->
            <h1 style="text-align: left; margin-left: 20px; margin-bottom: 20px">购物车</h1>
            <!--          </p>-->
            <div class="steps" style="text-align: left; margin-left: 20px; margin-bottom: 20px">
              <el-steps :active="1" align-center>
                <el-step title="购物车"></el-step>
                <el-step title="订单信息"></el-step>
                <el-step title="订单支付"></el-step>
                <el-step title="成功提交订单"></el-step>
              </el-steps>
            </div>
            <el-table class="" ref="buyerTable" border stripe
                      :data="cartList.slice((currentPage-1)*pageSize,currentPage*pageSize)" tooltip-effect="dark"
                      style="width: 100%" height="360" @selection-change="handleSelectionChange"
                      :row-key="getkey">
              <el-table-column type="selection" width="55" :reserve-selection="true">
              </el-table-column>
              <!--            </el-table-column>-->
              <el-table-column label="商品名称" prop="name" width="130"/>
              <el-table-column label="图片" width="100" align="center">
                <template slot-scope="scope">
                  <el-popover placement="right" trigger="hover">
                    <el-image slot="reference" :src="scope.row.img" width="80" height="80"
                              @click="getImgUrl(scope.row.img)"/>
                    <el-image style="width: 250px; height: 250px" :src="scope.row.img" fit="cover"/>
                  </el-popover>
                </template>
              </el-table-column>
              <el-table-column label="商品简介" prop="title"/>
              <el-table-column label="单价" prop="price" width="90" header-align="center" align="right">
                <template slot-scope="scope">
                  <div>￥{{ scope.row.price }}</div>
                </template>
              </el-table-column>
              <el-table-column label="数量" prop="title" width="100">
                <template slot-scope="scope">
                  <div class="amount-warp">
                    <input class="border" @input="cartGoodsAmountChange($event,scope.row)"
                           v-model="scope.row.amount"/>
                    <div class="quick-button">
                      <i class="border el-icon-arrow-up" @click="addAmountCount(scope.row)"></i>
                      <i class="border el-icon-arrow-down"
                         @click="subtractAmountCount(scope.row)"></i>
                    </div>
                  </div>
                </template>
              </el-table-column>
              <el-table-column label="小计" width="90" header-align="center" align="right">
                <template slot-scope="scope">
                  <div>￥{{ (scope.row.price * scope.row.amount).toFixed(2) }}</div>
                </template>
              </el-table-column>
              <el-table-column label="操作" width="80" align="center">
                <template slot-scope="scope">
                  <el-tooltip class="item" effect="dark" content="删除" placement="top">
                    <el-button size="mini" type="danger" icon="el-icon-delete"
                               @click="deleteCartGoods(scope.row)"/>
                  </el-tooltip>
                </template>
              </el-table-column>
            </el-table>
<!--            <div class="cart-option">-->
<!--              <el-button type="danger" @click="batchDeleteCartGoods">删除选中商品</el-button>-->
<!--              <div class="other-info">-->
<!--                <div class="submit">-->
<!--                  &lt;!&ndash;                <van-submit-bar :price="totalPrice*100" :disabled='cartList.length<=0' button-color='#bfa548' button-text="去结算" label='产品总额：'>&ndash;&gt;-->
<!--                  <p class="submitBar">-->
<!--                    <span>继续购物</span>-->
<!--                    <span>去支付</span>-->
<!--                    <span>-->
<!--              共 <b>{{cartList.length}}</b> 件商品,-->
<!--              已选择 <b>{{multipleSelection.length}}</b> 件-->
<!--            </span>-->
<!--                  </p>-->
<!--                  &lt;!&ndash;                </van-submit-bar>&ndash;&gt;-->
<!--                </div>-->
<!--                >-->
<!--              </div>-->
<!--            </div>-->
            <!-- 分页器 -->
            <div class="block" style="margin-top:15px;">
              <el-pagination align='center' @size-change="handleSizeChange"
                             @current-change="handleCurrentChange" :current-page="currentPage"
                             :page-sizes="[1,5,10,20,50,100]" :page-size="pageSize"
                             layout="total, sizes, prev, pager, next, jumper" :total="cartList.length">
              </el-pagination>
            </div>
          </div>
<!--        </el-main>-->
    </div>
<!--  </div>-->
</template>
<script>
  import shop_cart_api from '@/api/order';
  import utilApi from '@/utils/utils'
  import order from "../api/order";
  import sysConfig from '../utils/sysConfig'

  export default {
    data() {
      return {
        activeIndex: '1',
        cartList: [],
        selectGoodsList: [],
        multipleSelection: [],
        select_lines: 0,
        currentPage: 1, // 当前页码
        total: 20, // 总条数
        pageSize: 5, // 每页的数据条数,
        query: {
          user_id: ''
        }
      }
    },
    mounted() {
      //  拉取购物车数据
      //获取用户id
      this.refresh_user();
      this.init_data();
    },
    methods: {
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          // this.user = activeUser;
          // this.username = this.user.username;
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$router.push('/user/login');
          // this.login = false;
          console.log("您尚未登录！")
          this.$message.error("您未登录，请登录后再操作！")
        }
      },
      //解决触发两次handleSelectionChange
      getkey(row) {
        //row.id的id必须存在并且是唯一的值
        return row.id;
        // console.log(row.id);
      },
      //select change
      handleSelectionChange(val) {
        this.multipleSelection = val;
        // this.selectGoodsList = val;
        // this.select_lines = this.multipleSelection.length;
        console.log(this.multipleSelection.length);
      },
      //改变每页显示记录的条数
      handleSizeChange(val) {
        console.log(`每页 ${val} 条`);
        this.currentPage = 1;
        this.pageSize = val;
      },
      handleCurrentChange(val) {
        console.log(`当前页: ${val}`);
        this.currentPage = val;
      },
      //获取图片路径
      getImgUrl(row) {
        console.log(row);
        // console.log(row.img);
        // return row.img;
      },
      created: function () {
        this.total = this.tableData.length;

      },
      init_data() {
        this.query.user_id = utilApi.getCookie("id");
        shop_cart_api.findshopcartlist(this.currentPage, this.pageSize, this.query).then(res => {
          if (res.success) {
            this.cartList = res.queryResult.list;
            // for (let i =0;i<this.cartList.length;i++){
            //   this.cartList[i].img =  this.cartList[i].img
            // }

          } else {
            alert("错误！")
          }
        })
      },
      cartSelectionChange(val) {
        this.multipleSelection = val;
      },
      // 商品数量文本框改变事件
      cartGoodsAmountChange(e, orderInfo) {
        if (e.target.value <= 0) {
          orderInfo.amount = 1
          return this.$message.error('商品数量不能小于0')
        }
      },
      // 商品数量加1
      addAmountCount(orderInfo) {
        ++orderInfo.amount
      },
      // 商品数量减1
      subtractAmountCount(orderInfo) {
        if (orderInfo.amount <= 1) {
          return this.$message.error('商品数量不能小于0')
        }
        --orderInfo.amount
      },
      // 单个删除购物车商品
      deleteCartGoods(row) {
        console.log(row);
        this.$confirm('此操作将移除购物车的商品, 是否继续?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(async () => {
          // 这里调用接口删除的方法、
          order.delshopcart(row.id).then(res => {
            if (res.success) {
              this.$message.success("成功！");
              this.init_data();
            } else {
              alert("失败！")
            }
          })
        }).catch((e) => {
          console.log(e)
          this.$message.info('已取消删除')
        })
      },
      // 批量删除购物车商品
      batchDeleteCartGoods() {
        if (this.multipleSelection.length > 0) {
        } else {
          return this.$message.error('请勾选要移除购物车的商品')
        }
        this.$confirm('此操作将移除勾选的购物车的商品, 是否继续?', '提示', {
          confirmButtonText: '确定',
          cancelButtonText: '取消',
          type: 'warning'
        }).then(async () => {
          // 这里调用接口删除的方法
        }).catch((e) => {
          console.log(e)
          this.$message.info('已取消删除')
        })
      },
      handleSelect(key, keyPath) {
        console.log(key, keyPath);
      }
    },
    computed: { //存在缓存，建议不经常的变化的在次操作
      //计算总价
      cartTotalPrice() {
        let sum = 0
        this.multipleSelection.forEach(item => {
          sum += item.price * item.amount
        })
        // 因为要保留小数点后面两位，所以要toFixed(2)
        return sum.toFixed(2);
        // return 0.0;
      },
    }
  }
</script>

<style scoped>
  /** {*/
  /*  box-sizing: border-box;*/
  /*  margin: 0;*/
  /*  padding: 0;*/
  /*}*/

  /*#ShopCart {*/
  /*  position: absolute;*/
  /*  display: flex;*/
  /*  top: 0;*/
  /*  left: 0;*/
  /*  width: 100%;*/
  /*  height: 100%;*/
  /*  !* background-color: #faffe5; *!*/
  /*}*/

  /*.el-header {*/
  /*  background-color: #cccccc;*/
  /*  color: #333;*/
  /*  text-align: center;*/
  /*  height: 5%;*/
  /*  line-height: 25px;*/
  /*}*/

  /*.el-main {*/
  /*  !* background-color: #00ffff; *!*/
  /*  text-align: center;*/
  /*  width: 100%;*/
  /*  height: 95%;*/
  /*}*/

  .el-main > div {
    width: 90%;
    margin: 0px auto;
    padding-top: 20px;
    /* background-color: #0000FF; */
  }

  .el-container {
    width: 100%;
    height: 100%;
    padding: 0;
    margin: 0;
  }

  .el-header > ul {
    position: absolute;
    right: 5px;
  }

  .el-header > ul > li {
    float: left;
    list-style: none;
    margin: 5px;
    user-select: none;
  }

  .el-header > ul > li:not(:first-child):hover {
    color: red;
    text-decoration: underline;
  }

  .el-avatar {
    position: absolute;
    left: -30px;
    top: 2px;
    width: 33px;
    height: 30px;
    color: #42B983;
    /* border: 1px solid #0000FF; */
  }

  .el-avatar--icon {
    font-size: 35px;
  }

  input[type="search"] {
    width: 600px;
    height: 35px;
    font-size: 15px;
    outline: none;
    border: 2px solid #0000FF;
    border-radius: 5px;
  }

  .el-main > div > p > .el-button {
    width: 60px;
    height: 35px;
    font-size: 15px;
    margin-bottom: 20px;
  }

  .cart-option {
    position: relative;
    height: 31px;
    /* font-size: 50px; */
    background-color: #c3c3c3;
    border: 1px solid transparent;
  }

  .cart-option > .el-button {
    position: absolute;
    left: 5px;
    top: 2px;
    height: 25px;
    line-height: 25px;
  }

  .other-info {
    position: absolute;
    display: flex;
    float: right;
    margin-right: 0px;
    left: 900px;
  }

  .other-info > .el-button {
    position: absolute;
    right: -50px;
    top: 2px;
    height: 25px;
    line-height: 25px;
  }

  .amount-warp {
    display: flex;
  }

  .amount-warp > input {
    width: 50px;
    height: 31px;
    line-height: 30px;
    padding-left: 10px;
    outline: none;
  }

  .amount-warp > .quick-button > i {
    display: block;
    width: 30px;
    height: 16px;
    border-left: none;
    text-align: center;
    line-height: 16px;
    cursor: pointer;
  }

  .border {
    border: 1px solid #a3a3a3;
  }

  .common {
    margin-right: 20PX;
  }

  .item {
    width: 50px;
    height: 30px;
  }

  .total-num {
    color: #FF0000;
  }

  .total-price {
    color: #FF0000;
    font-weight: 800;
  }
</style>
