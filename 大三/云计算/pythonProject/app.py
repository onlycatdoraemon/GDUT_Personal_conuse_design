from flask import Flask, render_template, request, send_from_directory
from moviepy.editor import VideoFileClip, ImageClip, CompositeVideoClip
import os
import uuid

app = Flask(__name__)

# 文件保存路径
UPLOAD_FOLDER_VIDEO = 'uploads/videos'
UPLOAD_FOLDER_IMAGE = 'uploads/images'
OUTPUT_FOLDER = 'static/output'

# 确保文件夹存在
os.makedirs(UPLOAD_FOLDER_VIDEO, exist_ok=True)
os.makedirs(UPLOAD_FOLDER_IMAGE, exist_ok=True)
os.makedirs(OUTPUT_FOLDER, exist_ok=True)


def add_watermark_to_video(video_path, image_path, output_path, position=('right', 'bottom'), opacity=0.5):
    # 加载视频和水印图片
    video = VideoFileClip(video_path)
    watermark = ImageClip(image_path).set_duration(video.duration).set_opacity(opacity)

    # 设置水印位置
    watermark = watermark.set_position(position)

    # 使用 CompositeVideoClip 将水印叠加在视频上
    final_video = CompositeVideoClip([video, watermark])

    # 导出合成后的视频
    final_video.write_videofile(output_path, codec='libx264', threads=4, fps=24)


@app.route('/', methods=['GET', 'POST'])
def index():
    if request.method == 'POST':
        # 获取上传文件
        video_file = request.files['video']
        image_file = request.files['image']

        # 为上传的文件生成唯一文件名
        video_filename = f"{uuid.uuid4()}.mp4"
        image_filename = f"{uuid.uuid4()}.png"
        video_path = os.path.join(UPLOAD_FOLDER_VIDEO, video_filename)
        image_path = os.path.join(UPLOAD_FOLDER_IMAGE, image_filename)

        # 保存文件
        video_file.save(video_path)
        image_file.save(image_path)

        # 输出视频路径
        output_filename = f"{uuid.uuid4()}.mp4"
        output_path = os.path.join(OUTPUT_FOLDER, output_filename)

        # 添加水印
        add_watermark_to_video(video_path, image_path, output_path)

        # 返回合成后的视频路径
        return output_filename

    return render_template('index.html')


@app.route('/video/<filename>')
def video(filename):
    return send_from_directory(OUTPUT_FOLDER, filename)


if __name__ == '__main__':
    app.run(debug=True)
