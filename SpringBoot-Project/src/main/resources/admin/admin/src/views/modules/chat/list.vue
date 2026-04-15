<template>
  <div class="main-content">
    <div v-if="!showFlag">
      <div class="table-content">
        <el-table
          :data="dataList"
          border
          v-loading="dataListLoading"
          style="width: 100%;"
        >
          <el-table-column prop="ask" header-align="center" align="center" sortable label="消息内容">
            <template slot-scope="scope">
              {{ scope.row.ask || scope.row.reply || '回复记录' }}
            </template>
          </el-table-column>
          <el-table-column
            prop="reply"
            header-align="center"
            align="center"
            sortable
            label="状态"
            width="150"
          >
            <template slot-scope="scope">
              <el-tag v-if="scope.row.ask && scope.row.isreply == 1" type="warning">未回复</el-tag>
              <el-tag v-else-if="scope.row.ask" type="success">已回复</el-tag>
              <el-tag v-else type="info">回复记录</el-tag>
            </template>
          </el-table-column>
          <el-table-column
            fixed="right"
            header-align="center"
            align="center"
            width="150"
            label="操作"
          >
            <template slot-scope="scope">
              <el-button
                type="text"
                icon="el-icon-edit"
                size="small"
                @click="addOrUpdateHandler(scope.row)"
              >回复</el-button>
            </template>
          </el-table-column>
        </el-table>
        <el-pagination
          @size-change="sizeChangeHandle"
          @current-change="currentChangeHandle"
          :current-page="pageIndex"
          :page-sizes="[10, 20, 50, 100]"
          :page-size="pageSize"
          :total="totalPage"
          layout="total, sizes, prev, pager, next, jumper"
          class="pagination-content"
        ></el-pagination>
      </div>
    </div>
    <add-or-update v-else :parent="this" ref="addOrUpdate"></add-or-update>
  </div>
</template>

<script>
import AddOrUpdate from "./chat-add-or-update";

export default {
  data() {
    return {
      searchForm: {},
      dataList: [],
      pageIndex: 1,
      pageSize: 10,
      totalPage: 0,
      dataListLoading: false,
      showFlag: false,
      dataListSelections: [],
      inter: null
    };
  },
  created() {
    this.startPolling();
    this.getDataList();
  },
  beforeDestroy() {
    this.stopPolling();
  },
  components: {
    AddOrUpdate
  },
  methods: {
    startPolling() {
      this.stopPolling();
      this.inter = window.setInterval(() => {
        this.getDataList();
      }, 10000);
    },
    stopPolling() {
      if (this.inter) {
        window.clearInterval(this.inter);
        this.inter = null;
      }
    },
    getDataList() {
      this.dataListLoading = true;
      this.$http({
        url: this.$api.chatpage,
        method: "get",
        params: {
          page: this.pageIndex,
          limit: this.pageSize,
          sort: "addtime"
        }
      }).then(({ data }) => {
        if (data && data.code === 0) {
          this.dataList = data.data.list || [];
          this.totalPage = data.data.total || 0;
        } else {
          this.dataList = [];
          this.totalPage = 0;
        }
        this.dataListLoading = false;
      }).catch(() => {
        this.dataList = [];
        this.totalPage = 0;
        this.dataListLoading = false;
      });
    },
    sizeChangeHandle(val) {
      this.pageSize = val;
      this.pageIndex = 1;
      this.getDataList();
    },
    currentChangeHandle(val) {
      this.pageIndex = val;
      this.getDataList();
    },
    addOrUpdateHandler(row) {
      this.showFlag = true;
      this.stopPolling();
      this.$nextTick(() => {
        this.$refs.addOrUpdate.init(row.userid);
      });
    }
  }
};
</script>

<style lang="scss" scoped>
</style>
