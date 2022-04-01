<template>

  <div class="layui-fulid" id="house-login" style="height: 1200px">
    <div class="layui-form" style="width: 600px; height: 1200px">
      <p>进一步确认您的信息! </p>

      <el-form ref="form" :model="form" label-width="80px">

        <el-form-item label="选择你的地址信息">
          <el-select v-model="form.address_select_id" placeholder="请选择回收物品种类">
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

        <el-form-item label="选择快递员">
          <el-select v-model="form.deliver_user_id" placeholder="请选择回收物品种类">
            <!--           <div v-for="(item,index) in category" :key="index">-->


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

        <el-form-item label="选择时间">
          <el-date-picker type="datetime" v-model="form.delivey_time"></el-date-picker>
        </el-form-item>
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
          <el-button type="primary" @click="onSubmit">立即创建</el-button>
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

  export default {
    data() {
      return {
        picmax: 1,//最大上传文件的数量
        uploadval: {fileTag: "recycle_img", businessKey: "businesskey", metadata: "metadata"},
        fileList: [],
        imgSrc: '',
        form: {
          delivey_time: '',
          user_id: '',
          address_select_id:'',
          goodsid: '',
          express_name: '',
          is_express: '',
          deliver_user_id: '',
          goods_name: '',
          express_no: '', //快递单号
          goods_count_price: '',
          type: 'recycle_goods'
        },
        category: [],
        category2:[],
        imageUrl: '',
        goods_id: ''
      }
    },
    created() {
      //  初始化用户数据
      this.init_data();
     this.get_user_address();
    // 快递员
      this.get_deliver_user();
    },
    methods: {
      init_data(){
        this.form.goodsid = this.$route.params.goods_id;
        this.form.goods_name = this.$route.params.goods_name;
        this.form.goods_count_price = this.$route.params.goods_count_price;
        this.form.count = this.$route.params.product_count;
        this.form.user_id = utils.getCookie("id");
        console.log(this.form)
        // this.form.express_name = ""
      },
      get_user_address(){
        userApi.get_user_address_api(utils.getCookie("id")).then(res => {
          if (res.success) {
            this.category = res.queryResult.list;
            // console.log(this.category.length)
            for (let i = 0; i < this.category.length ; i++){
              this.category[i].label = res.queryResult.list[i].address_name;
              this.category[i].value = res.queryResult.list[i].id;
            }
          }
        })
      },
      get_deliver_user(){
        userApi.get_deliver_user_api().then(res => {
          if (res.success) {
            this.category2 = res.queryResult.list;
            // console.log(this.category.length)
            for (let i = 0; i < this.category2.length ; i++){
              this.category2[i].label = res.queryResult.list[i].name;
              this.category2[i].value = res.queryResult.list[i].id;
            }
            // console.log(this.category)
          }
        })
      },
      transformTimestamp(timestamp){

        let a = new Date(timestamp).getTime();

        const date = new Date(a);

        const Y = date.getFullYear() + '-';

        const M = (date.getMonth() + 1 < 10 ? '0' + (date.getMonth() + 1) : date.getMonth() + 1) + '-';

        const D = (date.getDate() < 10 ? '0'+date.getDate() : date.getDate()) + '  ';

        const h = (date.getHours() < 10 ? '0'+date.getHours() : date.getHours()) + ':';

        const m = (date.getMinutes() <10 ? '0'+date.getMinutes() : date.getMinutes()) ;

        const s = (date.getSeconds() < 10 ? '0' + date.getSeconds() : date.getSeconds());

        // const s = date.getSeconds(); // 秒

        const dateString = Y + M + D + h + m + s;

        // console.log('dateString', dateString); // > dateString 2021-07-06 14:23

        return dateString;

      },
      onSubmit() {
        // console.log('submit!');
        //  提交物品信息
        this.form.delivey_time = this.transformTimestamp(this.form.delivey_time);

        orderApi.addExpress(this.form).then(res => {
          if (res.success) {
            this.$message.success("添加成功！")
            // this.goods_id = res.recycleGoods.id;
            this.$router.push({
              name: 'recycle_submit',
              params: {
                goods_id: this.form.goodsid,
                goods_name: this.form.goods_name,
                goods_count_price: this.form.goods_count_price,
                product_count: this.form.count,
                express_time: this.form.delivey_time,
                address_id: this.form.address_select_id,
                express_name: this.form.express_name

              }
            })
          }
        })
      },
      rejectupload() {
        this.$message.error("最多上传" + this.picmax + "个图片");
      },
      //在上传前设置上传请求的数据
      setuploaddata() {

      },
      handleupload(index, row) {
        // this.fileList = [];
        // this.fileList.pull({name: 'pic', url: '', fileId: ''})


      },
      //删除图片
      handleRemove(file, fileList) {
        // console.log(file);
        //调用服务端去删除课程图片信息，如果返回false，前端停止删除
        //异步调用
        return new Promise((resolve, rejct) => {

        });
      },
      //上传成功的钩子方法
      handleSuccess(response, file, fileList) {
        // console.log(response);
//        alert('上传成功')
        //调用保存图片信息
        //从response得到新的图片文件的地址
        if (response.success) {
          let fileId = response.fileSystem.fileId;
          this.form.goods_src = fileId;
          // this.pic.userid = localStorage.getItem('user_id');
          // this.pic.goodsid = this.goods_id;

        }

      },
      //上传失败执行的钩子方法
      handleError(err, file, fileList) {
        this.$message.error('上传失败');
        //清空文件队列
        this.fileList = []
      },
      imageuploaded(res) {
        // console.log(res)
        this.fileList = [];
      },
      uploadImage() {
        //https://www.zdyouxian.com/api/img/group1/M00/00/02/rB8AQ2JFWVmAYIqVAAEYLbJqd7s643.jpg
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
