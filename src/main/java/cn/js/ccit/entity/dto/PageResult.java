package cn.js.ccit.entity.dto;

import java.util.List;

public class PageResult<T> {
    private List<T> data;       // 当前页数据
    private Long total;          // 总记录数
    private Integer page;        // 当前页码
    private Integer pageSize;    // 每页条数
    private Integer totalPages;  // 总页数

    public PageResult() {}

    public PageResult(List<T> data, Long total, Integer page, Integer pageSize) {
        this.data = data;
        this.total = total;
        this.page = page;
        this.pageSize = pageSize;
        this.totalPages = (int) Math.ceil((double) total / pageSize);
    }

    public List<T> getData() { return data; }
    public void setData(List<T> data) { this.data = data; }
    public Long getTotal() { return total; }
    public void setTotal(Long total) { this.total = total; }
    public Integer getPage() { return page; }
    public void setPage(Integer page) { this.page = page; }
    public Integer getPageSize() { return pageSize; }
    public void setPageSize(Integer pageSize) { this.pageSize = pageSize; }
    public Integer getTotalPages() { return totalPages; }
    public void setTotalPages(Integer totalPages) { this.totalPages = totalPages; }
}