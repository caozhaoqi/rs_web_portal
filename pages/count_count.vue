<template>

  <div class="layui-main" style="height: 600px">
    <div class="layui-form" style="width: 800px; height: 600px">
      <h1 style="margin-top: 50px;margin-left:400px; margin-bottom: 40px">兑换所选择的物品！ {{goods_name}} </h1>

<!--      <p> </p>-->
      <!-- 填写表单数据 同步物品数量 同步用户积分 同步物流信息-->
      <el-form ref="form" :model="form" label-width="350px">
        <el-form-item label="用户名">
          <el-input v-model="form.name"></el-input>
        </el-form-item>
        <el-form-item label="选择地址信息">
          <el-select v-model="form.address_select_id" placeholder="选择地址信息">
            <!--           <div v-for="(item,index) in category" :key="index">-->
            <el-option
              v-for="item in category"
              :key="item.value"
              :label="item.label"
              :value="item.value">
            </el-option>
            <!--            <el-option label="区域二" value="beijing"></el-option>-->
            <!--           </div>-->
          </el-select>
        </el-form-item>
        <el-form-item label="物品名">
          <el-input disabled v-model="goods_name"></el-input>
        </el-form-item>
        <el-form-item label="物品数量">
          <el-input v-model="form.goods_count" @change="handleChange" :min="1" :max="goods_count"
                    label="点击选择需要的个数"></el-input>
        </el-form-item>
        <el-form-item label="获取方式">
          <el-input v-model="form.is_express" @change="handleChange" :min="1" :max="goods_count"
                    label="点击选择需要的个数"></el-input>
        </el-form-item>
        <el-form-item label="物流公司名">
          <el-input v-model="form.express_name" @change="handleChange" :min="1" :max="goods_count"
                    label="点击选择需要的个数"></el-input>
        </el-form-item>
        <el-form-item label="备注">
          <el-input type="textarea" v-model="form.desc"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button style="margin-left: 150px" type="primary" @click="onSubmit">立即兑换</el-button>
          <!--          <el-button>取消</el-button>-->
        </el-form-item>
      </el-form>

    </div>
  </div>

</template>

<script>
  import userApi from '../api/users'
  import {setUser} from '@/utils/auth'
  import utils from "../utils/utils";
  import points from "../api/points";
  import order from "../api/order";

  export default {
    data() {
      return {
        form: {
          name: '',
          count: '',
          goods_count: '',
          address_select_id: '',
          desc: '',
          userid: '',
          goodsid: '',
          is_express: '',
          express_name: '',
          type: 'goods_grade',
          user_id: ''
        },
        goods_name: '',
        category: [],
        goods_count: 0,
        goods_id: ''
      }

    },
    created() {
      // 接收其他数据
      this.goods_count = this.$route.query.goods_count;
      this.goods_name = '' + this.$route.query.goods_name;
      this.goods_id = this.$route.query.goods_id;
      this.form.userid = utils.getCookie("id");
      this.get_user_address();
    },
    methods: {
      handleChange(value) {
        // console.log(value);
        this.form.count = value;
      },
      update_goods() {
        points.update_goods_count_api(this.form.userid, this.form).then(res => {
          if (res.success) {
            //更新物品积分信息
            this.update_goods_count();
          } else {
            this.$message.error(res.message)
          }
        })
      },
      add_express() {
        order.addExpress(this.form).then(res => {
          if (res.success) {
            this.$message.success("兑换成功，即将开始运输！");
            this.$router.push("count")
          } else {
            this.$message.error("兑换失败，请重试:" + res.message)
          }
        })

      },
      update_goods_count() {
        points.update_goods_grade_api(this.goods_id, this.form).then(res => {
          if (res.success) {
            //创建物流信息
            this.add_express();
          } else {
            this.$message.error(res.message)
          }
        })
      },
      onSubmit() {
        //处理需要传递的数据
        this.form.user_id = this.form.userid;
        this.form.goodsid = this.goods_id;
        this.form.count = this.form.goods_count;
        //首先用户积分信息
        this.update_goods();
        // console.log('submit!');
      },
      get_user_address() {
        userApi.get_user_address_api(utils.getCookie("id")).then(res => {
          if (res.success) {
            this.category = res.queryResult.list;
            // console.log(this.category.length)
            for (let i = 0; i < this.category.length; i++) {
              this.category[i].label = res.queryResult.list[i].address_name;
              this.category[i].value = res.queryResult.list[i].id;
            }
          }
        })
      },

    }
  }
</script>
