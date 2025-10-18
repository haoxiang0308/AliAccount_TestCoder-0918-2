import asyncio
import aiohttp
import random
import string
import os

async def fetch_and_save_network_data(url):
    """
    异步函数：获取网络数据并保存到随机命名的.dart文件中
    """
    try:
        # 使用aiohttp发起异步HTTP请求
        async with aiohttp.ClientSession() as session:
            async with session.get(url) as response:
                if response.status != 200:
                    raise Exception(f'请求失败，状态码: {response.status}')
                
                # 读取响应数据
                response_body = await response.text()
        
        # 生成随机文件名
        random_file_name = generate_random_file_name()
        file_path = f'/workspace/{random_file_name}.dart'
        
        # 将数据写入文件
        with open(file_path, 'w', encoding='utf-8') as file:
            file.write(response_body)
        
        print(f'数据已成功保存到: {file_path}')
        return file_path
        
    except Exception as e:
        print(f'发生错误: {e}')
        raise

def generate_random_file_name():
    """
    生成随机文件名
    """
    chars = string.ascii_letters + string.digits
    return ''.join(random.choice(chars) for _ in range(10))

async def main():
    # 示例：获取JSONPlaceholder的API数据
    url = 'https://jsonplaceholder.typicode.com/posts/1'
    
    try:
        saved_file_path = await fetch_and_save_network_data(url)
        print(f'文件保存成功: {saved_file_path}')
        
        # 验证文件是否存在
        if os.path.exists(saved_file_path):
            print(f'文件 {saved_file_path} 已创建')
            # 显示文件大小
            file_size = os.path.getsize(saved_file_path)
            print(f'文件大小: {file_size} 字节')
    except Exception as e:
        print(f'程序执行失败: {e}')

# 运行异步主函数
if __name__ == '__main__':
    asyncio.run(main())