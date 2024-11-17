const hamBurger = document.querySelector(".toggle-btn");

hamBurger.addEventListener("click", function () {
  document.querySelector("#sidebar").classList.toggle("expand");
});
// Lắng nghe sự kiện click vào nút dropdown
document.querySelector('.dropdown-btn').addEventListener('click', function() {
  // Tìm phần tử .dropdown và toggle class 'show'
  document.querySelector('.dropdown').classList.toggle('show');
});
