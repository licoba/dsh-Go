import test,{after} from 'node:test';
import assert from 'node:assert/strict';
import fs from 'node:fs/promises';
import os from 'node:os';
import path from 'node:path';
import {pathToFileURL} from 'node:url';
import {continuous} from './transient-task-fixture.mjs';

// Keep the production source intact apart from its system imports.
const directory=await fs.mkdtemp(path.join(os.tmpdir(),'background-task-'));
after(()=>fs.rm(directory,{recursive:true,force:true}));
const source=await fs.readFile(new URL('../../../app/ohos/entry/src/main/ets/plugins/OhosSpeechCallBackground.ets',import.meta.url),'utf8');
const imports=`import {backgroundTaskManager,wantAgent} from '${new URL('./transient-task-fixture.mjs',import.meta.url)}';\n`;
const modulePath=path.join(directory,'OhosSpeechCallBackground.mts');
await fs.writeFile(modulePath,imports+source.replace(/^import .+;\n/gm,''));
const {OhosSpeechCallBackground}=await import(pathToFileURL(modulePath));
const context={applicationInfo:{name:'test.dsh'},abilityInfo:{name:'EntryAbility'}};
const flush=()=>new Promise(resolve=>setImmediate(resolve));
function reset(){
 Object.assign(continuous,{requests:[],stops:[],startError:null,startDeferred:null,stopError:null});
 continuous.listeners.clear();
}

test('speech call request obtains and stops its accepted task',async t=>{
 reset();
 const owner=new OhosSpeechCallBackground(context,()=>{});
 t.after(async()=>{owner.stop();await flush();});
 assert.equal(await owner.start(),true,'both audio modes must be accepted before reporting a live lease');
 assert.deepEqual(continuous.requests.map(row=>row.request.backgroundTaskModes),[[3,2]]);
 owner.stop();await flush();
 assert.deepEqual(continuous.stops.map(row=>row.id),[73]);
});
