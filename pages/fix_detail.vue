<template>

  <div class="layui-main"  style="height: 600px">
    <div class="layui-form" style="width: 1000px; height: 800px">
      <h1 style="margin-left: 20px;margin-top: 20px;margin-bottom: 20px">进一步填写您的物流信息！ </h1>
      <el-form ref="form" :model="form" label-width="200">
        <el-form-item label="维修人员">
          <el-select v-model="form.fix_user_id" placeholder="请选择维修人员" @change="select">
            <el-option
              v-for="(item,index) in category"
              :key="index"
              :label="item.label"
              :value="item.value">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="快递员">
          <el-select v-model="form.deliver_user_id" placeholder="请选择快递员">
            <!--                       <div v-for="(item,index) in category" :key="index">-->


            <el-option
              v-for="(item,index) in category2"
              :key="index"
              :label="item.label"
              :value="item.value">
            </el-option>
          </el-select>
        </el-form-item>
        <el-form-item label="选择快递或到店时间">
          <el-date-picker type="datetime" v-model="form.delivey_time"></el-date-picker>
        </el-form-item>
        <!--      <el-form ref="form" :model="form" label-width="80px">-->
<!--        <el-form-item label="产品名称">-->
<!--          <el-input v-model="form.name"></el-input>-->
<!--        </el-form-item>-->


        <el-form-item label="寄送方式">
          <el-input v-model="form.is_express"></el-input>
        </el-form-item>
        <el-form-item label="快递单号">
          <el-input v-model="form.express_no"></el-input>
        </el-form-item>
        <el-form-item label="快递公司">
          <el-input v-model="form.express_name"></el-input>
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
          user_id: '', //用户id
          goods_id: '', //物品id
          address_id: '', //dizhi
          //order_id:'',//订单id
          goodsid: '',
          goods_count_price: 0, //订单总价
          delivey_time: '', //快递预约时间
          express_name: '',
          order_status: '10001',
          order_settlement_status: '10001',
          //维修用户名
          is_express: '', //寄送方式
          express_no: '', //快递单号
          deliver_user_id: '', //快递员id
          type: 'fix_goods' //生成物流类型
        },
        category: [],
        category2: [],
        imageUrl: '',
        goods_id: '',
        id: {
          id: ''
        },
        form2: {
          fix_goods_id: ''
        }
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();
      this.get_fix_user();
      this.get_deliver_user();

    },
    methods: {
      select(id) {
        this.id.id = id;
        this.get_fix_user_status();
      },
      init_data() {
        this.form.goodsid = this.$route.params.goods_id;

        this.form.address_id = this.$route.params.address_id;
        this.form.user_id = utils.getCookie("id");
        // this.form.express_name = ""
        // console.log(this.form)
      },
      get_fix_user() {
        userApi.get_fix_user_api().then(res => {
          if (res.success) {
            this.category = res.queryResult.list;
            // console.log(this.category.length)
            for (let i = 0; i < this.category.length; i++) {
              this.category[i].label = res.queryResult.list[i].name;
              this.category[i].value = res.queryResult.list[i].id;
            }
          }
        })
      },
      get_deliver_user() {
        userApi.get_deliver_user_api().then(res => {
          if (res.success) {
            this.category2 = res.queryResult.list;
            // console.log(this.category.length)
            for (let i = 0; i < this.category.length; i++) {
              this.category2[i].label = res.queryResult.list[i].name;
              this.category2[i].value = res.queryResult.list[i].id;
            }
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

        const m = (date.getMinutes() < 10 ? '0' + date.getMinutes() : date.getMinutes())+ ':';
        const s = (date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds());

        // const s = date.getSeconds(); // 秒

        const dateString = Y + M + D + h + m + s;

        // console.log('dateString', dateString); // > dateString 2021-07-06 14:23

        return dateString;

      },
      get_fix_user_status() {

        // console.log(this.id)
        // 1 查询维修人员信息
        userApi.get_fix_user_by_id_api(this.id).then(res => {
          if (res.success) {
            if (res.fixUser.fix_goods_id == 'null' || res.fixUser.fix_goods_id == '' || res.fixUser.goods_id == null) {
              this.$message.success("维修人员空闲，可选择!")

            } else {
              this.$message.error("维修人员繁忙，请重新选择！")
            }
          }
        })
      },
      update_fix_user(id) {
        //更新维修人员信息
        this.form2.fix_goods_id = this.form.goodsid;
        // console.log(this.form2)
        userApi.update_fix_user_api(id, this.form2.fix_goods_id).then(res => {
          if (res.success) {
            // this.$message.success('更新成功')
          } else {
            this.$message.error('更新失败')
          }
        })
      },
      create_expreess() {
        this.form.goods_id = this.form.goodsid;
        orderApi.addExpress(this.form).then(res => {
          if (res.success) {
            // this.$message.success('物流信息添加成功')
          } else {
            this.$message.error('物流信息添加失败')
          }
        })
      },
      onSubmit() {
        // console.log('submit!');
        /**
         * 提交维修物品信息
         * 1.确认选择维修人员空闲
         * 2.分配维修人员 更新维修人员状态为繁忙
         * 3.创建快递物流信息
         * 4.创建订单信息
         * 5.页面跳转 传递数据
         * **/

        //2  更新下述操作
        this.update_fix_user(this.id);
        //3创建物流信息
        this.create_expreess()
        //4.创建订单信息


        this.form.deliver_time = this.transformTimestamp(this.form.deliver_time);

        orderApi.addOrder(this.form).then(res => {
          if (res.success) {
            this.$message.success("添加成功！")
            // this.goods_id = res.recycleGoods.id;
            this.$router.push({
              name: 'fix_finish',
              params: {
                goods_id: this.form.goods_id,
                fix_user_id: this.id.id,
                order_id: res.orderList.id,
              }
            })
          }
        })
      },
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
