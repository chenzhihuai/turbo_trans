#!/usr/bin/env node
"use strict";
import { resolve, join, delimiter } from 'node:path';
import { existsSync, writeFileSync, rmSync, readFileSync, statSync, mkdirSync, readdirSync } from 'node:fs';
import { execSync } from 'node:child_process';
import { tmpdir } from 'node:os';

function execCommand(command, workdir, options = {}) {
  const silent = options.silent || false;
  if (!silent) {
    console.log(`执行命令: ${command}, 工作目录: ${workdir}`);
  }
  return execSync(command, { cwd: workdir, stdio: silent ? 'pipe' : 'inherit' });
}

function execCommandSafe(command, workdir, options = {}) {
  try {
    return execCommand(command, workdir, options);
  } catch (error) {
    if (!options.silent) {
      console.error(`命令执行失败: ${command}`);
      console.error(`错误信息: ${error.message}`);
    }
    throw error;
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
  return join(npmDir || '', 'npm');
}

function checkLock() {
  return existsSync(resolve('.plugin-build.lock'));
}

function generateBuildLock() {
  writeFileSync(resolve('.plugin-build.lock'), new Date().toString(), { encoding: 'utf-8' });
}

function clearLock() {
  const lockPath = resolve('.plugin-build.lock');
  if (existsSync(lockPath)) {
    rmSync(lockPath, { force: true });
  }
}

function createTempCacheDir() {
  const tempDir = join(tmpdir(), 'npm-cache-' + Date.now());
  mkdirSync(tempDir, { recursive: true });
  return tempDir;
}

function installDependencies(pluginDir) {
  const npm = getNpm();
  console.log('安装依赖...');
  
  // 尝试多种安装策略
  const strategies = [
    // 策略1: 正常安装
    {
      name: '正常安装',
      command: `${npm} install --loglevel error`
    },
    // 策略2: 使用临时缓存目录
    {
      name: '使用临时缓存',
      command: `${npm} install --loglevel error --cache ${createTempCacheDir()}`
    },
    // 策略3: 禁用可选依赖和脚本
    {
      name: '跳过可选依赖',
      command: `${npm} install --loglevel error --no-optional --ignore-scripts`
    },
    // 策略4: 使用临时缓存 + 跳过可选依赖
    {
      name: '临时缓存+跳过可选依赖',
      command: `${npm} install --loglevel error --cache ${createTempCacheDir()} --no-optional --ignore-scripts`
    },
    // 策略5: 清理缓存后重试
    {
      name: '清理缓存后重试',
      command: `${npm} cache clean --force && ${npm} install --loglevel error`
    }
  ];
  
  for (let i = 0; i < strategies.length; i++) {
    const strategy = strategies[i];
    console.log(`尝试策略 ${i + 1}/${strategies.length}: ${strategy.name}`);
    
    try {
      execCommandSafe(strategy.command, pluginDir);
      console.log(`✅ 依赖安装成功 (${strategy.name})`);
      return true;
    } catch (error) {
      console.warn(`❌ 策略 ${i + 1} 失败: ${strategy.name}`);
      if (error.message.includes('EACCES')) {
        console.warn('检测到权限问题，尝试下一个策略...');
      }
      
      // 如果是最后一个策略，抛出错误
      if (i === strategies.length - 1) {
        console.error('所有安装策略都失败了！');
        console.error('建议手动运行以下命令修复 npm 权限：');
        console.error(`sudo chown -R $(id -u):$(id -g) "${process.env.HOME}/.npm"`);
        throw error;
      }
    }
  }
  
  return false;
}

function checkIfNeedsBuild(pluginDir) {
  const distDir = resolve(pluginDir, 'dist');
  const srcDir = resolve(pluginDir, 'src');
  const packageJson = resolve(pluginDir, 'package.json');
  const tsConfig = resolve(pluginDir, 'tsconfig.json');
  
  // 如果dist目录不存在，清理可能存在的锁文件并需要构建
  if (!existsSync(distDir)) {
    console.log('dist 目录不存在，需要构建插件');
    clearLock(); // 清理可能残留的锁文件
    return true;
  }
  
  // 检查源文件是否比dist更新
  const distStat = statSync(distDir);
  const distTime = distStat.mtime.getTime();
  
  const checkFiles = [packageJson, tsConfig];
  
  // 递归检查src目录下的文件
  function checkDirRecursive(dir) {
    if (!existsSync(dir)) return false;
    
    const dirFiles = readdirSync(dir);
    for (const file of dirFiles) {
      const filePath = join(dir, file);
      const fileStat = statSync(filePath);
      
      if (fileStat.isDirectory()) {
        if (checkDirRecursive(filePath)) return true;
      } else if (fileStat.isFile() && filePath.endsWith('.ts')) {
        if (fileStat.mtime.getTime() > distTime) {
          console.log(`源文件 ${filePath} 比 dist 更新，需要重新构建`);
          clearLock(); // 清理锁文件，因为需要重新构建
          return true;
        }
      }
    }
    return false;
  }
  
  // 检查配置文件
  for (const file of checkFiles) {
    if (existsSync(file)) {
      const fileStat = statSync(file);
      if (fileStat.mtime.getTime() > distTime) {
        console.log(`配置文件 ${file} 更新，需要重新构建`);
        clearLock(); // 清理锁文件，因为需要重新构建
        return true;
      }
    }
  }
  
  // 检查源文件目录
  if (checkDirRecursive(srcDir)) {
    return true;
  }
  
  console.log('插件无需重新构建');
  return false;
}

function buildPlugin(pluginDir) {
  console.log(`开始构建插件: ${pluginDir}...`);
  
  // 检查package.json是否存在
  const packageJsonPath = resolve(pluginDir, 'package.json');
  if (!existsSync(packageJsonPath)) {
    console.log(`跳过 ${pluginDir}: 没有找到 package.json`);
    return;
  }
  
  try {
    // 安装依赖（使用增强的错误处理）
    if (!installDependencies(pluginDir)) {
      throw new Error('依赖安装失败');
    }
    
    // 执行构建
    console.log('编译 TypeScript...');
    execCommandSafe(`${getNpm()} run build`, pluginDir);
    
    console.log(`✅ 插件 ${pluginDir} 构建完成`);
    
    // 验证构建结果
    const distDir = resolve(pluginDir, 'dist');
    if (existsSync(distDir)) {
      console.log('✅ dist 目录生成成功');
      const indexFile = resolve(distDir, 'index.js');
      if (existsSync(indexFile)) {
        console.log('✅ 主入口文件生成成功');
      } else {
        console.warn('⚠️  警告: 主入口文件未找到');
      }
    } else {
      throw new Error('dist 目录未生成');
    }
    
  } catch (error) {
    console.error(`❌ 插件构建失败: ${error.message}`);
    throw error;
  }
}

function main() {
  console.log('🚀 HMSerialization 预构建脚本启动...');
  
  const projectDir = resolve();
  console.log('项目目录:', projectDir);
  
  // 检查锁文件，避免并发执行
  const isLocked = checkLock();
  if (isLocked) {
    console.log('🔒 检测到锁文件，跳过构建（可能正在进行其他构建）');
    return;
  }
  
  // 定义需要构建的插件目录
  const pluginDir = resolve(projectDir, 'HMSerializationJSONPlugin');
  
  if (!existsSync(pluginDir)) {
    console.log(`⚠️  警告: 插件目录 ${pluginDir} 不存在`);
    return;
  }
  
  // 检查是否需要构建
  if (checkIfNeedsBuild(pluginDir)) {
    try {
      // 生成锁文件（只在需要构建时创建）
      generateBuildLock();
      console.log('🔒 已创建构建锁文件');
      
      buildPlugin(pluginDir);
      console.log('🎉 所有插件构建完成！');
      
      // 构建成功后保留锁文件，表示构建完成且是最新的
      console.log('🔒 保留构建锁文件，标记构建完成');
      
    } catch (error) {
      console.error('💥 构建过程中发生错误:', error.message);
      // 构建失败时清理锁文件，允许下次重试
      clearLock();
      console.log('🔓 构建失败，已清理锁文件');
      process.exit(1);
    }
  } else {
    console.log('✅ 无需构建，所有插件都是最新的');
  }
}

main();