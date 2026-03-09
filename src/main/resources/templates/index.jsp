<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>AIPO - Trang Chủ</title>
    <link rel="stylesheet" href="${pageContext.request.contextPath}/css/style.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1>🏢 AIPO - Hệ Thống Quản Lý Nhân Sự</h1>
            <p>Assignment Intelligent Portal Office</p>
        </div>

        <div class="content">
            <!-- ============ SIDEBAR (MENU BÊN TRÁI) ============ -->
            <div class="sidebar">
                <h3>📋 Danh Sách Quản Lý</h3>
                <nav class="menu">
                    <ul>
                        <!-- Nút Basic Information -->
                        <li><a href="#" onclick="alert('Basic Information')">Basic information</a></li>
                        
                        <!-- Nút Import -->
                        <li><a href="#" onclick="alert('Import')">Import</a></li>
                        
                        <!-- Nút User Management (Active) -->
                        <li class="active">
                            <a href="${pageContext.request.contextPath}/user/index">User management</a>
                        </li>
                        
                        <!-- Nút Department management -->
                        <li><a href="#" onclick="alert('Department management')">Department management</a></li>
                        
                        <!-- Nút Position management -->
                        <li><a href="#" onclick="alert('Position management')">Position management</a></li>
                        
                        <!-- Nút Equipment management -->
                        <li><a href="#" onclick="alert('Equipment management')">Equipment management</a></li>
                        
                        <!-- Nút Application management -->
                        <li><a href="#" onclick="alert('Application management')">Application management</a></li>
                        
                        <!-- Nút Workflow management -->
                        <li><a href="#" onclick="alert('Workflow management')">Workflow management</a></li>
                        
                        <!-- Nút Time card management -->
                        <li><a href="#" onclick="alert('Time card management')">Time card management</a></li>
                        
                        <!-- Nút Access rights management -->
                        <li><a href="#" onclick="alert('Access rights management')">Access rights management</a></li>
                        
                        <!-- Nút Event Log Management -->
                        <li><a href="#" onclick="alert('Event Log Management')">Event Log Management</a></li>
                    </ul>
                </nav>
            </div>

            <!-- ============ MAIN CONTENT ============ -->
            <div class="main">
                <div class="section-header">
                    <h2>User management</h2>
                </div>

                <div class="section-content">
                    <!-- Nút "To add a user" -->
                    <button class="btn-add-user" onclick="openAddUserModal()">
                        🟠 To add a user
                    </button>
                    
                    <!-- Information Box -->
                    <div class="info-box">
                        <h3>Basic information</h3>
                        <div class="info-content">
                            <p><strong>Access from the house:</strong></p>
                            <p>It is the address to access from the house to the "Aipo". The house of the user, please contact us to this address.</p>
                            <p><strong>Aipo site (in-house)</strong> Http : / / 1.57.7 .200 .80 /</p>
                            <button class="btn-edit">To edit</button>
                        </div>
                    </div>

                    <div class="info-box">
                        <h3>Access outside the company</h3>
                        <div class="info-content">
                            <p><strong>The address for accessing the "Aipo" from outside the company.</strong> The user of the outside, please contact us to this address.</p>
                            <p><strong>Aipo site (Outside)</strong></p>
                            <button class="btn-edit">To edit</button>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- ============ MODAL THÊM NGƯỜI DÙNG ============ -->
    <div id="addUserModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeAddUserModal()">&times;</span>
            <h2>✏️ Add User</h2>

            <form id="addUserForm">
                <!-- Row 1: Login Name -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Login name <span class="required">(必須)</span></label>
                        <input type="text" id="loginName" name="loginName" required placeholder="Login name">
                        <small id="loginNameError" class="error"></small>
                    </div>
                </div>

                <!-- Row 2: Password -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Password <span class="required">(必須)</span></label>
                        <input type="password" id="passwordValue" name="passwordValue" required placeholder="Password">
                    </div>

                    <div class="form-group">
                        <label>Password (for confirmation) <span class="required">(必須)</span></label>
                        <input type="password" id="passwordConfirm" name="passwordConfirm" required placeholder="Password confirmation">
                    </div>
                </div>

                <!-- Row 3: Name -->
                <div class="form-row">
                    <div class="form-group">
                        <label>name <span class="required">(必須)</span></label>
                        <input type="text" id="firstName" name="firstName" required placeholder="Name: Furigana)">
                    </div>
                </div>

                <!-- Row 4: Name: Furigana -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Name: Furigana <span class="required">(必須)</span></label>
                        <input type="text" id="lastName" name="lastName" required placeholder="Last Name">
                    </div>
                </div>

                <!-- Row 5: Email -->
                <div class="form-row">
                    <div class="form-group">
                        <label>email address <span class="required">(必須)</span></label>
                        <input type="email" id="email" name="email" required placeholder="Email address">
                        <small id="emailError" class="error"></small>
                    </div>
                </div>

                <!-- Row 6: Phone Numbers -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Telephone number (outside line) <span class="text-info">(卅) te numbers)</span></label>
                        <input type="text" placeholder="-">
                    </div>

                    <div class="form-group">
                        <label>Telephone number (extension) <span class="text-info">(内)yphen (-) or single-byte number)</span></label>
                        <input type="text" placeholder="">
                    </div>
                </div>

                <!-- Row 7: Mobile Phone -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Telephone number (mobile) <span class="text-info">(卅) te numbers)</span></label>
                        <input type="text" placeholder="-">
                    </div>
                </div>

                <!-- Row 8: Mobile Email -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Mobile e-mail address <span class="text-info">(必Phonumber)</span></label>
                        <input type="email" placeholder="">
                    </div>
                </div>

                <!-- Row 9: Mug Shot (Upload ảnh) -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Mug shot</label>
                        <button type="button" class="btn-add-file">Add File</button>
                        <small>Please add the department on the left side.</small>
                    </div>
                </div>

                <!-- Row 10: Department -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Department</label>
                        <div class="department-selector">
                            <div class="left-panel">
                                <label>Department:</label>
                                <select id="departmentList">
                                    <option>Test department</option>
                                    <option>TEST2 group</option>
                                </select>
                            </div>
                            <div class="buttons">
                                <button type="button" class="btn-small">></button>
                                <button type="button" class="btn-small"><</button>
                            </div>
                            <div class="right-panel">
                                <label>Department List:</label>
                                <select id="selectedDepartment" multiple>
                                    <option>Test department</option>
                                    <option>TEST2 group</option>
                                </select>
                                <button type="button" class="btn-delete">Delete</button>
                            </div>
                        </div>
                    </div>
                </div>

                <!-- Row 11: Position -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Position</label>
                        <select id="positionId" name="positionId">
                            <option>Not specified</option>
                            <option>The new input</option>
                        </select>
                    </div>
                </div>

                <!-- Row 12: Administrative privileges -->
                <div class="form-row">
                    <div class="form-group">
                        <label>Administrative privileges</label>
                        <input type="checkbox" id="isAdmin" name="isAdmin">
                        <label for="isAdmin">To administrator</label>
                    </div>
                </div>

                <!-- Buttons -->
                <div class="form-actions">
                    <button type="button" onclick="submitAddUserForm()" class="btn-add">🟠 Adding</button>
                    <button type="button" onclick="closeAddUserModal()" class="btn-close">Close</button>
                </div>
            </form>
        </div>
    </div>

    <script src="${pageContext.request.contextPath}/js/script.js"></script>
</body>
</html>
