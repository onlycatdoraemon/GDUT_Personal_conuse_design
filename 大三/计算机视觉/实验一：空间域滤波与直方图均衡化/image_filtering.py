import numpy as np
import cv2
import math
import os

# 平均平滑核
averageKernel = np.array([[1 / 9, 1 / 9, 1 / 9],
                          [1 / 9, 1 / 9, 1 / 9],
                          [1 / 9, 1 / 9, 1 / 9]]).astype(np.float32)

# 高斯平滑核
weightedAverageKernel = np.array([[1 / 16, 2 / 16, 1 / 16],
                                  [2 / 16, 4 / 16, 2 / 16],
                                  [1 / 16, 2 / 16, 1 / 16]]).astype(np.float32)

# 拉普拉斯锐化核
lapalicanKernel = np.array([[0.0, -1.0, 0.0],
                            [-1.0, 5.0, -1.0],
                            [0.0, -1.0, 0.0]]).astype(np.float32)


def getGrayImg(img):
    gray = np.zeros((img.shape[0], img.shape[1]), np.uint8)
    timg = img.astype(np.float32)
    for i in range(timg.shape[0]):
        for j in range(timg.shape[1]):
            # R*0.299 + G*0.587 + B*0.114
            gray_intensity = timg[i][j][0] * 0.114 + timg[i][j][1] * 0.587 + timg[i][j][2] * 0.299
            gray[i][j] = np.round(gray_intensity).astype(np.uint8)
    return gray


def paddingWithZero(img):
    padding_img = np.zeros((img.shape[0] + 2, img.shape[1] + 2), np.uint8)
    padding_img[1: img.shape[0] + 1, 1: img.shape[1] + 1] = img
    return padding_img


def paddingWithNeighbor(img):
    padding_img = np.zeros((img.shape[0] + 2, img.shape[1] + 2), np.uint8)
    padding_img[1: img.shape[0] + 1, 1: img.shape[1] + 1] = img
    for i in range(1, img.shape[0] + 1):
        padding_img[i][0] = img[i - 1][0]  # 第一列
        padding_img[i][img.shape[1] + 1] = img[i - 1][img.shape[1] - 1]  # 最后一列

    for i in range(1, img.shape[1] + 1):
        padding_img[0][i] = img[0][i - 1]  # 第一行
        padding_img[img.shape[0] + 1][i] = img[img.shape[0] - 1][i - 1]  # 最后一行
    return padding_img


def Filtering2D(img, filter):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    img = img.astype(np.float32)
    for i in range(0, filtered_img.shape[0]):
        for j in range(0, filtered_img.shape[1]):
            # 实现2D滤波
            window = img[i:i + 3, j:j + 3]  # 获取3x3邻域
            pixel = np.sum(window * filter)  # 卷积运算
            filtered_img[i][j] = np.clip(pixel, 0.0, 255.0).astype(np.uint8)
    return filtered_img


def denoisewithOrderStatisticsFilter(img):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    for i in range(0, filtered_img.shape[0]):
        for j in range(0, filtered_img.shape[1]):
            # 获取3x3邻域
            window = img[i:i + 3, j:j + 3]
            # 实现中值滤波
            pixel = np.median(window)
            filtered_img[i][j] = pixel
    return filtered_img

def statisticalFilter(img, mode='median'):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    for i in range(filtered_img.shape[0]):
        for j in range(filtered_img.shape[1]):
            window = img[i:i+3, j:j+3]
            # 根据模式选择统计量
            if mode == 'median':
                pixel = np.median(window)
            elif mode == 'max':
                pixel = np.max(window)
            elif mode == 'min':
                pixel = np.min(window)
            elif mode == 'mean':
                pixel = np.mean(window)
            else:
                raise ValueError("Unsupported mode: {}".format(mode))
            # 限制像素范围并转换类型
            filtered_img[i][j] = np.clip(pixel, 0, 255).astype(np.uint8)
    return filtered_img


def getPSNR(ori_img, en_img):
    MAX = 255
    total = 0
    ori_img = ori_img.astype(np.float32)
    en_img = en_img.astype(np.float32)
    for i in range(ori_img.shape[0]):
        for j in range(ori_img.shape[1]):
            total = total + (ori_img[i][j] - en_img[i][j]) ** 2
    MSE = total / (ori_img.shape[0] * ori_img.shape[1])
    PSNR = 10 * math.log(MAX * MAX / MSE, 10)
    return PSNR


if __name__ == '__main__':
    # 1. 平滑低通滤波
    img = cv2.imread("test/1.jpg")
    img = getGrayImg(img)
    cv2.imshow('original image', img)
    img_padding = paddingWithNeighbor(img)
    filtered_img = Filtering2D(img_padding, weightedAverageKernel)
    cv2.imshow('smoothed image', filtered_img)
    cv2.imwrite("1_enhanced.jpg", filtered_img)

    # 2. 锐化高通滤波
    sharpened_img = Filtering2D(paddingWithNeighbor(filtered_img), lapalicanKernel)
    cv2.imshow('sharpened image', sharpened_img)
    cv2.imwrite("1_sharpened.jpg", sharpened_img)

    # 3. 对椒盐噪声图像进行去噪
    salt_pepper_img = cv2.imread("test/2.jpg", cv2.IMREAD_GRAYSCALE)
    cv2.imshow('salt pepper noise', salt_pepper_img)

    # 均值滤波
    mean_filtered = Filtering2D(paddingWithNeighbor(salt_pepper_img), averageKernel)
    cv2.imshow('mean filtered', mean_filtered)
    cv2.imwrite("2_mean_filtered.jpg", mean_filtered)

    # 中值滤波
    median_filtered = denoisewithOrderStatisticsFilter(paddingWithNeighbor(salt_pepper_img))
    cv2.imshow('median filtered', median_filtered)
    cv2.imwrite("2_median_filtered.jpg", median_filtered)

    # 最大值滤波
    padded_img = paddingWithNeighbor(salt_pepper_img)  # 统一填充处理
    max_filtered = statisticalFilter(padded_img, mode='max')
    cv2.imshow('max filtered', max_filtered)
    cv2.imwrite("2_max_filtered.jpg", max_filtered)

    # 最小值滤波
    min_filtered = statisticalFilter(padded_img, mode='min')
    cv2.imshow('min filtered', min_filtered)
    cv2.imwrite("2_min_filtered.jpg", min_filtered)



    # 计算PSNR
    print(f"图像增强：")
    print(f"平滑后PSNR: {getPSNR(img, filtered_img)}")
    print(f"锐化后PSNR: {getPSNR(filtered_img, sharpened_img)}")
    print(f"椒盐去噪图像：")
    print(f"均值滤波PSNR: {getPSNR(salt_pepper_img, mean_filtered)}")
    print(f"中值滤波PSNR: {getPSNR(salt_pepper_img, median_filtered)}")
    print(f"最大值滤波PSNR: {getPSNR(salt_pepper_img, max_filtered)}")
    print(f"最小值滤波PSNR: {getPSNR(salt_pepper_img, min_filtered)}")

    cv2.waitKey(0)
    cv2.destroyAllWindows()