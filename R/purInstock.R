#' 采购入库数据同步任务生成生成器界面
#'
#' @param colTitles  主页标题
#' @param widthRates 左右比例
#' @param func_left 左函数
#' @param func_right 右函数
#' @param tabTitle 标题
#' @param func_bottom  下面一栏
#'
#' @return 返回值
#' @import tsui
#' @export
#'
#' @examples
#' purInstockUI()
purInstockUI <- function(tabTitle ='BYD采购入库同步',
                            colTitles =c('操作区域','操作区域','显示区域'),
                            widthRates =c(6,6,12),
                            func_left = purInstockUI_left,
                            func_right =purInstockUI_right,
                            func_bottom = purInstockUI_bottom
) {

  #三栏式设置，可以复制
  res = tsui::uiGen3(tabTitle = tabTitle,colTitles =colTitles,widthRates = widthRates,func_left = func_left,func_right = func_right,func_bottom = func_bottom )
  return(res)

}





#' 请输入文件
#'
#' @return 返回值
#' @export
#'
#' @examples
#' purInstockUI_left()
purInstockUI_left <- function() {


  res <- tagList(


    tsui::uiTemplate(templateName = 'BYD采购入库上传模板'),
    tsui::mdl_file(id = 'text_purInstock_upload',label ='上传文件' ),


    shiny::actionButton(inputId = 'btn_purInstock_upload',label = '上传文件')



  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' purInstockUI_bottom()
purInstockUI_right <- function() {
  res <- tagList(

    tsui::mdl_dateRange(id ='text_purInstock_daterange',label = '创建日期-日期范围' ),

    shiny::actionButton(inputId = 'btn_purInstock_view',label = '按日期查询'),

    tsui::mdl_download_button(id = 'dl_purInstock',label = '下载查询记录到EXCEL'),


  )
  return(res)

}


#' 生成区域
#'
#' @return 返回值
#' @export
#'
#' @examples
#' purInstockUI_bottom()
purInstockUI_bottom <- function() {
  res <- tagList(
    tsui::uiScrollX(tsui::mdl_dataTable(id = 'purInstock_resultView',label ='结果显示' ))

  )
  return(res)

}
