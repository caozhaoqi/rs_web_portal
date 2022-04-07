<template>

  <div id="house-login" style="margin-top: -120px; height: 1150px">
    <div class="layui-form" style="width: 1224px; height: 1150px">
      <p>我捐赠的物品  </p>
        <el-table
          stripe
          :data="tableData"
          border
          style="width: 100%">
          <el-table-column
            fixed
            prop="id"
            label="物品id"
            width="350">
          </el-table-column>
          <el-table-column
            fixed
            prop="name"
            label="物品名"
            width="250">
          </el-table-column>
          <el-table-column
            prop="count"
            label="物品总数"
            width="220">
          </el-table-column>
          <el-table-column
            prop="create_time"
            label="捐赠时间"
            width="260">
          </el-table-column>
          <el-table-column
            fixed="right"
            label="操作"
            width="100">
            <template slot-scope="scope">
              <el-button @click="handleClick(scope.row)" type="text" size="small">查看</el-button>
            </template>
          </el-table-column>

        </el-table>
      <div class="pagination">
        <el-pagination
          @size-change="handleSizeChange"
          @current-change="handleCurrentChange"
          :current-page="pageParam.page"
          :page-sizes="[10, 20, 30, 40]"
          :page-size="10"
          layout="total, sizes, prev, pager, next, jumper"
          :total="pageParam.total">
        </el-pagination>
      </div>

    </div>

  </div>

</template>

<script>
  import orderApi from '../api/order'
  import utilApi from '../utils/utils'
  import manage from "../api/manage";
  import home from "../api/home";
  export default {
    data(){
      return {
        pageParam:{
          page:1,
          size:10,
          total:0,
        },
        type:'',
        query:{
          user_id:''
        },
        tableData: []
      }
    },
    created(){
      this.init_data()
    },
    methods: {
      handleSizeChange(val) {
        // console.log(`每页 ${val} 条`);
        this.pageParam.size = val;
        this.init_data();
      },
      handleCurrentChange(val) {
        this.pageParam.page = val;
        this.init_data();
      },
      init_data(){
      //  获取用户id
       this.query.user_id =  utilApi.getCookie("id");
       home.get_donate(this.pageParam.page,this.pageParam.size,this.query.user_id).then(res => {
         if (res.success){
           this.tableData = res.queryResult.list;
           this.pageParam.total = res.queryResult.total;
           for (let i = 0; i < this.tableData.length ; i++){
             this.tableData[i].create_time = this.transformTimestamp(this.tableData[i].create_time);
           }
         } else {
           this.$message.error("网络错误！")
         }
       })
      },
      handleClick(row) {
        console.log(row);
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

    }
  }
</script>
<style>
  .pagination {
    margin: 20px 0;
    text-align: left;
    width: 2px;
  }

</style>
