# -*- coding: utf-8 -*-
import numpy as np
import cv2
import matplotlib.pyplot as plt
from tqdm import tqdm
from util import convert

# 设置matplotlib支持中文显示
plt.rcParams['font.sans-serif'] = ['SimHei']  # 用来正常显示中文标签
plt.rcParams['axes.unicode_minus'] = False  # 用来正常显示负号

def RGB2YUV_enhance(img, lightness_en=3.5):
    temp_YUV = np.zeros((img.shape[0], img.shape[1], 3), np.uint8)
    res_RGB  = np.zeros((img.shape[0], img.shape[1], 3), np.uint8)
    timg = img.astype(np.float32)
    for i in range(timg.shape[0]):
        for j in range(timg.shape[1]):
            ##############################################################
            # Note that, should be careful about the RGB or BGR order
            # Hint: check the transformation matrix to convert RGB to YUV
            ##############################################################
            ## write your code here
            R, G, B = timg[i, j, 0], timg[i, j, 1], timg[i, j, 2]

            # YUV transformation from RGB
            Y = 0.299 * R + 0.587 * G + 0.114 * B
            U = -0.14713 * R - 0.28886 * G + 0.436 * B
            V = 0.615 * R - 0.51499 * G - 0.10001 * B

            # 1. Save temp_YUV for visualization (scaling needed for uint8)
            temp_YUV[i, j, 0] = np.clip(Y, 0, 255)
            temp_YUV[i, j, 1] = np.clip(U + 128, 0, 255)  # U is in [-128,127]
            temp_YUV[i, j, 2] = np.clip(V + 128, 0, 255)  # V is in [-128,127]

            # 2. Enhance Y and convert YUV back to RGB
            Y_enhanced = Y * lightness_en

            # YUV to RGB transformation
            R_enhanced = Y_enhanced + 1.13983 * V
            G_enhanced = Y_enhanced - 0.39465 * U - 0.58060 * V
            B_enhanced = Y_enhanced + 2.03211 * U

            # 3. Store the enhanced RGB (with clipping to [0,255])
            res_RGB[i, j, 0] = np.clip(R_enhanced, 0, 255)
            res_RGB[i, j, 1] = np.clip(G_enhanced, 0, 255)
            res_RGB[i, j, 2] = np.clip(B_enhanced, 0, 255)

    return temp_YUV, res_RGB

#############################################################
# end of your code
#############################################################
#############################################################
# (Optional) consider more efficent way to implement such a conversion
#############################################################


def RGB2YUV_enhance_better(img, lightness_en=3.5):
    # Convert to float
    img_float = img.astype(np.float32)

    # RGB to YUV
    Y = 0.299 * img_float[:, :, 0] + 0.587 * img_float[:, :, 1] + 0.114 * img_float[:, :, 2]
    U = -0.14713 * img_float[:, :, 0] - 0.28886 * img_float[:, :, 1] + 0.436 * img_float[:, :, 2]
    V = 0.615 * img_float[:, :, 0] - 0.51499 * img_float[:, :, 1] - 0.10001 * img_float[:, :, 2]

    # Store YUV for visualization
    temp_YUV = np.zeros_like(img)
    temp_YUV[:, :, 0] = np.clip(Y, 0, 255)
    temp_YUV[:, :, 1] = np.clip(U + 128, 0, 255)
    temp_YUV[:, :, 2] = np.clip(V + 128, 0, 255)
    temp_YUV = temp_YUV.astype(np.uint8)

    # Enhance Y and convert back to RGB
    Y_enhanced = Y * lightness_en

    R = np.clip(Y_enhanced + 1.13983 * V, 0, 255)
    G = np.clip(Y_enhanced - 0.39465 * U - 0.58060 * V, 0, 255)
    B = np.clip(Y_enhanced + 2.03211 * U, 0, 255)

    res_RGB = np.stack([R, G, B], axis=2).astype(np.uint8)

    return temp_YUV, res_RGB

if __name__ == '__main__':
    # 读取图像
    img = cv2.imread("experiment1/test/1.jpg")
    img = cv2.cvtColor(img, cv2.COLOR_BGR2RGB)

    # 1. 手动实现RGB-YUV-RGB转换
    imgyuv, res_rgb = RGB2YUV_enhance(img, lightness_en=1.0)  # 不增强亮度验证转换正确性

    # 2. 亮度增强对比
    _, enhanced_rgb = RGB2YUV_enhance(img, lightness_en=1.2)

    # 3. 分离YUV通道
    Y_channel = imgyuv[:, :, 0]
    U_channel = imgyuv[:, :, 1]
    V_channel = imgyuv[:, :, 2]

    # 创建可视化图像
    plt.figure(figsize=(15, 10))

    # 原始图像和转换后图像对比
    plt.subplot(3, 3, 1)
    plt.imshow(img)
    plt.title("原始RGB图像")
    plt.axis('off')

    plt.subplot(3, 3, 2)
    plt.imshow(res_rgb)
    plt.title("YUV-RGB转换后图像")
    plt.axis('off')

    plt.subplot(3, 3, 3)
    plt.imshow(enhanced_rgb)
    plt.title("Y通道增强后图像(系数1.2)")
    plt.axis('off')

    # YUV各通道可视化
    plt.subplot(3, 3, 4)
    plt.imshow(Y_channel, cmap='gray')
    plt.title("Y通道(亮度)")
    plt.axis('off')

    plt.subplot(3, 3, 5)
    plt.imshow(U_channel, cmap='gray')
    plt.title("U通道(色度)")
    plt.axis('off')

    plt.subplot(3, 3, 6)
    plt.imshow(V_channel, cmap='gray')
    plt.title("V通道(色度)")
    plt.axis('off')

    # 显示YUV图像(需要调整显示方式)
    plt.subplot(3, 3, 7)
    plt.imshow(imgyuv[:, :, 0], cmap='gray')
    plt.title("Y通道原始显示")
    plt.axis('off')

    plt.subplot(3, 3, 8)
    plt.imshow(imgyuv[:, :, 1], cmap='gray')
    plt.title("U通道原始显示(中心128)")
    plt.axis('off')

    plt.subplot(3, 3, 9)
    plt.imshow(imgyuv[:, :, 2], cmap='gray')
    plt.title("V通道原始显示(中心128)")
    plt.axis('off')

    plt.tight_layout()
    plt.show()
