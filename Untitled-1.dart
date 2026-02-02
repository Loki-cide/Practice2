const track = document.getElementById("image-track");

Math.min(nextpercentage, 0);
Math.max(nextpercentage, -100);

window.onmousedown = e => {
  track.dataset.onmouseDownAt = e.clientX;
};
window.onmouseup = () => {
  track.dataset.mouseDounAt = "0";
  track.dataset.prevPercentage = track.dataset.percentage;
};

window.onmousemove = e => {
  if (track.dataset.mouseDounAt === "0") return;

  const mouseDelta = parseFloat(track.dataset.mouseDounAt) - e.clientX;
    maxDelta = window.innerWidth / 2;

  const percentage = (mouseDelta / maxDelta) * -100;
    nextpercentage = parseFloat(track.dataset.prevPercentage)  + percentage;

  track.dataset.percentage = nextpercentage;

  track.style.transform = `translate(${nextpercentage}%, -50%)`;

  for (const image of track.getElementsByClassName("image")){
  image.style.objectposition= `${nextpercentage}% 50%`;
  }
}
// function sum(num1,num2)
// let num3 = num 1+ num 2
// return num3;
//}
// function sum(){
// let num3 = 5 + 6;
// return num3;
//}
//function sum(num1, num2){
// let num3 = num1 + num2;
// console.log(num3;)
//}
// functon sum(){
// let num3 = 6 + 7;
// console.log(num3);
//}
// sum();