import cv2
import numpy as np
import math
import matplotlib.pyplot as plt
from matplotlib.font_manager import FontProperties

# 设置中文字体
plt.rcParams['font.sans-serif'] = ['SimHei']  # 使用黑体
plt.rcParams['axes.unicode_minus'] = False  # 解决负号显示问题


def getGrayImg(img):
    gray = np.zeros((img.shape[0], img.shape[1]), np.uint8)
    timg = img.astype(np.float32)
    for i in range(timg.shape[0]):
        for j in range(timg.shape[1]):
            # R*0.299 + G*0.587 + B*0.114
            gray_intensity = timg[i][j][0] * 0.114 + timg[i][j][1] * 0.587 + timg[i][j][2] * 0.299
            gray[i][j] = np.round(gray_intensity).astype(np.uint8)
    return gray


def get_histogram(gray_img):
    Pr = np.zeros(256, np.int32)  # Hash Table
    for i in range(gray_img.shape[0]):
        for j in range(gray_img.shape[1]):
            intensity = gray_img[i, j]
            Pr[intensity] += 1

    total_pixels = gray_img.shape[0] * gray_img.shape[1]
    Pr_normalized = Pr / total_pixels

    S = np.zeros(256, np.float32)
    pre_sum = 0
    for i in range(256):
        pre_sum += Pr_normalized[i]
        S[i] = pre_sum

    S = S * 255
    S = np.round(S).astype(np.uint8)
    Ps = np.zeros(256, np.float32)

    for i in range(256):
        Ps[S[i]] = Ps[S[i]] + Pr_normalized[i] * total_pixels

    return S, Pr, Pr_normalized


def image_equalization(img, S):
    img_eq = np.zeros((img.shape[0], img.shape[1]), np.uint8)
    for i in range(img.shape[0]):
        for j in range(img.shape[1]):
            img_eq[i, j] = S[img[i, j]]
    return img_eq


def getPSNR(ori_img, en_img):
    MAX = 255.0
    total = 0.0
    for i in range(ori_img.shape[0]):
        for j in range(ori_img.shape[1]):
            diff = float(ori_img[i][j]) - float(en_img[i][j])
            total = total + diff ** 2
    MSE = total / (ori_img.shape[0] * ori_img.shape[1])
    if MSE == 0:
        return float('inf')
    PSNR = 10 * math.log(MAX * MAX / MSE, 10)
    return PSNR


if __name__ == '__main__':
    img = cv2.imread("test/Lena.jpg")
    gray = getGrayImg(img)
    S, Pr, Pr_normalized = get_histogram(gray)
    img_eq = image_equalization(gray, S)
    psnr = getPSNR(gray, img_eq)
    print("PSNR值:", psnr)
    cv2.imwrite("Lena_均衡化后.jpg", img_eq)

    # 计算CDF
    cdf = np.cumsum(Pr_normalized)

    # 可视化
    plt.figure(figsize=(12, 8))
    plt.suptitle('直方图均衡化结果', fontsize=16)

    # 原始图像和均衡化图像
    plt.subplot(2, 3, 1)
    plt.imshow(gray, cmap='gray')
    plt.title('原始图像')
    plt.axis('off')

    plt.subplot(2, 3, 2)
    plt.imshow(img_eq, cmap='gray')
    plt.title('均衡化后的图像')
    plt.axis('off')

    # 原始直方图
    plt.subplot(2, 3, 3)
    plt.bar(range(256), Pr, width=1.0)
    plt.title('原始直方图')
    plt.xlim([0, 255])

    # 均衡化直方图
    plt.subplot(2, 3, 4)
    hist_eq, _ = np.histogram(img_eq.flatten(), 256, [0, 256])
    plt.bar(range(256), hist_eq, width=1.0)
    plt.title('均衡化直方图')
    plt.xlim([0, 255])

    # CDF曲线
    plt.subplot(2, 3, 5)
    plt.plot(range(256), cdf * 255, 'r')
    plt.title('累积分布函数(CDF)')
    plt.xlim([0, 255])
    plt.ylim([0, 255])

    plt.tight_layout()
    plt.savefig('直方图均衡化结果.png', dpi=300, bbox_inches='tight')
    plt.show()