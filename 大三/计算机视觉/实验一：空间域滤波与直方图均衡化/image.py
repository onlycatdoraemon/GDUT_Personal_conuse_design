import numpy as np
import cv2
import math
import os
from matplotlib import pyplot as plt

# 平滑核
averageKernel = np.array([[1 / 9, 1 / 9, 1 / 9],
                          [1 / 9, 1 / 9, 1 / 9],
                          [1 / 9, 1 / 9, 1 / 9]]).astype(np.float32)

weightedAverageKernel = np.array([[1 / 16, 2 / 16, 1 / 16],
                                  [2 / 16, 4 / 16, 2 / 16],
                                  [1 / 16, 2 / 16, 1 / 16]]).astype(np.float32)

# 锐化核
lapalicanKernel = np.array([[0.0, -1.0, 0.0],
                            [-1.0, 5.0, -1.0],
                            [0.0, -1.0, 0.0]]).astype(np.float32)


def getGrayImg(img):
    gray = np.zeros((img.shape[0], img.shape[1]), np.uint8)
    timg = img.astype(np.float32)
    for i in range(timg.shape[0]):
        for j in range(timg.shape[1]):
            gray_intensity = timg[i][j][0] * 0.114 + timg[i][j][1] * 0.587 + timg[i][j][2] * 0.299
            gray[i][j] = np.round(gray_intensity).astype(np.uint8)
    return gray


def paddingWithZero(img):
    padding_img = np.zeros((img.shape[0] + 2, img.shape[1] + 2), np.uint8)
    padding_img[1:img.shape[0] + 1, 1:img.shape[1] + 1] = img
    return padding_img


def paddingWithNeighbor(img):
    padding_img = np.zeros((img.shape[0] + 2, img.shape[1] + 2), np.uint8)
    padding_img[1:img.shape[0] + 1, 1:img.shape[1] + 1] = img

    # 填充边界
    padding_img[0, 1:-1] = img[0, :]  # 上边界
    padding_img[-1, 1:-1] = img[-1, :]  # 下边界
    padding_img[1:-1, 0] = img[:, 0]  # 左边界
    padding_img[1:-1, -1] = img[:, -1]  # 右边界

    # 填充四个角
    padding_img[0, 0] = img[0, 0]
    padding_img[0, -1] = img[0, -1]
    padding_img[-1, 0] = img[-1, 0]
    padding_img[-1, -1] = img[-1, -1]

    return padding_img


def Filtering2D(img, filter):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    img = img.astype(np.float32)
    for i in range(filtered_img.shape[0]):
        for j in range(filtered_img.shape[1]):
            window = img[i:i + 3, j:j + 3]
            pixel = np.sum(window * filter)
            filtered_img[i][j] = np.clip(pixel, 0, 255).astype(np.uint8)
    return filtered_img


def denoisewithOrderStatisticsFilter(img):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    for i in range(filtered_img.shape[0]):
        for j in range(filtered_img.shape[1]):
            window = img[i:i + 3, j:j + 3]
            pixel = np.median(window)
            filtered_img[i][j] = pixel
    return filtered_img


def statisticalFilter(img, mode='median'):
    filtered_img = np.zeros((img.shape[0] - 2, img.shape[1] - 2), np.uint8)
    for i in range(filtered_img.shape[0]):
        for j in range(filtered_img.shape[1]):
            window = img[i:i + 3, j:j + 3]
            if mode == 'median':
                pixel = np.median(window)
            elif mode == 'max':
                pixel = np.max(window)
            elif mode == 'min':
                pixel = np.min(window)
            elif mode == 'mean':
                pixel = np.mean(window)
            filtered_img[i][j] = np.clip(pixel, 0, 255).astype(np.uint8)
    return filtered_img


def add_gaussian_noise(img, mean=0, sigma=25):
    row, col = img.shape
    gauss = np.random.normal(mean, sigma, (row, col))
    noisy = img + gauss
    return np.clip(noisy, 0, 255).astype(np.uint8)


def add_salt_pepper_noise(img, prob=0.05):
    output = np.copy(img)
    # 盐噪声
    salt = np.ceil(prob * img.size * 0.5)
    coords = [np.random.randint(0, i - 1, int(salt)) for i in img.shape]
    output[coords] = 255
    # 椒噪声
    pepper = np.floor(prob * img.size * 0.5)
    coords = [np.random.randint(0, i - 1, int(pepper)) for i in img.shape]
    output[coords] = 0
    return output


def getPSNR(ori_img, en_img):
    MAX = 255.0
    ori_img = ori_img.astype(np.float32)
    en_img = en_img.astype(np.float32)
    mse = np.mean((ori_img - en_img) ** 2)
    if mse == 0:
        return float('inf')
    return 10 * math.log(MAX * MAX / mse, 10)


def compare_borders(original, filtered1, filtered2, title1, title2):
    plt.figure(figsize=(12, 4))
    plt.subplot(131)
    plt.imshow(original[:50, :50], cmap='gray')
    plt.title('Original Border')
    plt.subplot(132)
    plt.imshow(filtered1[:50, :50], cmap='gray')
    plt.title(title1)
    plt.subplot(133)
    plt.imshow(filtered2[:50, :50], cmap='gray')
    plt.title(title2)
    plt.tight_layout()
    plt.show()


if __name__ == '__main__':
    # 1. 原始图像处理
    img = cv2.imread("test/1.jpg")
    if img is None:
        print("Error: Image not found")
        exit()

    gray = getGrayImg(img)
    cv2.imwrite("original.jpg", gray)

    # 2. 边界处理对比
    zero_padded = paddingWithZero(gray)
    neighbor_padded = paddingWithNeighbor(gray)

    zero_filtered = Filtering2D(zero_padded, averageKernel)
    neighbor_filtered = Filtering2D(neighbor_padded, averageKernel)

    compare_borders(gray, zero_filtered, neighbor_filtered,
                    'Zero Padding', 'Neighbor Padding')

    # 3. 平滑和锐化
    smoothed = Filtering2D(paddingWithNeighbor(gray), weightedAverageKernel)
    sharpened = Filtering2D(paddingWithNeighbor(smoothed), lapalicanKernel)

    cv2.imwrite("smoothed.jpg", smoothed)
    cv2.imwrite("sharpened.jpg", sharpened)

    # 4. 噪声实验
    # 椒盐噪声
    salt_pepper = add_salt_pepper_noise(gray)
    cv2.imwrite("salt_pepper.jpg", salt_pepper)

    # 高斯噪声
    gaussian_noise = add_gaussian_noise(gray)
    cv2.imwrite("gaussian_noise.jpg", gaussian_noise)

    # 5. 滤波处理
    # 椒盐噪声处理
    sp_mean = Filtering2D(paddingWithNeighbor(salt_pepper), averageKernel)
    sp_median = denoisewithOrderStatisticsFilter(paddingWithNeighbor(salt_pepper))

    # 高斯噪声处理
    gauss_mean = Filtering2D(paddingWithNeighbor(gaussian_noise), averageKernel)
    gauss_median = denoisewithOrderStatisticsFilter(paddingWithNeighbor(gaussian_noise))

    cv2.imwrite("sp_mean.jpg", sp_mean)
    cv2.imwrite("sp_median.jpg", sp_median)
    cv2.imwrite("gauss_mean.jpg", gauss_mean)
    cv2.imwrite("gauss_median.jpg", gauss_median)

    # 6. 结果分析
    print("\n=== 实验结果分析 ===")
    print(f"平滑处理PSNR: {getPSNR(gray, smoothed):.2f} dB")
    print(f"锐化处理PSNR: {getPSNR(smoothed, sharpened):.2f} dB")

    print("\n椒盐噪声处理效果:")
    print(f"均值滤波PSNR: {getPSNR(gray, sp_mean):.2f} dB")
    print(f"中值滤波PSNR: {getPSNR(gray, sp_median):.2f} dB")

    print("\n高斯噪声处理效果:")
    print(f"均值滤波PSNR: {getPSNR(gray, gauss_mean):.2f} dB")
    print(f"中值滤波PSNR: {getPSNR(gray, gauss_median):.2f} dB")

    print("\n=== 滤波器特性总结 ===")
    print("1. 均值滤波：")
    print("   - 优点：有效平滑高斯噪声")
    print("   - 缺点：导致图像模糊，对椒盐噪声效果差")

    print("\n2. 中值滤波：")
    print("   - 优点：对椒盐噪声效果极佳，能较好保留边缘")
    print("   - 缺点：对高斯噪声效果一般")

    print("\n3. 高斯平滑：")
    print("   - 优点：平滑效果自然，保留更多图像信息")
    print("   - 缺点：计算量较大")

    print("\n4. 拉普拉斯锐化：")
    print("   - 优点：增强边缘和细节")
    print("   - 缺点：会放大噪声，不适合噪声严重的图像")

    # 显示所有结果
    cv2.waitKey(0)
    cv2.destroyAllWindows()