const hamBurger = document.querySelector(".toggle-btn");

hamBurger.addEventListener("click", function () {
  document.querySelector("#sidebar").classList.toggle("expand");
});

// nút xóa sản phẩm 

document.addEventListener('DOMContentLoaded', function () {
  const deleteButtons = document.querySelectorAll('.btn-delete');
  deleteButtons.forEach(button => {
      button.addEventListener('click', function () {
          console.log("đã ấn vào nút nàyyyyyyyy");  // Kiểm tra xem nút xóa có được nhấn không
          
          const deleteModal = new bootstrap.Modal(document.getElementById('deleteModal'));
          deleteModal.show();

          const rowToDelete = this.closest('tr');

          document.getElementById('confirmDeleteBtn').addEventListener('click', function () {
              console.log("Confirm delete button clicked!");  // Kiểm tra khi nhấn đồng ý
              rowToDelete.remove();
              deleteModal.hide();
          });
      });
  });
});




