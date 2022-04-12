<template>

  <div class="layui-main" style="margin-top: 20px; height: 650px">
    <div class="layui-form" style="width: 1224px; height: 650px">
      <p style="margin-bottom: 20px">我的订单  </p>
        <el-table
          stripe
          :data="tableData"
          border
          style="width: 100%">
          <el-table-column
            fixed
            prop="id"
            label="订单id"
            width="150">
          </el-table-column>
          <el-table-column
            fixed
            prop="recycleGoods.name"
            label="物品名"
            width="150">
          </el-table-column>
          <el-table-column
            prop="order_amount_total"
            label="物品总数"
            width="120">
          </el-table-column>
          <el-table-column
            prop="order_status"
            label="订单状态"
            width="120">
          </el-table-column>
          <el-table-column
            prop="type"
            label="订单类型"
            width="120">
          </el-table-column>
          <el-table-column
            prop="pay_channel"
            label="支付渠道"
            width="120">
          </el-table-column>
          <el-table-column
            prop="goods_count_price"
            label="总价"
            width="100">
          </el-table-column>
          <el-table-column
            prop="delivey_time"
            label="成交时间"
            width="160">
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
       orderApi.findorderlist(this.pageParam.page,this.pageParam.size,this.query).then(res => {
         if (res.success){
           this.tableData = res.queryResult.list;
           this.pageParam.total = res.queryResult.total;
           for (let i = 0; i < this.tableData.length ; i++){
             manage.get_dict_code(this.tableData[i].order_status).then(res => {
               if (res.success){
                 this.tableData[i].order_status = res.dictionary.content;
                 this.tableData[i].type = res.dictionary.type;
               }else {
                 this.$message.error("网络错误")
               }
             })
           }
         } else {
           this.$message.error("网络错误！")
         }
       })
      },
      handleClick(row) {
        console.log(row);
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
