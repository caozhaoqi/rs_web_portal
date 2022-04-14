<template>

  <div class="layui-main"  style="height: 400px">
    <div class="layui-form" style="width: 800px; height: 400px">
      <h1 style="margin-top: 30px;margin-bottom: 30px;margin-left: 540px">即将完成！ </h1>
      <el-form ref="form" :model="form" label-width="400px">
        <el-form-item label="支付价格">
          <el-input v-model="form.goods_count_price"></el-input>
        </el-form-item>
        <el-form-item label="维修数目">
          <el-input v-model="form.order_amount_total"></el-input>
        </el-form-item>
        <!--      -->
        <el-form-item label="支付渠道">
          <el-select v-model="form.pay_channel" placeholder="请选择支付渠道" @change="select">
            <el-option
              v-for="(item,index) in radioList"
              :key="index"
              :label="item.name"
              :value="item.name">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注">
          <el-input type="textarea" v-model="form.content"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button style="margin-left: 160px" type="primary" @click="onSubmit">确认信息</el-button>
          <!--          <el-button>取消</el-button>-->
        </el-form-item>
      </el-form>
      <!--      </el-form>-->
    </div>
  </div>
</template>

<!--</template>-->

<script>
  import userApi from '@/api/users'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import orderApi from "../api/order";

  export default {
    data() {
      return {
        form: {
          goods_count_price: null,
          order_status: '10006', //支付成功更新订单状态
          order_settlement_status: '10006',
          pay_channel: '', //支付渠道
          order_amount_total: '', //订单总数
          content: ''
        },
        goods_id: '',
        fix_user_id: '',
        radioList: [{
          name: '支付宝',
          disabled: false
        },
          {
            name: '微信',
            disabled: false
          },
          {
            name: '银联',
            disabled: false
          },
          {
            name: '现金',
            disabled: false
          },

        ],
        id: '',
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();

    },
    methods: {
      select(id) {
        this.form.pay_channel = id;
      },
      init_data() {
        this.form.goods_id = this.$route.params.goods_id;
        this.fix_user_id = this.$route.params.fix_user_id;
        this.id = this.$route.params.order_id;
      },
      update_order(id) {

        // this.form2.fix_goods_id = this.form.goodsid;
        // this.id =
        orderApi.update_order_api(id, this.form).then(res => {
          if (res.success) {
            this.$message.success('更新成功')
            this.$router.push({
              name: 'comment',
              params: {
                fix_user_id: this.fix_user_id,
              }
            })
          } else {
            this.$message.error('更新失败')
          }
        })
      },

      onSubmit() {

        this.update_order(this.id);
        //3创建物流信息

      }
    }


  }
</script>
<style>
  .avatar-uploader .el-upload {
    border: 1px dashed #d9d9d9;
    border-radius: 6px;
    cursor: pointer;
    position: relative;
    overflow: hidden;
  }

  .avatar-uploader .el-upload:hover {
    border-color: #409EFF;
  }

  .avatar-uploader-icon {
    font-size: 28px;
    color: #8c939d;
    width: 178px;
    height: 178px;
    line-height: 178px;
    text-align: center;
  }

  .avatar {
    width: 178px;
    height: 178px;
    display: block;
  }
</style>
