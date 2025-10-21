#!/bin/bash

# 检查Kotlin是否已安装
if ! command -v kotlinc &> /dev/null; then
    echo "Kotlin编译器未找到。请先安装Kotlin。"
    echo "在大多数系统上，可以通过以下方式安装："
    echo "  SDKMAN: curl -s https://get.sdkman.io | bash && sdk install kotlin"
    echo "  或者直接下载: https://github.com/JetBrains/kotlin/releases"
    exit 1
fi

echo "Kotlin编译器已找到，版本信息："
kotlinc -version

# 编译Kotlin文件
echo "正在编译Kotlin网络请求程序..."
kotlinc -cp "/opt/kotlinc/lib/*" NetworkRequestExample.kt -include-runtime -d NetworkRequestExample.jar

if [ $? -eq 0 ]; then
    echo "编译成功！"
    echo "正在运行网络请求程序..."
    java -jar NetworkRequestExample.jar
else
    echo "编译失败。尝试直接运行（如果kotlin命令可用）..."
    kotlin NetworkRequestExample.kt
fi

echo "程序执行完成。检查当前目录中是否有新生成的随机命名.kt文件。"