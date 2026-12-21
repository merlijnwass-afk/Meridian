// Run from the project root with node Tests/preview.cjs
const fs=require('fs'),assert=require('assert'),vm=require('vm');
const nodes={},form={},buttons=[{},{},{}];
const ctx={document:{
 getElementById:id=>nodes[id]??={set value(v){this.text=String(v)},get value(){return this.text}},
 querySelectorAll:()=>buttons,querySelector:()=>form
},clearTimeout(){},setTimeout:f=>f()};
vm.runInNewContext(fs.readFileSync('Preview.html','utf8').split('<script>')[1].split('</script>')[0],ctx);
buttons[2].onclick(); form.onsubmit({preventDefault(){}});
assert(nodes.status.textContent.includes('-74.00600'));
buttons[1].onclick(); assert(nodes.map.src.includes('139.7671')); assert(nodes.status.textContent.includes('-74.00600'));
nodes.lat.value='91';nodes.lat.oninput();assert(nodes.apply.disabled);
nodes.reset.onclick();assert(nodes.map.src.includes('52.3676'));assert.equal(nodes.status.textContent,'Simulation off');
console.log('Preview tests passed');
