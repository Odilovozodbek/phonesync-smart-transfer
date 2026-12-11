const planButton = document.querySelector("#planButton");
const planResult = document.querySelector("#planResult");

planButton?.addEventListener("click", () => {
  const selected = [...document.querySelectorAll(".planner input:checked")]
    .map((item) => item.parentElement.textContent.trim());
  planResult.textContent = selected.length
    ? "Tanlangan toifalar: " + selected.join(", ") + ". Bu faqat mahalliy reja; ma’lumotlar yuborilmadi."
    : "Davom etish uchun kamida bitta ma’lumot turini tanlang.";
});
