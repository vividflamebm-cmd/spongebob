// Run with firebase emulators:exec --only firestore --project demo-tapline "node tool/rules_test.mjs"
import assert from 'node:assert/strict';
const host = process.env.FIRESTORE_EMULATOR_HOST;
assert.match(host ?? '', /^(localhost|127\.0\.0\.1):\d+$/);
const root='projects/demo-tapline/databases/(default)/documents';
const url='http://'+host+'/v1/'+root;
const enc=x=>Buffer.from(JSON.stringify(x)).toString('base64url');
async function check(uid,method,path,status,body){
 const headers={'Content-Type':'application/json'};
 if(uid) headers.Authorization='Bearer '+enc({alg:'none',typ:'JWT'})+'.'+enc({sub:uid,user_id:uid,aud:'demo-tapline',iat:1,exp:4102444800,firebase:{sign_in_provider:'password'}})+'.';
 const r=await fetch(url+path,{method,headers,body:JSON.stringify(body)});
 assert.equal(r.status,status,method+' '+path+' '+uid+' '+await r.text());
}
const path='/users/alpha',reading=path+'/readings/first';
const profile={fields:{household:{stringValue:'Home'},products:{arrayValue:{values:[{stringValue:'shampoo'}]}}}};
const fields={tap:{stringValue:'Kitchen'},hardness:{integerValue:120},chlorine:{doubleValue:0.3},tds:{integerValue:200},ph:{doubleValue:7.2},score:{nullValue:null}};
const save={writes:[{update:{name:root+reading,fields},updateTransforms:[{fieldPath:'recorded',setToServerValue:'REQUEST_TIME'}]}]};
await check('alpha','PATCH',path,200,profile);
await check('alpha','PATCH',path,403,{fields:{alerts:{stringValue:'invalid'}}});
await check('alpha','POST',':commit',200,save);
await check('alpha','GET',path+'/readings',200);
await check('alpha','GET','/users',403);
for(const uid of [null,'beta']){
 for(const target of [path,reading,path+'/readings']) await check(uid,'GET',target,403);
 await check(uid,'PATCH',path,403,profile);
 await check(uid,'DELETE',path,403);
 await check(uid,'DELETE',reading,403);
}
await check('alpha','DELETE',reading,200);
await check('beta','POST',':commit',403,save);
await check('alpha','DELETE',path,200);
console.log('Owner, guest, validation and cross-account rules passed');
