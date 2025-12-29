# SunnyWakeWatch

一个简洁的 Apple Watch 喝水提醒应用。

## 功能特点

- **每日饮水追踪**：通过圆形进度环直观显示今日饮水量
- **快捷添加**：提供 100ml、250ml、500ml 三个快捷按钮
- **历史记录**：查看过去 7 天的饮水记录和统计
- **自定义目标**：可设置每日饮水目标（默认 2000ml）
- **数据持久化**：使用 UserDefaults 保存饮水记录

## 技术栈

- SwiftUI
- WatchOS
- Xcode

## 项目结构

- `WaterTrackerView.swift` - 主界面，显示进度和快捷按钮
- `WaterIntakeHistory.swift` - 历史记录视图
- `SettingsView.swift` - 设置目标视图
- `WaterTracker.swift` - 数据管理模型
- `WaterRecord.swift` - 饮水记录数据模型

## 使用说明

1. 打开应用查看今日饮水进度
2. 点击快捷按钮添加饮水量
3. 在历史记录中查看过去一周的数据
4. 在设置中调整每日目标

## 开发环境

- Xcode 26.2+
- watchOS 26.2+
