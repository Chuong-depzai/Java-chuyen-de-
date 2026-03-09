<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Search User - AIPO</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🔍 User management</h1>
        </div>

        <div class="content">
            <!-- ============ SIDEBAR ============ -->
            <div class="sidebar">
                <h3>📋 Danh Sách Quản Lý</h3>
                <nav class="menu">
                    <ul>
                        <li><a href="#" onclick="alert('Basic Information')">Basic information</a></li>
                        <li><a href="#" onclick="alert('Import')">Import</a></li>
                        <li class="active">
                            <a href="${pageContext.request.contextPath}/user/search">User management</a>
                        </li>
                        <li><a href="#" onclick="alert('Department management')">Department management</a></li>
                        <li><a href="#" onclick="alert('Position management')">Position management</a></li>
                        <li><a href="#" onclick="alert('Equipment management')">Equipment management</a></li>
                        <li><a href="#" onclick="alert('Application management')">Application management</a></li>
                        <li><a href="#" onclick="alert('Workflow management')">Workflow management</a></li>
                        <li><a href="#" onclick="alert('Time card management')">Time card management</a></li>
                        <li><a href="#" onclick="alert('Access rights management')">Access rights management</a></li>
                        <li><a href="#" onclick="alert('Event Log Management')">Event Log Management</a></li>
                    </ul>
                </nav>
            </div>

            <!-- ============ MAIN CONTENT ============ -->
            <div class="main">
                <div class="section-header">
                    <h2>User management</h2>
                </div>

                <!-- ============ SEARCH & BUTTONS ============ -->
                <div class="search-section">
                    <button class="btn-add-user" onclick="openAddUserModal()">
                        🟠 To add a user
                    </button>

                    <div class="search-controls">
                        <div class="search-box">
                            <input type="text" id="searchInput" placeholder="Search" onkeyup="handleSearchKeyup(event)">
                            <button onclick="searchUsers()" class="btn-search">Search</button>
                        </div>

                        <div class="buttons-group">
                            <button onclick="handlePrevious()" class="btn-previous">< Previous</button>
                            <button onclick="loadAllUsers()" class="btn-all">to disable</button>
                            <button onclick="handleNext()" class="btn-next">to change the order of the user ></button>
                        </div>
                    </div>
                </div>

                <!-- ============ USER TABLE ============ -->
                <div class="table-section">
                    <table id="userTable" class="user-table">
                        <thead>
                            <tr>
                                <th><input type="checkbox" id="selectAll" onclick="toggleSelectAll()"></th>
                                <th>State</th>
                                <th>username</th>
                                <th>name</th>
                                <th>Department name</th>
                                <th>Title</th>
                            </tr>
                        </thead>
                        <tbody id="userList">
                            <!-- Data được load từ JavaScript -->
                            <c:if test="${empty users}">
                                <tr>
                                    <td colspan="6" class="text-center">Chưa có dữ liệu</td>
                                </tr>
                            </c:if>
                            <c:forEach var="user" items="${users}" varStatus="status">
                                <tr>
                                    <td><input type="checkbox" class="user-checkbox" value="${user.userId}"></td>
                                    <td>Effectiveness</td>
                                    <td>${user.loginName}</td>
                                    <td>${user.firstName} ${user.lastName}</td>
                                    <td>-</td>
                                    <td>-</td>
                                </tr>
                            </c:forEach>
                        </tbody>
                    </table>
                </div>

                <!-- ============ ACTION BUTTONS ============ -->
                <div class="action-buttons">
                    <button onclick="removeUsers()" class="btn-action">Remove</button>
                    <button onclick="enableUsers()" class="btn-action">to enable</button>
                    <button onclick="disableUsers()" class="btn-action">to disable</button>
                    <button onclick="changeOrder()" class="btn-action">to change the order of the user</button>

                    <!-- Pagination Info -->
                    <div class="pagination-info">
                        <span id="paginationText">1 - ?/?</span>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ============ MODAL THÊM NGƯỜI DÙNG (Copy từ index.jsp) ============ -->
    <div id="addUserModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeAddUserModal()">&times;</span>
            <h2>✏️ Add User</h2>

            <form id="addUserForm">
                <div class="form-row">
                    <div class="form-group">
                        <label>Login name <span class="required">(必須)</span></label>
                        <input type="text" id="loginName" name="loginName" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Password <span class="required">(必須)</span></label>
                        <input type="password" id="passwordValue" name="passwordValue" required>
                    </div>
                    <div class="form-group">
                        <label>Password confirmation <span class="required">(必須)</span></label>
                        <input type="password" id="passwordConfirm" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Name <span class="required">(必須)</span></label>
                        <input type="text" id="firstName" name="firstName" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Last Name <span class="required">(必須)</span></label>
                        <input type="text" id="lastName" name="lastName" required>
                    </div>
                </div>

                <div class="form-row">
                    <div class="form-group">
                        <label>Email <span class="required">(必須)</span></label>
                        <input type="email" id="email" name="email" required>
                    </div>
                </div>

                <div class="form-actions">
                    <button type="button" onclick="submitAddUserForm()" class="btn-add">Adding</button>
                    <button type="button" onclick="closeAddUserModal()" class="btn-close">Close</button>
                </div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
    <script>
        // Khi trang load xong, tự động load danh sách người dùng
        document.addEventListener('DOMContentLoaded', function() {
            loadAllUsers();
        });

        // Hàm load tất cả người dùng
        function loadAllUsers() {
            document.getElementById('searchInput').value = '';
            searchUsers();
        }

        // Hàm xử lý Enter key trong search box
        function handleSearchKeyup(event) {
            if (event.key === 'Enter') {
                searchUsers();
            }
        }

        // Hàm Previous
        function handlePrevious() {
            alert('Previous page');
        }

        // Hàm Next
        function handleNext() {
            alert('Next page');
        }

        // Hàm Remove Users
        function removeUsers() {
            const checkedBoxes = document.querySelectorAll('.user-checkbox:checked');
            if (checkedBoxes.length === 0) {
                alert('Vui lòng chọn người dùng');
                return;
            }
            
            if (confirm('Bạn có chắc muốn xóa?')) {
                checkedBoxes.forEach(box => {
                    const userId = box.value;
                    deleteUser(userId);
                });
            }
        }

        // Hàm Enable Users
        function enableUsers() {
            alert('Enable selected users');
        }

        // Hàm Disable Users
        function disableUsers() {
            alert('Disable selected users');
        }

        // Hàm Change Order
        function changeOrder() {
            alert('Change order of users');
        }

        // Toggle Select All
        function toggleSelectAll() {
            const selectAllCheckbox = document.getElementById('selectAll');
            const userCheckboxes = document.querySelectorAll('.user-checkbox');
            
            userCheckboxes.forEach(checkbox => {
                checkbox.checked = selectAllCheckbox.checked;
            });
        }
    </script>
</body>
</html>
