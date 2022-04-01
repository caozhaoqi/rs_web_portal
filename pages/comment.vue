<template>

  <div class="layui-fulid" id="house-login" style="height: 1200px">
    <div class="layui-form" style="width: 600px; height: 1200px">
      <p>即将完成！ </p>
      <el-form-item label="支付价格">
        <el-input v-model="form.goods_count_price"></el-input>
      </el-form-item>
      <el-form-item label="维修数目">
        <el-input v-model="form.order_amount_total"></el-input>
      </el-form-item>
      <el-form ref="form" :model="form" label-width="160px">
        <el-form-item label="支付渠道">
          <el-select v-model="form.pay_channel" placeholder="请选择物品种类" @change="select">
            <el-option
              v-for="(item,index) in radioList"
              :key="index"
              :label="item.label"
              :value="item.value">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="备注">
          <el-input  type="textarea" v-model="form.content"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button type="primary" @click="onSubmit">确认信息</el-button>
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
          }
        ],
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();

    },
    methods: {
      select(id) {
        this.id.id = id;
      },
      init_data() {
        this.form.goodsid = this.$route.params.goods_id;
        this.form.address_id = this.$route.params.address_id;
        this.form.user_id = utils.getCookie("id");
        // this.form.express_name = ""
      },

      transformTimestamp(timestamp) {

        let a = new Date(timestamp).getTime();

        const date = new Date(a);

        const Y = date.getFullYear() + '-';

        const M = (date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) : date.getMonth() + 1) + '-';

        const D = (date.getDate() < 10 ? '0' + date.getDate() : date.getDate()) + '  ';

        const h = (date.getHours() < 10 ? '0' + date.getHours() : date.getHours()) + ':';

        const m = (date.getMinutes() < 10 ? '0' + date.getMinutes() : date.getMinutes());
        const s = (date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds());

        // const s = date.getSeconds(); // 秒

        const dateString = Y + M + D + h + m + s;

        // console.log('dateString', dateString); // > dateString 2021-07-06 14:23

        return dateString;

      },
      update_fix_user(id) {
        //更新维修人员信息
        // this.form2.fix_goods_id = this.form.goodsid;
        userApi.update_fix_user_api(id, this.form).then(res => {
          if (res.success) {
            this.$message.success('更新成功')
            this.$router.push('/comment')
          } else {
            this.$message.error('更新失败')
          }
        })
      },
      create_expreess() {
        this.form.goods_id = this.form.goodsid;
        orderApi.addExpress(this.form).then(res => {
          if (res.success) {
            this.$message.success('物流信息添加成功')
          } else {
            this.$message.error('物流信息添加失败')
          }
        })
      },
      onSubmit() {

        this.update_fix_user(this.id);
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
