<template>

  <div class="layui-main" style="height: 400px">
    <div class="layui-form" style="width: 1000px; height: 400px">
      <h1 style="margin-top: 30px;margin-bottom: 30px;margin-left: 410px">确认您的回收物品信息! </h1>
      <el-table
        :data="tableData"
        :props="tableData"
        style="width: 100%">
        <el-table-column
          prop="label"
          label="项目"
          width="500">
        </el-table-column>
        <el-table-column
          prop="value"
          label="内容"
          width="500">
        </el-table-column>
      </el-table>
      <el-button type="primary" style="margin-top: 20px;margin-left: 480px" @click="onSubmit"> 提交信息</el-button>
    </div>
  </div>

</template>

<script>
  import userApi from '@/api/user'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import orderApi from "../api/order";

  export default {
    data() {
      return {
        form: {
          goods_id: '',
          goods_name: '',
          goods_count_price: '',
          user_id: '',
          product_count: '',
          address_id: '',
          express_name: '',
          delivey_time: '',
          type: 'recycle_goods'
        },
        tableData: [
          {
            label: '物品名：',
            value: 'this.form.goods_name'
          },
          {
            label: '快递员：',
            value: 'this.form.express_name'
          },
          {
            label: '预约时间：',
            value: 'this.form.delivey_time'
          }, {
            label: '总价格：',
            value: 'this.form.goods_count_price'
          },
        ]
      }
    },
    created() {
      this.init_data();
    },
    methods: {
      onSubmit() {
        this.form.deliver_time = this.transformTimestamp(this.form.deliver_time);
        orderApi.addOrder(this.form).then(res => {
          if (res.success) {
            alert("确认成功！")
            this.$router.push('/')
          }
        })
      },
      transformTimestamp(timestamp) {

        let a = new Date(timestamp).getTime();

        const date = new Date(a);

        const Y = date.getFullYear() + '-';

        const M = (date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) : date.getMonth() + 1) + '-';

        const D = (date.getDate() < 10 ? '0' + date.getDate() : date.getDate()) + '  ';

        const h = (date.getHours() < 10 ? '0' + date.getHours() : date.getHours()) + ':';

        const m = (date.getMinutes() < 10 ? '0' + date.getMinutes() : date.getMinutes()) + ':';

        const s = (date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds());

        // const s = date.getSeconds(); // 秒

        const dateString = Y + M + D + h + m + s;

        // console.log('dateString', dateString); // > dateString 2021-07-06 14:23

        return dateString;
      },
      init_data() {
        this.form.goods_id = this.$route.query.goods_id;
        this.form.goods_name = this.$route.query.goods_name;
        this.form.goods_count_price = this.$route.query.goods_count_price;
        this.form.product_count = this.$route.query.product_count;
        this.form.user_id = utils.getCookie("id");
        this.form.address_id = this.$route.query.address_id;
        this.form.delivey_time = this.$route.query.express_time;
        this.form.express_name = this.$route.query.express_name;
        // console.log(this.form)
        // this.tableData[0].label = "";
        this.tableData[0].value = this.form.goods_name;
        // this.tableData[1].label = "";
        this.tableData[1].value = this.form.express_name;
        // this.tableData[2].label = "";
        this.tableData[2].value = this.form.delivey_time;
        // this.tableData[3].label = "";
        this.tableData[3].value = this.form.goods_count_price;
        // console.log(this.tableData)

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
