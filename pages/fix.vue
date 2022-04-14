<template>

  <div class="layui-main" style="height: 500px">
    <div class="layui-form" style="width: 800px;height: 500px">
      <h1 style="margin-top: 20px;margin-bottom: 31px;margin-left: 530px">物品寄修 </h1>

      <el-form ref="form" :model="form" label-width="400px">
        <el-form-item label="产品名称">
          <el-input v-model="form.name"></el-input>
        </el-form-item>

        <el-form-item label="维修方式">
          <el-select v-model="form.fix_function" value-key="label" placeholder="请选择维修方式"
                     @change="applicantTypes(form.fix_function)">
            <el-option
              v-for="item in category2"
              :key="item.value"
              :label="item.label"
              :value="item.value">
            </el-option>
            <!--            <el-option label="区域二" value="beijing"></el-option>-->
            <!--           </div>-->
          </el-select>
        </el-form-item>
        <el-form-item label="选择预约时间">
          <el-date-picker type="datetime" v-model="form.deliver_time"></el-date-picker>
        </el-form-item>
        <el-form-item label="选择地址信息">
          <el-select ref="sel" v-model="form.address_id" placeholder="请选择地址信息" @change="select">
            <!--                       <div v-for="(item,index) in category" :key="index">-->


            <el-option
              v-for="(item,index) in category"
              :key="index"
              :label="item.label"
              :value="item.value">
            </el-option>
            <!--            <el-option label="区域二" value="beijing"></el-option>-->
            <!--           </div>-->
          </el-select>
        </el-form-item>


        <el-form-item label="联系方式">
          <el-input v-model="form.phone"></el-input>
        </el-form-item>
        <el-form-item label="备注">
          <el-input v-model="form.content"></el-input>
        </el-form-item>
        <el-form-item>
          <el-button style="margin-left: 140px" type="primary" @click="onSubmit">确认信息</el-button>
          <!--          <el-button>取消</el-button>-->
        </el-form-item>
      </el-form>
    </div>
  </div>

</template>

<script>
  import userApi from '@/api/users'
  import {setUser} from '@/utils/auth'
  import manageApi from "../api/manage";
  import utils from "../utils/utils";
  import orderApi from "../api/order";
  import utilApi from "../utils/utils";

  export default {
    data() {
      return {
        form: {
          name: '',
          submit_id: '',
          fix_function: '',
          phone: '',
          deliver_time: '',
          address: '',
          content: ''
        },
        category: [],
        category2: [
          {
            value: '线上寄修',
            label: '线上寄修'
          },
          {
            value: '到店维修',
            label: '到店维修'
          }
        ],
        imageUrl: '',
        goods_id: ''
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();
      this.get_user_address();
    },
    mounted() {
      //判断用户是否登录
      this.refresh_user();
    },
    methods: {
      select(val) {

        let obj = {};
        obj = this.category.find((item) => {
          return item.id === val;
        });
        // this.wareHouseVO2.goodsLocationName = obj.locationName;
        // console.log(obj)
        this.form.address_id = obj.id;
        this.form.address = obj.label;//当前选中的select框的值
       // console.log(obj.name)
      },
      applicantTypes(label) {
        // console.log(label)
        this.form.fix_function = label;
      },
      refresh_user: function () {

        let activeUser = utilApi.getActiveUser();
        if (activeUser) {
          // this.login_show = true;

          this.user = activeUser;
          this.username = this.user.username;
          // this.get_user_id();
          // this.$router.push('/');
        } else {
          this.$message.error("您未登录，请登录后再操作！")
          this.$router.push('/user/login');
          // this.login = false;
          // console.log("您尚未登录！")
        }
      },
        init_data() {

        // this.form.express_name = ""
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
      onSubmit() {
        // console.log('submit!');
        this.form.submit_id = utils.getCookie("id");
        //  提交物品信息
        this.form.deliver_time = this.transformTimestamp(this.form.deliver_time);

        // console.log(this.form)
        manageApi.add_fix_goods(this.form).then(res => {
          if (res.success) {
            this.$message.success("添加成功！")
            this.goods_id = res.fixGoods.id;
            this.$router.push({
              name: 'fix_detail',
              params: {
                goods_id: this.goods_id,
                address_id: this.form.address_id,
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
