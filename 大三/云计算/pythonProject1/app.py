from flask import Flask, render_template, request, flash, jsonify
import requests
from flask_caching import Cache
import os

app = Flask(__name__)
app.secret_key = 'a38384385*'  # 请更改为一个安全的随机密钥

# 配置Flask-Caching
cache = Cache(app, config={'CACHE_TYPE': 'simple'})

# Pixabay API配置
PIXABAY_API_KEY = '46566172-ec2e6ab0c2cd79f8fce37e4ad'  # 替换为你的Pixabay API密钥
PIXABAY_API_URL = 'https://pixabay.com/api/'

# 每页返回的图片数量
PER_PAGE = 10  # Pixabay每页最多返回200张，但为优化性能设置为30

# 定义图片下载目录
DOWNLOAD_FOLDER = 'downloaded_images'
if not os.path.exists(DOWNLOAD_FOLDER):
    os.makedirs(DOWNLOAD_FOLDER)

def download_image(image_url):
    """下载并保存图片到指定目录"""
    try:
        response = requests.get(image_url, timeout=10)
        response.raise_for_status()
        file_name = os.path.join(DOWNLOAD_FOLDER, os.path.basename(image_url))
        with open(file_name, 'wb') as f:
            f.write(response.content)
        print(f"图片下载成功: {file_name}")
    except requests.exceptions.RequestException as e:
        print(f"下载图片时发生错误: {e}")

@app.route('/', methods=['GET'])
def index():
    query = request.args.get('query', '')
    images = []
    if query:
        # 初始页面加载时获取第一页的图片
        cache_key = f"{query}_1"
        cached_response = cache.get(cache_key)
        if cached_response:
            images = cached_response.get('hits', [])
        else:
            params = {
                'key': PIXABAY_API_KEY,
                'q': query,
                'image_type': 'photo',
                'page': 1,
                'per_page': PER_PAGE
            }
            try:
                response = requests.get(PIXABAY_API_URL, params=params, timeout=5)
                response.raise_for_status()
                data = response.json()
                if 'hits' in data:
                    images = data['hits']
                    cache.set(cache_key, data, timeout=600)  # 缓存10分钟

                    # 下载所有获取到的图片
                    # for image in images:
                    #     download_image(image['largeImageURL'])

                else:
                    flash('未找到相关图片')
            except requests.exceptions.HTTPError as http_err:
                if response.status_code == 400:
                    flash('无效的请求。请检查关键词。')
                elif response.status_code == 401:
                    flash('API密钥无效。请检查你的Pixabay API密钥。')
                elif response.status_code == 429:
                    flash('请求过于频繁。请稍后再试。')
                else:
                    flash(f'HTTP错误发生: {http_err}')
            except requests.exceptions.ConnectionError:
                flash('网络连接错误。请检查你的网络。')
            except requests.exceptions.Timeout:
                flash('请求超时。请稍后再试。')
            except requests.exceptions.RequestException as e:
                flash(f'发生错误: {e}')

    return render_template('index.html', query=query, images=images)

@app.route('/search', methods=['GET'])
def search():
    query = request.args.get('query', '').strip()
    page = request.args.get('page', 1, type=int)

    if not query:
        return jsonify({'error': '请输入搜索关键词'}), 400

    cache_key = f"{query}_{page}"
    cached_response = cache.get(cache_key)
    if cached_response:
        return jsonify(cached_response)

    params = {
        'key': PIXABAY_API_KEY,
        'q': query,
        'image_type': 'photo',
        'page': page,
        'per_page': PER_PAGE
    }

    try:
        response = requests.get(PIXABAY_API_URL, params=params, timeout=5)
        response.raise_for_status()  # 如果响应状态码不是200，会引发HTTPError
        data = response.json()

        if 'hits' not in data:
            return jsonify({'error': 'Unexpected API response format'}), 500

        # 缓存响应数据，缓存时间为10分钟
        cache.set(cache_key, data, timeout=600)

        # 下载所有获取到的图片
        # for image in data['hits']:
        #     download_image(image['largeImageURL'])

        return jsonify(data)
    except requests.exceptions.HTTPError as http_err:
        if response.status_code == 400:
            error_msg = '无效的请求。请检查关键词。'
        elif response.status_code == 401:
            error_msg = 'API密钥无效。请检查你的Pixabay API密钥。'
        elif response.status_code == 429:
            error_msg = '请求过于频繁。请稍后再试。'
        else:
            error_msg = f'HTTP错误发生: {http_err}'
        return jsonify({'error': error_msg}), response.status_code
    except requests.exceptions.ConnectionError:
        return jsonify({'error': '网络连接错误。请检查你的网络。'}), 500
    except requests.exceptions.Timeout:
        return jsonify({'error': '请求超时。请稍后再试。'}), 504
    except requests.exceptions.RequestException as e:
        return jsonify({'error': f'发生错误: {e}'}), 500

if __name__ == '__main__':
    # 确保在运行前设置了PIXABAY_API_KEY
    if PIXABAY_API_KEY == '你的Pixabay API密钥':
        print("请在app.py中设置你的Pixabay API密钥")
        exit(1)
    app.run(debug=True)