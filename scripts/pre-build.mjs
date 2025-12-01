#!/usr/bin/env node
"use strict";
/*
 * Copyright (c) 2025 Huawei Device Co., Ltd.
 * Licensed under the Apache License, Version 2.0 (the "License");
 * you may not use this file except in compliance with the License.
 * You may obtain a copy of the License at
 *
 *     http://www.apache.org/licenses/LICENSE-2.0
 *
 * Unless required by applicable law or agreed to in writing, software
 * distributed under the License is distributed on an "AS IS" BASIS,
 * WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
 * See the License for the specific language governing permissions and
 * limitations under the License.
 */

import { resolve, join, delimiter } from 'node:path';
import { createHash } from 'node:crypto';
import { readdirSync, statSync, existsSync, readFileSync, renameSync, mkdirSync, writeFileSync, rmSync } from 'node:fs';
import { execSync } from 'node:child_process';
import os from 'os';
import fs from 'fs/promises';
import path from 'path';
const protoFilesWithSendable=['all_types.proto','bigdata.proto',
    'enum_test_pb2.proto','keywords_test_pb3.proto','map_test_pb3.proto',
    'oneof_test_pb3.proto','optional_test_pb2.proto','optional_test_pb3.proto','person.proto','person2.proto',
    'repeated_test_pb3.proto','required_test_pb2.proto','simple_test_pb2.proto','simple_test_pb3.proto',
    'singular_test_pb3.proto','user.proto','user2.proto','order_data.proto']
const protoFilesWithoutKey=['addressbook.proto','all_types.proto','bigdata.proto','default_test_pb2.proto',
    'enum_test_pb2.proto','enum_test_pb3.proto','map_test_pb3.proto','nested_test_pb3.proto',
    'oneof_test_pb3.proto','optional_test_pb2.proto','optional_test_pb3.proto','person.proto','person2.proto',
    'repeated_test_pb3.proto','required_test_pb2.proto','simple_test_pb2.proto','simple_test_pb3.proto',
    'singular_test_pb3.proto','user.proto','user2.proto','order_data.proto']

function execCommand(command, workdir) {
  console.log(`执行命令: ${command}, 工作目录: ${workdir}`);
  return execSync(command, { cwd: workdir, stdio: 'inherit' });
}

function getOS() {
  const platform = os.platform();
  switch (platform) {
    case 'win32':
      return 'windows';
    case 'darwin':
      return 'macos';
    case 'linux':
      return 'linux';
    default:
      return 'other';
  }
}

function getNpm() {
  const pathDirs = process.env.PATH.split(delimiter);
  const npmDir = pathDirs.find(dir => {
    const npmPath = join(dir, 'npm');
    const npmExists = existsSync(npmPath) && statSync(npmPath).isFile();
    const notContainsDeveco = !dir.toLowerCase().includes('deveco');
    return npmExists && notContainsDeveco;
  });
  return npmDir? `"${join(npmDir, 'npm')}"`: 'npm';
}

function getConfigHash() {
  const configPath = resolve('hvigor', 'hvigor-config.json5');
  if (existsSync(configPath)) {
    const configContent = readFileSync(configPath);
    const currentHash = createHash('sha256').update(configContent).digest('hex');
    console.log(`配置文件 hash: ${currentHash.substring(0, 8)}...`);
    return currentHash;
  }
  console.log('未找到 hvigor-config.json5，使用默认 hash');
  return 'default-hash';
}

function checkLock(hash) {
  if (existsSync(resolve('.plugin-build.lock'))) {
    const lockContent = readFileSync(resolve('.plugin-build.lock'), { encoding: 'utf-8' });
    if (lockContent.includes(hash)) {
      console.log('🔒 配置未变更，跳过构建');
      return true;
    }
  }
  console.log('🔄 配置已变更或首次构建');
  return false;
}

function generateBuildLock(hash) {
  writeFileSync(resolve('.plugin-build.lock'), hash, { encoding: 'utf-8' });
}

function clearDir(targetDir) {
  console.log(`清理目录: ${targetDir}`);
  if (existsSync(targetDir)) {
    rmSync(targetDir, { recursive: true, force: true });
  }
}

function ensureDir(targetDir) {
  if (!existsSync(targetDir)) {
    console.log(`创建目录: ${targetDir}`);
    mkdirSync(targetDir, { recursive: true });
  }
}

function buildPlugin(pluginDir) {
  console.log(`构建插件: ${pluginDir}`);
  if (!existsSync(join(pluginDir, 'package.json'))) {
    console.log(`跳过 ${pluginDir}: 没有 package.json`);
    return;
  }

  // 清理dist目录，避免ts文件删除后js文件残留
  const distDir = resolve(pluginDir, 'dist');
  if (existsSync(distDir)) {
    console.log(`清理 dist 目录: ${distDir}`);
    rmSync(distDir, { recursive: true, force: true });
  }

  execCommand(`${getNpm()} install --loglevel error`, pluginDir);
  execCommand(`npx tsc && npm pack`, pluginDir);
}

function buildProtoc(pluginDir) {
  console.log(`构建插件: ${pluginDir}`);
  if (!existsSync(join(pluginDir, 'package.json'))) {
    console.log(`跳过 ${pluginDir}: 没有 package.json`);
    return;
  }

  // 清理bin目录
  const distDir = resolve(pluginDir, 'bin');
  if (existsSync(distDir)) {
    console.log(`清理 bin 目录: ${distDir}`);
    rmSync(distDir, { recursive: true, force: true });
  }

  execCommand(`${getNpm()} install --loglevel error`, pluginDir);
  const currentOS = getOS();
  if (currentOS === 'windows') {
    execCommand(`npm run build:build_protoc_windows`, pluginDir);
  } else if (currentOS === 'macos') {
    execCommand(`npm run build:build_protoc_mac`, pluginDir);
  } else {
    console.log(`当前是其他系统：${os.platform()}`);
  }

}

function getGenerateProtobufCmd(projectDir,protoc,protocGenArkTS,namePattern,sendable,outPath) {
  const includeDir = resolve(projectDir, 'TurboTransProtobufPlugin', 'PBPlugin', 'include');
  const protobufSrc = resolve(projectDir, 'third_party', 'protobuf', 'src');
  const protobufPath = resolve(projectDir, 'tests', 'TurboTransProtobufCommon', 'protobufs');
  const protofileDir = resolve(protobufPath, 'protofile');
  const outputDir = resolve(protobufPath, 'ArkTS', outPath);
  ensureDir(outputDir);

  const commonCmd = `${protoc} -I ${protobufSrc} -I ${protofileDir} --plugin protoc-gen-ArkTSPlugin=${protocGenArkTS} --ArkTSPlugin_out ${outputDir} --ArkTSPlugin_opt=namePattern=${namePattern},sendable=${sendable}`;

  if (!sendable) {
    return `${commonCmd} ${protofileDir}/*.proto`;
  } else {
    const targetProtoFiles = protoFilesWithSendable
      .map(file => resolve(protofileDir, file))
      .join(' ');

    return `${commonCmd} ${targetProtoFiles}`;
  }
}

function getGenerateProtobufCppCmd(projectDir,protoc) {
  const protobufSrc = resolve(projectDir, 'third_party', 'protobuf', 'src');
  const protobufPath = resolve(projectDir, 'tests', 'TurboTransProtobufCommon', 'protobufs');
  const protofileDir = resolve(protobufPath, 'protofile');
  const outputDir = resolve(protobufPath, 'cpp');
  ensureDir(outputDir);

  const commonCmd = `${protoc} -I ${protobufSrc} -I ${protofileDir} --cpp_out ${outputDir}`;
  const targetProtoFiles = protoFilesWithoutKey
      .map(file => resolve(protofileDir, file))
      .join(' ');
   return `${commonCmd} ${targetProtoFiles}`;
}

function getGenerateProtobufJavaCmd(projectDir,protoc) {
  const protobufSrc = resolve(projectDir, 'third_party', 'protobuf', 'src');
  const protobufPath = resolve(projectDir, 'tests', 'TurboTransProtobufCommon', 'protobufs');
  const protofileDir = resolve(protobufPath, 'protofile');
  const outputDir = resolve(protobufPath, 'java');
  ensureDir(outputDir);

  const commonCmd = `${protoc} -I ${protobufSrc} -I ${protofileDir} --java_out ${outputDir}`;
  const targetProtoFiles = protoFilesWithoutKey
      .map(file => resolve(protofileDir, file))
      .join(' ');
   return `${commonCmd} ${targetProtoFiles}`;
}


function toPosixPath(path){
    return path.replace(/\\/g, '/');
}

async function generatepbjs(projectDir) {
    const pluginPBPluginDir = resolve(projectDir, 'TurboTransProtobufPlugin', 'PBPlugin');
    const pbjsCliBinPath = resolve(projectDir, 'TurboTransProtobufPlugin', 'PBPlugin', 'node_modules','protobufjs-cli','bin');
    const js = resolve(pbjsCliBinPath, 'pbjs');
    const ts = resolve(pbjsCliBinPath, 'pbts');
    const protobufsPath = resolve(projectDir, 'tests', 'TurboTransProtobufCommon', 'protobufs');
    const pbjsOut = resolve(protobufsPath,'pbjs');
    ensureDir(pbjsOut);
    const jsOut = resolve(pbjsOut,'pbjs.js');
    const tsOut = resolve(pbjsOut,'pbjs.d.ts');
    const protobufPath = resolve(protobufsPath, 'protofile','*.proto');
    execCommand(`npm install --save-dev protobufjs-cli`, pluginPBPluginDir);
    const pbjsCmd = toPosixPath(`node "${js}" -t static-module -w es6 -o "${jsOut}" "${protobufPath}"`);
    const pbtsCmd = toPosixPath(`node "${ts}" "${jsOut}" -o "${tsOut}"`);
    execCommand(pbjsCmd, pluginPBPluginDir);
    execCommand(pbtsCmd, pluginPBPluginDir);
    //替换pbjs中import的部分
    const targetJSReg = /^\s*import \* as \$protobuf from ["']protobufjs\/minimal["'];\s*/m;
    const newJSImportContent = `import { index } from "@ohos/protobufjs";\nconst $protobuf = index\nimport Long from 'long';\n$protobuf.util.Long=Long\n$protobuf.configure()\n`;
    await replaceImportStatement(jsOut,targetJSReg,newJSImportContent);
    const targetTSReg = /^\s*import \* as \$protobuf from ["']protobufjs["'];\s*/m;
    const newTsImportContent = `import \$protobuf from "@ohos/protobufjs";\n`;
    await replaceImportStatement(tsOut,targetTSReg,newTsImportContent);
}

function exeGenerateProtobufFile(projectDir , protoc , protocGenArkTS){
     // generate ArkTS
      const defaultPatternAndNoSendableCmd = getGenerateProtobufCmd(projectDir , protoc , protocGenArkTS,
          'DefaultPattern' , false , 'defaultPatternAndNoSendable');
      execCommand(defaultPatternAndNoSendableCmd, projectDir);
      const defaultPatternAndSendableCmd = getGenerateProtobufCmd(projectDir , protoc , protocGenArkTS,
          'DefaultPattern' , true , 'defaultPatternAndSendable');
      execCommand(defaultPatternAndSendableCmd, projectDir);
      const camelCaseAndSendableCmd = getGenerateProtobufCmd(projectDir , protoc , protocGenArkTS,
          'CamelCase' , true , 'camelCaseAndSendable');
      execCommand(camelCaseAndSendableCmd, projectDir);
      const camelCaseAndNoSendableCmd = getGenerateProtobufCmd(projectDir , protoc , protocGenArkTS,
          'CamelCase' , false , 'camelCaseAndNoSendable');
      execCommand(camelCaseAndNoSendableCmd, projectDir);

      //generate cpp
      const cppCmd = getGenerateProtobufCppCmd(projectDir , protoc);
      execCommand(cppCmd, projectDir);

      //generate java
      const javaCmd = getGenerateProtobufJavaCmd(projectDir , protoc);
      execCommand(javaCmd, projectDir);

       //generate pbjs
      generatepbjs(projectDir);
}

function windowsGenerateProtobufFile(projectDir) {
    const binDir = resolve(projectDir, 'TurboTransProtobufPlugin','PBPlugin','bin');
    const protoc = resolve(binDir,"protoc.exe");
    const protocGenArkTS = resolve(binDir,"protoc-gen-ArkTS.exe");
    exeGenerateProtobufFile(projectDir,protoc,protocGenArkTS);
}

function macGenerateProtobufFile(projectDir) {
    const binDir = resolve(projectDir,'TurboTransProtobufPlugin','PBPlugin','bin');
    const protoc = resolve(binDir,"protoc");
    const protocGenArkTS = resolve(binDir,"protoc-gen-ArkTS");
    exeGenerateProtobufFile(projectDir,protoc,protocGenArkTS);
}

function generateProtobufFile(projectDir) {
   const currentOS = getOS();
   if (currentOS === 'windows') {
     windowsGenerateProtobufFile(projectDir);
   } else if (currentOS === 'macos') {
     macGenerateProtobufFile(projectDir);
   } else {
     console.log(`当前是其他系统：${os.platform()}`);
   }
}

async function replaceImportStatement(filePath, targetReg, newContent) {
  try {
    let content = await fs.readFile(filePath, 'utf8');
    if (targetReg.test(content)) {
      content = content.replace(targetReg, newContent);
      await fs.writeFile(filePath, content, 'utf8');
      console.log(`文件 ${filePath} 替换成功`);
    } else {
      console.log(`文件 ${filePath} 中未找到目标语句`);
    }
  } catch (err) {
    console.error('操作失败：', err);
  }
}

async function copyFolderRecursive(source, target) {
  try {
    await fs.access(source);

    await fs.mkdir(target, { recursive: true });

    const entries = await fs.readdir(source, { withFileTypes: true });

    for (const entry of entries) {
      const sourcePath = path.join(source, entry.name);
      const targetPath = path.join(target, entry.name);

      if (entry.isDirectory()) {
        await copyFolderRecursive(sourcePath, targetPath);
      } else {
        await fs.copyFile(sourcePath, targetPath);
        console.log(`已复制文件：${sourcePath} -> ${targetPath}`);
      }
    }

    console.log(`\n文件夹拷贝完成：${source} -> ${target}`);
  } catch (err) {
    console.error('拷贝失败：', err.message);
  }
  }


function moveArtifact(pluginDir) {
  console.log(`移动构建产物: ${pluginDir}`);
  const packageData = readFileSync(resolve(pluginDir, 'package.json'));
  const npmPackageInfo = JSON.parse(packageData);
  const packageFileName =
    `${npmPackageInfo.name.replaceAll('@', '').replaceAll('/', '-')}-${npmPackageInfo.version}.tgz`;

  const sourcePath = resolve(pluginDir, packageFileName);
  const targetPath = resolve('tpc', 'outputs', 'plugin', packageFileName);

  if (existsSync(sourcePath)) {
    renameSync(sourcePath, targetPath);
    console.log(`✅ 已移动: ${packageFileName}`);
  }
}

function signArtifacts() {
  const artifactsDir = resolve('tpc', 'outputs', 'plugin');
  console.log(`生成 SHA256 签名: ${artifactsDir}`);

  const artifactFiles = readdirSync(artifactsDir);
  const manifestLines = [];

  for (const file of artifactFiles) {
    const fullPath = join(artifactsDir, file);
    const stats = statSync(fullPath);

    if (stats.isFile() && file.endsWith('.tgz')) {
      const content = readFileSync(fullPath);
      const hash = createHash('sha256').update(content).digest('hex');

      // 生成单独的 .sha256 文件
      writeFileSync(resolve(artifactsDir, `${file}.sha256`), `${hash}  ${file}\n`, { encoding: 'utf-8' });

      // 添加到清单
      manifestLines.push(`${hash}  ${file}`);
      console.log(`✅ SHA256: ${file} (${hash.substring(0, 16)}...)`);
    }
  }

  // 生成 SHA256SUMS 清单文件
  if (manifestLines.length > 0) {
    writeFileSync(resolve(artifactsDir, 'SHA256SUMS'), manifestLines.join('\n') + '\n', { encoding: 'utf-8' });
    console.log(`✅ 清单文件: SHA256SUMS`);
  }
}

function main() {
  console.log('🚀 TurboTrans 预构建脚本启动...');

  const projectDir = resolve();
  console.log('项目目录:', projectDir);

  const hash = getConfigHash();
  if (checkLock(hash)) {
    return; // 跳过构建
  }

  const pluginDir = resolve(projectDir, 'TurboTransJSONPlugin');
  const pluginPBDir = resolve(projectDir, 'TurboTransProtobufPlugin', 'PBPlugin');
  const outputDir = resolve('tpc', 'outputs', 'plugin');

  if (!existsSync(pluginDir)) {
    console.log(`⚠️ 插件目录不存在: ${pluginDir}`);
    return;
  }

  try {
    clearDir(outputDir);
    ensureDir(outputDir);

    buildPlugin(pluginDir);
    moveArtifact(pluginDir);

    buildProtoc(pluginPBDir);
    generateProtobufFile(projectDir);
    buildPlugin(pluginPBDir);
    moveArtifact(pluginPBDir);

    signArtifacts();

    generateBuildLock(hash);
    console.log('🎉 构建完成！');

  } catch (error) {
    console.error('💥 构建失败:', error.message);
    // 清理锁文件，允许重试
    if (existsSync(resolve('.plugin-build.lock'))) {
      rmSync(resolve('.plugin-build.lock'), { force: true });
    }
    process.exit(1);
  }
}

main();