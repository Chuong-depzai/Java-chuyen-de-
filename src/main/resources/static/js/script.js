/* ====================================================================== */
/* FILE: script.js */
/* VỊ TRÍ: src/main/resources/static/js/script.js */
/* MỤC ĐÍCH: Chức năng AJAX, xử lý sự kiện, tương tác với server */
/* ====================================================================== */

// ========== MODAL FUNCTIONS ==========

/**
 * Mở Modal thêm người dùng
 */
function openAddUserModal() {
    document.getElementById('addUserModal').style.display = 'block';
    // Reset form khi mở
    document.getElementById('addUserForm').reset();
}

/**
 * Đóng Modal thêm người dùng
 */
function closeAddUserModal() {
    document.getElementById('addUserModal').style.display = 'none';
}

/**
 * Đóng modal khi click ngoài modal content
 */
window.onclick = function(event) {
    const modal = document.getElementById('addUserModal');
    if (event.target == modal) {
        modal.style.display = 'none';
    }
}

// ========== FORM FUNCTIONS ==========

/**
 * Submit form thêm người dùng
 */
function submitAddUserForm() {
    // Lấy các field từ form
    const loginName = document.getElementById('loginName').value;
    const passwordValue = document.getElementById('passwordValue').value;
    const passwordConfirm = document.getElementById('passwordConfirm').value;
    const firstName = document.getElementById('firstName').value;
    const lastName = document.getElementById('lastName').value;
    const email = document.getElementById('email').value;
    
    // Validate
    if (!loginName || !passwordValue || !firstName || !lastName || !email) {
        alert('Vui lòng điền đầy đủ thông tin!');
        return;
    }
    
    if (passwordValue !== passwordConfirm) {
        alert('Mật khẩu không khớp!');
        return;
    }
    
    // Validate email
    if (!isValidEmail(email)) {
        alert('Email không hợp lệ!');
        return;
    }
    
    // Prepare form data
    const formData = new FormData();
    formData.append('loginName', loginName);
    formData.append('passwordValue', passwordValue);
    formData.append('firstName', firstName);
    formData.append('lastName', lastName);
    formData.append('email', email);
    
    // Send POST request
    fetch('/AIPO/user/save', {
        method: 'POST',
        body: formData
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            alert('Thêm người dùng thành công!');
            closeAddUserModal();
            // Reload danh sách
            searchUsers();
        } else {
            alert('Lỗi: ' + data.message);
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Có lỗi xảy ra!');
    });
}

// ========== SEARCH FUNCTIONS ==========

/**
 * Tìm kiếm người dùng theo tên đăng nhập
 */
function searchUsers() {
    const searchInput = document.getElementById('searchInput').value.trim();
    
    // Prepare data
    const data = new URLSearchParams();
    data.append('loginName', searchInput);
    
    // Send POST request
    fetch('/AIPO/user/searchByName', {
        method: 'POST',
        headers: {
            'Content-Type': 'application/x-www-form-urlencoded',
        },
        body: data
    })
    .then(response => response.json())
    .then(users => {
        updateUserTable(users);
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Có lỗi khi tìm kiếm!');
    });
}

/**
 * Cập nhật bảng người dùng với dữ liệu từ server
 */
function updateUserTable(users) {
    const tbody = document.getElementById('userList');
    
    if (!tbody) {
        console.error('Table body not found');
        return;
    }
    
    // Clear old data
    tbody.innerHTML = '';
    
    if (users.length === 0) {
        tbody.innerHTML = '<tr><td colspan="6" class="text-center">Không tìm thấy người dùng</td></tr>';
        return;
    }
    
    // Add new rows
    users.forEach(function(user) {
        const row = document.createElement('tr');
        row.innerHTML = `
            <td><input type="checkbox" class="user-checkbox" value="${user.userId}"></td>
            <td>Effectiveness</td>
            <td>${escapeHtml(user.loginName)}</td>
            <td>${escapeHtml(user.firstName)} ${escapeHtml(user.lastName)}</td>
            <td>-</td>
            <td>-</td>
        `;
        tbody.appendChild(row);
    });
    
    // Update pagination info
    updatePaginationInfo(users.length);
}

/**
 * Cập nhật thông tin pagination
 */
function updatePaginationInfo(count) {
    const paginationText = document.getElementById('paginationText');
    if (paginationText) {
        paginationText.textContent = `1 - ${count}/${count}`;
    }
}

// ========== DELETE FUNCTIONS ==========

/**
 * Xóa người dùng theo ID
 */
function deleteUser(userId) {
    if (!confirm('Bạn có chắc muốn xóa?')) {
        return;
    }
    
    fetch(`/AIPO/user/delete/${userId}`, {
        method: 'DELETE'
    })
    .then(response => response.json())
    .then(data => {
        if (data.success) {
            alert('Xóa thành công!');
            searchUsers(); // Reload danh sách
        } else {
            alert('Lỗi khi xóa!');
        }
    })
    .catch(error => {
        console.error('Error:', error);
        alert('Có lỗi xảy ra!');
    });
}

/**
 * Xóa các người dùng được chọn
 */
function removeUsers() {
    const checkedBoxes = document.querySelectorAll('.user-checkbox:checked');
    
    if (checkedBoxes.length === 0) {
        alert('Vui lòng chọn người dùng để xóa!');
        return;
    }
    
    if (!confirm(`Bạn có chắc muốn xóa ${checkedBoxes.length} người dùng?`)) {
        return;
    }
    
    // Xóa từng người dùng
    let deleted = 0;
    checkedBoxes.forEach(function(checkbox) {
        const userId = checkbox.value;
        fetch(`/AIPO/user/delete/${userId}`, {
            method: 'DELETE'
        })
        .then(() => {
            deleted++;
            if (deleted === checkedBoxes.length) {
                alert('Xóa thành công!');
                searchUsers(); // Reload danh sách
            }
        });
    });
}

// ========== UTILITY FUNCTIONS ==========

/**
 * Escape HTML để tránh XSS attack
 */
function escapeHtml(text) {
    if (!text) return '';
    const map = {
        '&': '&amp;',
        '<': '&lt;',
        '>': '&gt;',
        '"': '&quot;',
        "'": '&#039;'
    };
    return text.replace(/[&<>"']/g, m => map[m]);
}

/**
 * Validate email
 */
function isValidEmail(email) {
    const re = /^[^\s@]+@[^\s@]+\.[^\s@]+$/;
    return re.test(email);
}

/**
 * Toggle Select All checkbox
 */
function toggleSelectAll() {
    const selectAllCheckbox = document.getElementById('selectAll');
    const userCheckboxes = document.querySelectorAll('.user-checkbox');
    
    if (selectAllCheckbox) {
        userCheckboxes.forEach(checkbox => {
            checkbox.checked = selectAllCheckbox.checked;
        });
    }
}

/**
 * Handle Search input Enter key
 */
function handleSearchKeyup(event) {
    if (event.key === 'Enter') {
        event.preventDefault();
        searchUsers();
    }
}

// ========== STUB FUNCTIONS (Chưa implement) ==========

function enableUsers() {
    alert('Chức năng Enable Users - Chưa implement');
}

function disableUsers() {
    alert('Chức năng Disable Users - Chưa implement');
}

function changeOrder() {
    alert('Chức năng Change Order - Chưa implement');
}

function handlePrevious() {
    alert('Chức năng Previous - Chưa implement');
}

function handleNext() {
    alert('Chức năng Next - Chưa implement');
}

function loadAllUsers() {
    document.getElementById('searchInput').value = '';
    searchUsers();
}

// ========== INIT ON PAGE LOAD ==========

/**
 * Chạy khi trang load xong
 */
document.addEventListener('DOMContentLoaded', function() {
    console.log('AIPO Application loaded!');
    
    // Load danh sách người dùng mặc định (nếu là trang searchUser)
    if (document.getElementById('userList')) {
        loadAllUsers();
    }
});