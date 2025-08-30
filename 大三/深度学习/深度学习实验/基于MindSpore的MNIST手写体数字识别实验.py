#导入相关依赖库
import  os
import numpy as np
from matplotlib import pyplot as plt

import mindspore as ms

#nn中有各种神经网络层如：Dense，ReLu
#context模块用于设置实验环境和实验设备
#load_checkpoint, load_param_into_net将模型参数存入parameter的字典中，并将参数加载到网络中


from mindspore import nn, context, load_checkpoint, load_param_into_net, Tensor

#dataset模块用于处理数据形成数据集
import mindspore.dataset as ds


#transforms模块用于转换数据类型
#vision模块用于转换图像，这是一个基于opencv的高级API
from mindspore.dataset import transforms, vision


#Model用于创建模型对象，完成网络搭建和编译，并用于训练和评估;
#LossMonitor可以在训练过程中返回LOSS值作为监控指标；
#导入Accuracy作为评价指标。
from mindspore.train import Model, LossMonitor, Accuracy, CheckpointConfig, ModelCheckpoint
import mindspore.ops as ops
from mindspore import dtype as mstype
from mindspore.common.initializer import Normal


#设定运行模式为动态图模式，并且运行设备为昇腾芯片
context.set_context(mode=context.GRAPH_MODE, device_target='CPU')

#MindSpore内置方法读取MNIST数据集
ds_train = ds.MnistDataset(os.path.join(r'./MNIST_Data', "train"))
ds_test = ds.MnistDataset(os.path.join(r'./MNIST_Data', "test"))


print('训练数据集数量：',ds_train.get_dataset_size())
print('测试数据集数量：',ds_test.get_dataset_size())
#该数据集可以通过create_dict_iterator()转换为迭代器形式，然后通过__next__()一个个输出样本
image=ds_train.create_dict_iterator().__next__()
print(type(image))
print('图像长/宽/通道数：',image['image'].shape)
#一共10类，用0-9的数字表达类别。
print('一张图像的标签样式：',image['label'])


DATA_DIR_TRAIN = "./MNIST_Data/train" # 训练集信息
DATA_DIR_TEST = "./MNIST_Data/test" # 测试集信息

def create_dataset(training=True, batch_size=512, resize=(28, 28),rescale=1/255, shift=-0.5, buffer_size=64):
    ds = ms.dataset.MnistDataset(DATA_DIR_TRAIN if training else DATA_DIR_TEST, shuffle=True)

    #定义改变形状、归一化和更改图片维度的操作。
    trans_transform = [
        #改为（28,28）的形状
        vision.Resize(resize),
        #rescale方法可以对数据集进行归一化和标准化操作，这里就是将像素值归一到0和1之间，shift参数可以让值域偏移至-0.5和0.5之间
        vision.Rescale(rescale, shift),
        #由高度、宽度、深度改为深度、高度、宽度
        vision.HWC2CHW(),
    ]
    label_transform = transforms.TypeCast(ms.int32)

    # 利用map操作对原数据集进行调整
    ds = ds.map(operations=trans_transform, input_columns=["image"])
    ds = ds.map(operations=label_transform, input_columns=["label"])

    ds = ds.batch(batch_size, drop_remainder=True)

    return ds

#显示前10张图片以及对应标签,检查图片是否是正确的数据集
dataset_show = create_dataset(training=False)
data = dataset_show.create_dict_iterator().__next__()
images = data['image'].asnumpy()
labels = data['label'].asnumpy()

for i in range(1,11):
    plt.subplot(2, 5, i)
    #利用squeeze方法去掉多余的一个维度
    plt.imshow(np.squeeze(images[i]))
    plt.title('Number: %s' % labels[i])
    plt.xticks([])
plt.show()
plt.savefig('input.jpg')
#利用定义类的方式生成网络，Mindspore中定义网络需要继承nn.cell。在init方法中定义该网络需要的神经网络层
#在construct方法中梳理神经网络层与层之间的关系。
class ForwardNN(nn.Cell):
    def __init__(self):
        super(ForwardNN, self).__init__()
        self.flatten = nn.Flatten()
        self.relu = nn.ReLU()
        self.fc1 = nn.Dense(784, 512, activation='relu')
        self.fc2 = nn.Dense(512, 256, activation='relu')
        self.fc3 = nn.Dense(256, 128, activation='relu')
        self.fc4 = nn.Dense(128, 64, activation='relu')
        self.fc5 = nn.Dense(64, 32, activation='relu')
        self.fc6 = nn.Dense(32, 10, activation='softmax')

    def construct(self, input_x):
        output = self.flatten(input_x)
        output = self.fc1(output)
        output = self.fc2(output)
        output = self.fc3(output)
        output = self.fc4(output)
        output = self.fc5(output)
        output = self.fc6(output)
        return output

    
class LeNet5(nn.Cell):
    """
    MindSpore实现的LeNet-5模型

    参数:
        num_classes: 输出类别数，默认10(MNIST数据集)
    """
    def __init__(self, num_classes=10):
        super(LeNet5, self).__init__()
        # 预先定义初始化器
        weight_init = Normal(0.02)

        # 特征提取部分
        self.conv1 = nn.Conv2d(1, 6, kernel_size=5, stride=1, pad_mode='same', weight_init=weight_init)
        self.relu = nn.ReLU()
        self.max_pool1 = nn.MaxPool2d(kernel_size=2, stride=2)

        self.conv2 = nn.Conv2d(6, 16, kernel_size=5, stride=1, pad_mode='valid', weight_init=weight_init)
        self.max_pool2 = nn.MaxPool2d(kernel_size=2, stride=2)

        # 分类器部分
        self.flatten = nn.Flatten()
        self.fc1 = nn.Dense(16 * 5 * 5, 120, weight_init=weight_init)
        self.fc2 = nn.Dense(120, 84, weight_init=weight_init)
        self.fc3 = nn.Dense(84, num_classes, weight_init=weight_init)

    def construct(self, x):
        # 特征提取
        x = self.conv1(x)
        x = self.relu(x)
        x = self.max_pool1(x)

        x = self.conv2(x)
        x = self.relu(x)
        x = self.max_pool2(x)

        # 分类器
        x = self.flatten(x)
        x = self.fc1(x)
        x = self.relu(x)
        x = self.fc2(x)
        x = self.relu(x)
        x = self.fc3(x)

        return x
    
    
lr = 0.001
num_epoch = 10
momentum = 0.9

# net = ForwardNN()
net = LeNet5()
#定义loss函数，改函数不需要求导，可以给离散的标签值，且loss值为均值
loss = nn.SoftmaxCrossEntropyWithLogits( sparse=True, reduction='mean')
#定义准确率为评价指标，用于评价模型
metrics={"Accuracy": Accuracy()}
#定义优化器为Adam优化器，并设定学习率
opt = nn.Adam(net.trainable_params(), lr)

#生成验证集，验证集不需要训练，所以不需要repeat
ds_eval = create_dataset(False, batch_size=32)
#模型编译过程，将定义好的网络、loss函数、评价指标、优化器编译
model = Model(net, loss, opt, metrics)

config_ck = CheckpointConfig(save_checkpoint_steps=1,keep_checkpoint_max=1)
ckpoint_cb = ModelCheckpoint(prefix= "checkpoint_classification", directory='./', config=config_ck)

#生成训练集
ds_train = create_dataset(True, batch_size=32)
print("============== Starting Training ==============")
#训练模型，用loss作为监控指标，并利用昇腾芯片的数据下沉特性进行训练
model.train(num_epoch, ds_train, callbacks=[LossMonitor(1875), ckpoint_cb], dataset_sink_mode=True)

#使用测试集评估模型，打印总体准确率
metrics_result=model.eval(ds_eval)
print(metrics_result)



# 测试

from mindspore import load_checkpoint, load_param_into_net, Tensor

# 将模型参数存入parameter的字典中，这里加载的是采用load_checkpoint接口
param_dict = load_checkpoint("./checkpoint_classification-10_1875.ckpt")
# 重新定义一个LeNet5神经网络
net = LeNet5()
# 将参数加载到网络中
load_param_into_net(net, param_dict)
model = Model(network=net, loss_fn=loss, optimizer=opt, metrics={"Accuracy": nn.Accuracy()})
data_test = dataset_show.create_dict_iterator()
data = next(data_test)
images = data["image"].asnumpy()
labels = data["label"].asnumpy()

# 使用函数model.predict预测image对应分类
output = model.predict(Tensor(data['image']))
predicted = np.argmax(output.asnumpy(), axis=1)

plt.figure()
for i in range(1, 9):
    plt.subplot(2, 4, i)
    plt.imshow(images[i-1].squeeze(), cmap="gray")
    plt.title('Number: %s' % predicted[i-1])
plt.show()
plt.savefig('result.jpg')
