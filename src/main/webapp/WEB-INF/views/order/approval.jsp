<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="jakarta.tags.core" %>
<!DOCTYPE html>

<html
  lang="en"
  class="light-style layout-menu-fixed"
  dir="ltr"
  data-theme="theme-default"
  data-assets-path="../assets/"
  data-template="vertical-menu-template-free"
>
  <head>
    <meta charset="utf-8" />
    <meta
      name="viewport"
      content="width=device-width, initial-scale=1.0, user-scalable=no, minimum-scale=1.0, maximum-scale=1.0"
    />

    <title>Dashboard - Analytics | Sneat - Bootstrap 5 HTML Admin Template - Pro</title>

    <meta name="description" content="" />

    <!-- Favicon -->
    <link rel="icon" type="image/x-icon" href="../assets/img/favicon/favicon.ico" />

    <!-- Fonts -->
    <link rel="preconnect" href="https://fonts.googleapis.com" />
    <link rel="preconnect" href="https://fonts.gstatic.com" crossorigin />
    <link
      href="https://fonts.googleapis.com/css2?family=Public+Sans:ital,wght@0,300;0,400;0,500;0,600;0,700;1,300;1,400;1,500;1,600;1,700&display=swap"
      rel="stylesheet"
    />

    <!-- Icons. Uncomment required icon fonts -->
    <link rel="stylesheet" href="/vendor/fonts/boxicons.css" />

    <!-- Core CSS -->
    <link rel="stylesheet" href="/vendor/css/core.css" class="template-customizer-core-css" />
    <link rel="stylesheet" href="/vendor/css/theme-default.css" class="template-customizer-theme-css" />
    <link rel="stylesheet" href="/css/demo.css" />

    <!-- Vendors CSS -->
    <link rel="stylesheet" href="/vendor/libs/perfect-scrollbar/perfect-scrollbar.css" />

    <link rel="stylesheet" href="/vendor/libs/apex-charts/apex-charts.css" />

    <!-- Page CSS -->

    <!-- Helpers -->
    <script src="/vendor/js/helpers.js"></script>

    <!--! Template customizer & Theme config files MUST be included after core stylesheets and helpers.js in the <head> section -->
    <!--? Config:  Mandatory theme config file contain global vars & default theme options, Set your preferred theme option in this file.  -->
    <script src="/js/config.js"></script>
  </head>

  <body>
    <!-- Layout wrapper -->
    <div class="layout-wrapper layout-content-navbar">
      <div class="layout-container">
        <!-- Menu -->
		<c:import url="/WEB-INF/views/template/aside.jsp"></c:import>
        <!-- / Menu -->

        <!-- Layout container -->
        <div class="layout-page">
          <!-- Content wrapper -->
          <div class="content-wrapper">
            
            <!-- Content -->	
            <div class="container-xxl flex-grow-1 container-p-y">
              <div class="row">
            	<div class="row mb-4">
				  <div class="col">
				    <h4 class="fw-bold">
				      <span class="text-muted fw-light">발주 관리 /</span> 발주 승인
				    </h4>
				  </div>
				</div>
				
				<div class="d-flex justify-content-end gap-2 mb-3">
				  <button class="btn btn-success"
				          onclick="approveOrder('PO20231201')">
				    <i class="bx bx-check-circle me-1"></i> 승인
				  </button>
				
				  <button class="btn btn-warning"
				          onclick="rejectOrder('PO20231201')">
				    <i class="bx bx-x-circle me-1"></i> 반려
				  </button>
				
				  <button class="btn btn-outline-danger"
				          onclick="cancelOrder('PO20231201')">
				    <i class="bx bx-trash me-1"></i> 취소
				  </button>
				</div>
				
				<div class="card">
				  <h5 class="card-header">발주 승인 요청</h5>
				
				  <div class="card-body p-0">
				    <div class="table-responsive">
				      <table class="table table-hover table-bordered mb-4 text-center align-middle">
				        <thead class="table-light">
						  <tr>
						    <th style="width:40px;">
						      <input type="checkbox" id="checkAll">
						    </th>
						    <th>발주번호</th>
						    <th>상품명</th>
						    <th>수량</th>
						    <th>금액</th>
						    <th>거래처코드</th>
						    <th>요청자</th>
						    <th>상태</th>
						    <th>반려사유</th>
						  </tr>
						</thead>
						<tbody>
						  <tr>
						    <td>
						      <input type="checkbox"
						             class="order-check"
						             value="PO20231201">
						    </td>
						    <td>PO202312010001</td>
						    <td>2023.12.01</td>
				            <td></td>
				            <td class="text-end">15,000,000</td>
				        	<td>12854215</td>
				            <td>1122333</td>
				            <td>
				              <span class="badge bg-label-warning">요청</span>
				            </td>
				            <td></td>
						  </tr>
						  <tr>
						    <td>
						      <input type="checkbox"
						             class="order-check"
						             value="PO20231202">
						    </td>
						    <td>RO202312020001</td>
						    <td>2023.12.01</td>
				            <td>2023.12.02</td>
				            <td class="text-end">2,500,000</td>
				            <td>17854785</td>
				            <td>1122333</td>
				            <td>
				              <span class="badge bg-label-success">승인완료</span>
				            </td>
				            <td></td>
						  </tr>
						  <tr>
						    <td>
						      <input type="checkbox"
						             class="order-check"
						             value="PO20231201">
						    </td>
						    <td>PO202312020002</td>
						    <td>2023.12.01</td>
				            <td></td>
				            <td class="text-end">10,000,000</td>
				        	<td>12854215</td>
				            <td>1122334</td>
				            <td>
				              <span class="badge bg-label-danger">반려</span>
				            </td>
				            <td>재고 부족</td>
						  </tr>
						</tbody>
				      </table>
				    </div>
				  </div>
				</div>
				
				<!-- 발주 상세 영역 -->
				<div class="card mt-4">
				  <h5 class="card-header">
				    선택된 발주 상세
				    <span class="text-muted ms-2">(발주번호: PO202312010001)</span>
				  </h5>
				
				  <div class="table-responsive">
				    <table class="table table-bordered table-hover mb-4">
				      <thead class="table-light">
				        <tr>
				          <th>상품코드</th>
				          <th>상품명</th>
				          <th>수량</th>
				          <th>단가</th>
				          <th>금액</th>
				        </tr>
				      </thead>
				
				      <tbody id="orderDetailBody">
				        <!-- 더미 데이터 (발주 1건) -->
				        <tr>
				          <td>ITM-001</td>
				          <td>원두 1kg</td>
				          <td class="text-end">20</td>
				          <td class="text-end">25,000</td>
				          <td class="text-end">500,000</td>
				        </tr>
				        <tr>
				          <td>ITM-002</td>
				          <td>시럽 바닐라</td>
				          <td class="text-end">10</td>
				          <td class="text-end">18,000</td>
				          <td class="text-end">180,000</td>
				        </tr>
				        <tr>
				          <td>ITM-003</td>
				          <td>종이컵 16oz</td>
				          <td class="text-end">2,000</td>
				          <td class="text-end">120</td>
				          <td class="text-end">240,000</td>
				        </tr>
				        <tr>
				          <td>ITM-004</td>
				          <td>컵홀더</td>
				          <td class="text-end">1,500</td>
				          <td class="text-end">80</td>
				          <td class="text-end">120,000</td>
				        </tr>
				        <tr>
				          <td>ITM-005</td>
				          <td>냅킨</td>
				          <td class="text-end">3,000</td>
				          <td class="text-end">30</td>
				          <td class="text-end">90,000</td>
				        </tr>
				      </tbody>
				    </table>
				  </div>
				</div>
            <!-- / Content -->

            <!-- Footer -->
            <c:import url="/WEB-INF/views/template/footer.jsp"></c:import>
            <!-- / Footer -->

            <div class="content-backdrop fade"></div>
          <!-- Content wrapper -->
        </div>
        <!-- / Layout page -->
      </div>

      <!-- Overlay -->
      <div class="layout-overlay layout-menu-toggle"></div>
    </div>
    <!-- / Layout wrapper -->

    <!-- Core JS -->
    <!-- build:js assets/vendor/js/core.js -->
    <script src="/vendor/libs/jquery/jquery.js"></script>
    <script src="/vendor/libs/popper/popper.js"></script>
    <script src="/vendor/js/bootstrap.js"></script>
    <script src="/vendor/libs/perfect-scrollbar/perfect-scrollbar.js"></script>

    <script src="/vendor/js/menu.js"></script>
    <!-- endbuild -->

    <!-- Vendors JS -->
    <script src="/vendor/libs/apex-charts/apexcharts.js"></script>

    <!-- Main JS -->
    <script src="/js/main.js"></script>

    <!-- Page JS -->
    <script src="/js/dashboards-analytics.js"></script>

    <!-- Place this tag in your head or just before your close body tag. -->
    <script async defer src="https://buttons.github.io/buttons.js"></script>
  </body>
</html>
