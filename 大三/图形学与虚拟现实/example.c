#define _CRT_SECURE_NO_WARNINGS
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <GL/freeglut.h> // 使用 FreeGLUT 替代 GLUT
#include <math.h>
#include <float.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif
#ifndef GL_BGR
#define GL_BGR 0x80E0
#endif

typedef struct
{
    int numVertices;
    int numEdges;
    int numFaces;
    float *vertices;
    float *originalVertices;
    float *normals;
    int *edges;
    int *faces;
    int *faceSizes;
    float *texCoords;
} Mesh;

enum RenderMode
{
    RENDER_VERTICES,
    RENDER_EDGES,
    RENDER_FACES,
    RENDER_LIT,
    RENDER_TEXTURED
};

// 全局变量
Mesh *g_mesh = NULL;
float g_angle = 0.0f;
enum RenderMode g_renderMode = RENDER_TEXTURED;
int isTransforming = 0;
float transformProgress = 0.0f;
// float Q1[3] = { 0.0f, 0.0f, 1.0f };
float Q1[3] = {0.5f, 0.5f, 0.5f};
float Q2[3] = {0.0f, 0.0f, -1.0f};
float lastQ1[3] = {0.0f, 0.0f, 1.0f};
float lastQ2[3] = {0.0f, 0.0f, -1.0f};
float Q1_initial[3] = {0.0f, 0.0f, 1.0f};
float Q2_initial[3] = {0.0f, 0.0f, -1.0f};
int firstTransformation = 1;
float centerTarget[3];
float scaleTarget;
float rotationAxis[3];
float rotationAngle;
float lightPos[4] = {-50.0f, 0.0f, -5.0f, 0.0f};
int enableShadows = 1;
float shadowBias = 0.0001f;
GLuint planetTextureID;
GLuint backgroundTextureID; // 添加背景纹理ID

// 鼠标交互相关变量
int mouseX = 0, mouseY = 0;
int lastMouseX = 0, lastMouseY = 0;
int mouseLeftDown = 0;
int mouseRightDown = 0;
int mouseMiddleDown = 0;
float rotateX = 0.0f;
float rotateY = 0.0f;
float translateX = 0.0f;
float translateY = 0.0f;
float translateZ = -5.0f;
float scale = 1.0f;
int pickMode = 0;
int vertexSelectionMode = 0;
int selectedVertex = -1;

// 生成球面网格函数（无倾斜）
void SphereMesh(int m, int n, const char *fName)
{
    if (m < 3 || n < 2)
    {
        fprintf(stderr, "Error: m must be >= 3 and n must be >= 2\n");
        return;
    }

    FILE *fp = fopen(fName, "w");
    if (!fp)
    {
        perror("Error opening file");
        return;
    }

    // 计算网格尺寸
    int nV = m * (n - 1) + 2; // 顶点数 = 中间层点 + 两极
    int nE = 2 * m * n - m;   // 边数 = 经线边 + 纬线边
    int nF = m * n;           // 面数 = 三角形面*2 + 四边形面

    // 写入网格基本信息
    fprintf(fp, "%d, %d, %d\n", nV, nE, nF);

    // 生成并写入顶点坐标（无倾斜）
    // 1. 北极点 (0)
    double nx = 0.0, ny = 0.0, nz = 1.0;
    fprintf(fp, "%.6f, %.6f, %.6f\n", nx, ny, nz);

    // 2. 中间层点 (1 到 m*(n-1))
    for (int j = 1; j < n; j++)
    {
        double phi = j * M_PI / n;
        double sin_phi = sin(phi);
        double cos_phi = cos(phi);

        for (int i = 0; i < m; i++)
        {
            double theta = 2 * i * M_PI / m;
            double x = sin_phi * cos(theta);
            double y = sin_phi * sin(theta);
            double z = cos_phi;

            fprintf(fp, "%.6f, %.6f, %.6f\n", x, y, z);
        }
    }

    // 3. 南极点 (m*(n-1)+1)
    double sx = 0.0, sy = 0.0, sz = -1.0;
    fprintf(fp, "%.6f, %.6f, %.6f\n", sx, sy, sz);

    // 生成并写入边信息
    // 1. 经线边 (共 m*n 条)
    for (int i = 0; i < m; i++)
    {
        // 北极到第一层
        fprintf(fp, "%d, %d\n", 0, 1 + i);

        // 中间层之间
        for (int j = 1; j < n - 1; j++)
        {
            int v1 = 1 + (j - 1) * m + i;
            int v2 = 1 + j * m + i;
            fprintf(fp, "%d, %d\n", v1, v2);
        }

        // 最后一层到南极
        int last_v = 1 + (n - 2) * m + i;
        fprintf(fp, "%d, %d\n", last_v, nV - 1);
    }

    // 2. 纬线边 (共 m*(n-1) 条)
    for (int j = 0; j < n - 1; j++)
    {
        int base = 1 + j * m;
        for (int i = 0; i < m; i++)
        {
            int v1 = base + i;
            int v2 = base + (i + 1) % m;
            fprintf(fp, "%d, %d\n", v1, v2);
        }
    }

    // 生成并写入面信息
    // 1. 北极三角形 (m个)
    for (int i = 0; i < m; i++)
    {
        int v1 = 1 + i;
        int v2 = 1 + (i + 1) % m;
        fprintf(fp, "%d, %d, %d\n", 0, v1, v2);
    }

    // 2. 中间四边形带 (m*(n-2)个)
    for (int j = 0; j < n - 2; j++)
    {
        int base1 = 1 + j * m;       // 上层顶点基址
        int base2 = 1 + (j + 1) * m; // 下层顶点基址

        for (int i = 0; i < m; i++)
        {
            int v1 = base1 + i;
            int v2 = base1 + (i + 1) % m;
            int v3 = base2 + (i + 1) % m;
            int v4 = base2 + i;
            fprintf(fp, "%d, %d, %d, %d\n", v1, v2, v3, v4);
        }
    }

    // 3. 南极三角形 (m个)
    int south_pole = nV - 1;
    int base = 1 + (n - 2) * m; // 最底层基址
    for (int i = 0; i < m; i++)
    {
        int v1 = base + i;
        int v2 = base + (i + 1) % m;
        fprintf(fp, "%d, %d, %d\n", south_pole, v2, v1); // 修正为逆时针顺序
    }

    fclose(fp);
}

// 计算面的法线
void calculateFaceNormal(float *v1, float *v2, float *v3, float *normal)
{
    float edge1[3] = {v2[0] - v1[0], v2[1] - v1[1], v2[2] - v1[2]};
    float edge2[3] = {v3[0] - v1[0], v3[1] - v1[1], v3[2] - v1[2]};

    normal[0] = edge1[1] * edge2[2] - edge1[2] * edge2[1];
    normal[1] = edge1[2] * edge2[0] - edge1[0] * edge2[2];
    normal[2] = edge1[0] * edge2[1] - edge1[1] * edge2[0];

    float length = sqrt(normal[0] * normal[0] + normal[1] * normal[1] + normal[2] * normal[2]);
    if (length > 0.0f)
    {
        normal[0] /= length;
        normal[1] /= length;
        normal[2] /= length;
    }
}

// 计算顶点法线（使用相邻面法线的平均值）
void calculateVertexNormals(Mesh *mesh)
{
    if (!mesh || !mesh->normals)
        return;

    // 初始化所有法线为0
    memset(mesh->normals, 0, 3 * mesh->numVertices * sizeof(float));

    // 对每个面计算法线，并累加到顶点
    for (int i = 0; i < mesh->numFaces; i++)
    {
        int size = mesh->faceSizes[i];
        if (size < 3)
            continue; // 至少需要3个顶点才能计算法线

        float faceNormal[3] = {0.0f, 0.0f, 0.0f};
        float v1[3], v2[3], v3[3];

        // 获取三个顶点
        int vIdx1 = mesh->faces[4 * i];
        int vIdx2 = mesh->faces[4 * i + 1];
        int vIdx3 = mesh->faces[4 * i + 2];

        for (int j = 0; j < 3; j++)
        {
            v1[j] = mesh->vertices[3 * vIdx1 + j];
            v2[j] = mesh->vertices[3 * vIdx2 + j];
            v3[j] = mesh->vertices[3 * vIdx3 + j];
        }

        // 计算面法线
        calculateFaceNormal(v1, v2, v3, faceNormal);

        // 将面法线累加到顶点法线
        for (int j = 0; j < 3; j++)
        {
            mesh->normals[3 * vIdx1 + j] += faceNormal[j];
            mesh->normals[3 * vIdx2 + j] += faceNormal[j];
            mesh->normals[3 * vIdx3 + j] += faceNormal[j];

            // 如果是四边形，处理第四个顶点
            if (size == 4)
            {
                int vIdx4 = mesh->faces[4 * i + 3];
                mesh->normals[3 * vIdx4 + j] += faceNormal[j];
            }
        }
    }

    // 归一化顶点法线
    for (int i = 0; i < mesh->numVertices; i++)
    {
        float len = sqrt(mesh->normals[3 * i] * mesh->normals[3 * i] +
                         mesh->normals[3 * i + 1] * mesh->normals[3 * i + 1] +
                         mesh->normals[3 * i + 2] * mesh->normals[3 * i + 2]);
        if (len > 0.0f)
        {
            mesh->normals[3 * i] /= len;
            mesh->normals[3 * i + 1] /= len;
            mesh->normals[3 * i + 2] /= len;
        }
    }
}

// 计算纹理坐标（球面映射）
void calculateTextureCoordinates(Mesh *mesh)
{
    if (!mesh || !mesh->texCoords)
        return;

    for (int i = 0; i < mesh->numVertices; i++)
    {
        float x = mesh->originalVertices[3 * i];
        float y = mesh->originalVertices[3 * i + 1];
        float z = mesh->originalVertices[3 * i + 2];

        // 计算经度 (0 到 2π)
        float longitude = atan2f(x, z);
        // 计算纬度 (-π/2 到 π/2)
        float latitude = asinf(y);

        float u = 0.5f + atan2f(z, x) / (2.0f * M_PI);
        float v = 0.5f - asinf(y) / M_PI;

        // 确保 u 在 [0,1] 范围内
        if (u < 0.0f)
            u += 1.0f;
        if (u > 1.0f)
            u -= 1.0f;

        // 处理接缝问题
        if (i == 0)
        { // 北极点
            u = 0.5f;
            v = 0.0f;
        }
        else if (i == mesh->numVertices - 1)
        { // 南极点
            u = 0.5f;
            v = 1.0f;
        }

        mesh->texCoords[2 * i] = u;
        mesh->texCoords[2 * i + 1] = v;
    }
}

// 读取网格文件
Mesh *ReadMesh(const char *fName)
{
    FILE *fp = fopen(fName, "r");
    if (!fp)
    {
        perror("Error opening file");
        return NULL;
    }

    // 创建网格对象
    Mesh *mesh = (Mesh *)malloc(sizeof(Mesh));
    if (!mesh)
    {
        fclose(fp);
        return NULL;
    }

    // 读取顶点、边、面数量
    if (fscanf(fp, "%d, %d, %d", &mesh->numVertices, &mesh->numEdges, &mesh->numFaces) != 3)
    {
        fprintf(stderr, "Error reading header\n");
        fclose(fp);
        free(mesh);
        return NULL;
    }

    // 分配内存
    mesh->vertices = (float *)malloc(3 * mesh->numVertices * sizeof(float));
    mesh->originalVertices = (float *)malloc(3 * mesh->numVertices * sizeof(float)); // 新增原始顶点备份
    mesh->normals = (float *)malloc(3 * mesh->numVertices * sizeof(float));          // 新增法线数组
    mesh->edges = (int *)malloc(2 * mesh->numEdges * sizeof(int));
    mesh->faces = (int *)malloc(4 * mesh->numFaces * sizeof(int)); // 最多4个顶点
    mesh->faceSizes = (int *)malloc(mesh->numFaces * sizeof(int));
    mesh->texCoords = (float *)malloc(2 * mesh->numVertices * sizeof(float)); // 新增纹理坐标

    if (!mesh->vertices || !mesh->originalVertices || !mesh->normals || !mesh->edges ||
        !mesh->faces || !mesh->faceSizes || !mesh->texCoords)
    {
        fprintf(stderr, "Memory allocation failed\n");
        fclose(fp);
        if (mesh->vertices)
            free(mesh->vertices);
        if (mesh->originalVertices)
            free(mesh->originalVertices);
        if (mesh->normals)
            free(mesh->normals);
        if (mesh->edges)
            free(mesh->edges);
        if (mesh->faces)
            free(mesh->faces);
        if (mesh->faceSizes)
            free(mesh->faceSizes);
        if (mesh->texCoords)
            free(mesh->texCoords);
        free(mesh);
        return NULL;
    }

    // 读取顶点
    for (int i = 0; i < mesh->numVertices; i++)
    {
        if (fscanf(fp, "%f, %f, %f",
                   &mesh->vertices[3 * i],
                   &mesh->vertices[3 * i + 1],
                   &mesh->vertices[3 * i + 2]) != 3)
        {
            fprintf(stderr, "Error reading vertex %d\n", i);
            fclose(fp);
            free(mesh->vertices);
            free(mesh->originalVertices);
            free(mesh->normals);
            free(mesh->edges);
            free(mesh->faces);
            free(mesh->faceSizes);
            free(mesh->texCoords);
            free(mesh);
            return NULL;
        }
    }

    // 备份原始顶点
    memcpy(mesh->originalVertices, mesh->vertices,
           3 * mesh->numVertices * sizeof(float));

    // 读取边
    for (int i = 0; i < mesh->numEdges; i++)
    {
        if (fscanf(fp, "%d, %d",
                   &mesh->edges[2 * i],
                   &mesh->edges[2 * i + 1]) != 2)
        {
            fprintf(stderr, "Error reading edge %d\n", i);
            fclose(fp);
            free(mesh->vertices);
            free(mesh->originalVertices);
            free(mesh->normals);
            free(mesh->edges);
            free(mesh->faces);
            free(mesh->faceSizes);
            free(mesh->texCoords);
            free(mesh);
            return NULL;
        }
    }

    // 读取面
    for (int i = 0; i < mesh->numFaces; i++)
    {
        // 读取一行数据
        char line[256];
        if (!fgets(line, sizeof(line), fp))
        {
            fprintf(stderr, "Error reading face line\n");
            break;
        }
        // 解析顶点索引
        int count = 0;
        char *token = strtok(line, ",");
        while (token != NULL && count < 4)
        {
            mesh->faces[4 * i + count] = atoi(token);
            count++;
            token = strtok(NULL, ",");
        }
        mesh->faceSizes[i] = count;
    }

    fclose(fp);

    // 计算顶点法线
    calculateVertexNormals(mesh);

    // 计算纹理坐标
    calculateTextureCoordinates(mesh);

    return mesh;
}

// 释放网格内存
void FreeMesh(Mesh *mesh)
{
    if (mesh)
    {
        free(mesh->vertices);
        free(mesh->originalVertices);
        free(mesh->normals);
        free(mesh->edges);
        free(mesh->faces);
        free(mesh->faceSizes);
        free(mesh->texCoords);
        free(mesh);
    }
}

// 绘制背景
void DrawBackground()
{
    if (!backgroundTextureID)
        return;

    glDisable(GL_DEPTH_TEST);
    glDisable(GL_LIGHTING);
    glEnable(GL_TEXTURE_2D);
    glBindTexture(GL_TEXTURE_2D, backgroundTextureID);

    glMatrixMode(GL_PROJECTION);
    glPushMatrix();
    glLoadIdentity();
    gluOrtho2D(0, glutGet(GLUT_WINDOW_WIDTH), 0, glutGet(GLUT_WINDOW_HEIGHT));

    glMatrixMode(GL_MODELVIEW);
    glPushMatrix();
    glLoadIdentity();

    glColor3f(1.0f, 1.0f, 1.0f);
    glBegin(GL_QUADS);
    glTexCoord2f(0.0f, 0.0f);
    glVertex2f(0.0f, 0.0f);
    glTexCoord2f(1.0f, 0.0f);
    glVertex2f((float)glutGet(GLUT_WINDOW_WIDTH), 0.0f);
    glTexCoord2f(1.0f, 1.0f);
    glVertex2f((float)glutGet(GLUT_WINDOW_WIDTH), (float)glutGet(GLUT_WINDOW_HEIGHT));
    glTexCoord2f(0.0f, 1.0f);
    glVertex2f(0.0f, (float)glutGet(GLUT_WINDOW_HEIGHT));
    glEnd();

    glPopMatrix();
    glMatrixMode(GL_PROJECTION);
    glPopMatrix();
    glMatrixMode(GL_MODELVIEW);

    glDisable(GL_TEXTURE_2D);
    glEnable(GL_LIGHTING);
    glEnable(GL_DEPTH_TEST);
}

// 绘制顶点
void DrawVertices(Mesh *mesh)
{
    if (!mesh)
        return;

    glPointSize(6.0f);
    glBegin(GL_POINTS);
    for (int i = 0; i < mesh->numVertices; i++)
    {
        if (i == selectedVertex)
        {
            glColor3f(1.0f, 0.9f, 0.3f);
        }
        else
        {
            glColor3f(0.6f, 0.8f, 1.0f);
        }
        glVertex3fv(&mesh->vertices[3 * i]);
    }
    glEnd();
}

// 绘制边
void DrawEdges(Mesh *mesh)
{
    if (!mesh)
        return;

    glLineWidth(1.5f);
    glColor3f(0.96f, 0.3f, 0.4f); // 珊瑚红

    glBegin(GL_LINES);
    for (int i = 0; i < mesh->numEdges; i++)
    {
        int v1 = mesh->edges[2 * i];
        int v2 = mesh->edges[2 * i + 1];
        glVertex3fv(&mesh->vertices[3 * v1]);
        glVertex3fv(&mesh->vertices[3 * v2]);
    }
    glEnd();
}

// 绘制面
void DrawFaces(Mesh *mesh)
{
    if (!mesh)
        return;

    glColor3f(0.6f, 0.8f, 0.7f); // 薄荷绿

    for (int i = 0; i < mesh->numFaces; i++)
    {
        int size = mesh->faceSizes[i];
        if (size == 3)
        {
            glBegin(GL_TRIANGLES);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i]]);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i + 1]]);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i + 2]]);
            glEnd();
        }
        else if (size == 4)
        {
            glBegin(GL_QUADS);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i]]);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i + 1]]);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i + 2]]);
            glVertex3fv(&mesh->vertices[3 * mesh->faces[4 * i + 3]]);
            glEnd();
        }
    }
}

// 绘制光照效果的面
void DrawLitFaces(Mesh *mesh)
{
    if (!mesh)
        return;

    float ambient[] = {0.2f, 0.2f, 0.2f, 1.0f};  // 环境光：微弱蓝灰
    float diffuse[] = {0.8f, 0.8f, 0.8f, 1.0f};  // 漫反射：标准灰白
    float specular[] = {0.4f, 0.4f, 0.6f, 1.0f}; // 高光：带点蓝光
    float shininess = 77.0f;                     // 聚焦高光（值越高越亮越小）

    glMaterialfv(GL_FRONT, GL_AMBIENT, ambient);
    glMaterialfv(GL_FRONT, GL_DIFFUSE, diffuse);
    glMaterialfv(GL_FRONT, GL_SPECULAR, specular);
    glMaterialf(GL_FRONT, GL_SHININESS, shininess);

    for (int i = 0; i < mesh->numFaces; i++)
    {
        int size = mesh->faceSizes[i];
        if (size == 3)
        {
            glBegin(GL_TRIANGLES);
            for (int j = 0; j < 3; j++)
            {
                int vIdx = mesh->faces[4 * i + j];
                glNormal3fv(&mesh->normals[3 * vIdx]);
                glVertex3fv(&mesh->vertices[3 * vIdx]);
            }
            glEnd();
        }
        else if (size == 4)
        {
            glBegin(GL_QUADS);
            for (int j = 0; j < 4; j++)
            {
                int vIdx = mesh->faces[4 * i + j];
                glNormal3fv(&mesh->normals[3 * vIdx]);
                glVertex3fv(&mesh->vertices[3 * vIdx]);
            }
            glEnd();
        }
    }
}

// 绘制带纹理的面
void DrawTexturedFaces(Mesh *mesh)
{
    if (!mesh || !mesh->texCoords)
        return;

    glEnable(GL_TEXTURE_2D);
    glBindTexture(GL_TEXTURE_2D, planetTextureID);

    float ambient[] = {0.2f, 0.2f, 0.2f, 1.0f};  // 环境光：微弱蓝灰
    float diffuse[] = {0.8f, 0.8f, 0.8f, 1.0f};  // 漫反射：标准灰白
    float specular[] = {0.4f, 0.4f, 0.6f, 1.0f}; // 高光：带点蓝光
    float shininess = 48.0f;                     // 聚焦高光（值越高越亮越小）

    glMaterialfv(GL_FRONT, GL_AMBIENT, ambient);
    glMaterialfv(GL_FRONT, GL_DIFFUSE, diffuse);
    glMaterialfv(GL_FRONT, GL_SPECULAR, specular);
    glMaterialf(GL_FRONT, GL_SHININESS, shininess);

    for (int i = 0; i < mesh->numFaces; i++)
    {
        int size = mesh->faceSizes[i];
        if (size == 3)
        {
            glBegin(GL_TRIANGLES);
            for (int j = 0; j < 3; j++)
            {
                int vIdx = mesh->faces[4 * i + j];
                glTexCoord2fv(&mesh->texCoords[2 * vIdx]);
                glNormal3fv(&mesh->normals[3 * vIdx]);
                glVertex3fv(&mesh->vertices[3 * vIdx]);
            }
            glEnd();
        }
        else if (size == 4)
        {
            glBegin(GL_QUADS);
            for (int j = 0; j < 4; j++)
            {
                int vIdx = mesh->faces[4 * i + j];
                glTexCoord2fv(&mesh->texCoords[2 * vIdx]);
                glNormal3fv(&mesh->normals[3 * vIdx]);
                glVertex3fv(&mesh->vertices[3 * vIdx]);
            }
            glEnd();
        }
    }

    glDisable(GL_TEXTURE_2D);
}

// 计算两个向量的叉积
void crossProduct(float a[3], float b[3], float result[3])
{
    result[0] = a[1] * b[2] - a[2] * b[1];
    result[1] = a[2] * b[0] - a[0] * b[2];
    result[2] = a[0] * b[1] - a[1] * b[0];
}

// 归一化向量
void normalize(float v[3])
{
    float length = sqrt(v[0] * v[0] + v[1] * v[1] + v[2] * v[2]);
    if (length > 0.0f)
    {
        v[0] /= length;
        v[1] /= length;
        v[2] /= length;
    }
}

// 更新网格顶点（根据变换进度）
void UpdateMeshVertices(float t)
{
    if (t == 0.0f)
    {
        memcpy(g_mesh->vertices, g_mesh->originalVertices,
               3 * g_mesh->numVertices * sizeof(float));
        calculateVertexNormals(g_mesh);
        return;
    }

    // 计算当前缩放因子
    float s = 1.0f + t * (scaleTarget - 1.0f);

    // 计算当前旋转角度
    float currentAngle = t * rotationAngle;

    // 计算当前平移向量
    float tx = t * centerTarget[0];
    float ty = t * centerTarget[1];
    float tz = t * centerTarget[2];

    // 构造旋转矩阵（使用罗德里格斯公式）
    float cosA = cos(currentAngle);
    float sinA = sin(currentAngle);
    float ux = rotationAxis[0];
    float uy = rotationAxis[1];
    float uz = rotationAxis[2];

    float R[3][3] = {
        {cosA + ux * ux * (1 - cosA), ux * uy * (1 - cosA) - uz * sinA, ux * uz * (1 - cosA) + uy * sinA},
        {uy * ux * (1 - cosA) + uz * sinA, cosA + uy * uy * (1 - cosA), uy * uz * (1 - cosA) - ux * sinA},
        {uz * ux * (1 - cosA) - uy * sinA, uz * uy * (1 - cosA) + ux * sinA, cosA + uz * uz * (1 - cosA)}};

    // 对每个顶点应用变换：缩放 -> 旋转 -> 平移
    for (int i = 0; i < g_mesh->numVertices; i++)
    {
        float *v = &g_mesh->originalVertices[3 * i];
        float x = v[0] * s;
        float y = v[1] * s;
        float z = v[2] * s;

        // 应用旋转
        float x_rot = R[0][0] * x + R[0][1] * y + R[0][2] * z;
        float y_rot = R[1][0] * x + R[1][1] * y + R[1][2] * z;
        float z_rot = R[2][0] * x + R[2][1] * y + R[2][2] * z;

        // 应用平移
        g_mesh->vertices[3 * i] = x_rot + tx;
        g_mesh->vertices[3 * i + 1] = y_rot + ty;
        g_mesh->vertices[3 * i + 2] = z_rot + tz;
    }

    // 重新计算变换后的法线
    calculateVertexNormals(g_mesh);
}

// 定时器回调函数（用于动画更新）
void timer(int value)
{
    if (isTransforming)
    {
        transformProgress += 0.01f;

        if (transformProgress > 1.0f)
        {
            transformProgress = 1.0f;
            isTransforming = 0;

            memcpy(lastQ1, Q1, 3 * sizeof(float));
            memcpy(lastQ2, Q2, 3 * sizeof(float));
            firstTransformation = 0;
            g_renderMode = RENDER_TEXTURED;
        }

        UpdateMeshVertices(transformProgress);
        glutPostRedisplay();

        if (isTransforming)
        {
            glutTimerFunc(16, timer, 0);
        }
    }
}

// 窗口大小变化回调函数
void reshape(int width, int height)
{
    glViewport(0, 0, width, height);
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    gluPerspective(45.0, (double)width / (double)height, 0.1, 100.0);
    glMatrixMode(GL_MODELVIEW);
}

// 显示回调函数
void display()
{
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

    // 绘制背景
    DrawBackground();

    glLoadIdentity();

    glTranslatef(translateX, translateY, translateZ);
    glRotatef(rotateX, 1.0f, 0.0f, 0.0f);
    glRotatef(rotateY, 0.0f, 1.0f, 0.0f);
    glScalef(scale, scale, scale);

    glLightfv(GL_LIGHT0, GL_POSITION, lightPos);
    glEnable(GL_LIGHTING);
    glEnable(GL_LIGHT0);

    switch (g_renderMode)
    {
    case RENDER_VERTICES:
        glDisable(GL_LIGHTING);
        glDisable(GL_TEXTURE_2D);
        DrawVertices(g_mesh);
        glEnable(GL_LIGHTING);
        break;
    case RENDER_EDGES:
        glDisable(GL_LIGHTING);
        glDisable(GL_TEXTURE_2D);
        DrawEdges(g_mesh);
        glEnable(GL_LIGHTING);
        break;
    case RENDER_FACES:
        glDisable(GL_LIGHTING);
        glDisable(GL_TEXTURE_2D);
        DrawFaces(g_mesh);
        glEnable(GL_LIGHTING);
        break;
    case RENDER_LIT:
        DrawLitFaces(g_mesh);
        break;
    case RENDER_TEXTURED:
        DrawTexturedFaces(g_mesh);
        break;
    }

    // 显示当前模式信息
    glDisable(GL_DEPTH_TEST);
    glDisable(GL_LIGHTING);
    glDisable(GL_TEXTURE_2D);
    glMatrixMode(GL_PROJECTION);
    glPushMatrix();
    glLoadIdentity();
    gluOrtho2D(0, glutGet(GLUT_WINDOW_WIDTH), 0, glutGet(GLUT_WINDOW_HEIGHT));
    glMatrixMode(GL_MODELVIEW);
    glPushMatrix();
    glLoadIdentity();

    glColor3f(1.0f, 1.0f, 1.0f);
    glRasterPos2i(10, 20);

    const char *modeText = "";
    switch (g_renderMode)
    {
    case RENDER_VERTICES:
        modeText = "Rendering Mode: VERTICES (1/Mouse Middle)";
        break;
    case RENDER_EDGES:
        modeText = "Rendering Mode: EDGES (2/Mouse Middle)";
        break;
    case RENDER_FACES:
        modeText = "Rendering Mode: FACES (3/Mouse Middle)";
        break;
    case RENDER_LIT:
        modeText = "Rendering Mode: LIT (4/Mouse Middle)";
        break;
    case RENDER_TEXTURED:
        modeText = "Rendering Mode: TEXTURED PLANET (5/Mouse Middle)";
        break;
    }

    for (const char *c = modeText; *c != '\0'; c++)
    {
        glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
    }

    glRasterPos2i(10, 40);
    if (isTransforming)
    {
        char progressText[50];
        sprintf(progressText, "Transforming: %.0f%%", transformProgress * 100);
        for (const char *c = progressText; *c != '\0'; c++)
        {
            glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
        }
    }
    else if (transformProgress > 0.0f)
    {
        const char *transformedText = "Transformation Complete (r to reset)";
        for (const char *c = transformedText; *c != '\0'; c++)
        {
            glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
        }
    }

    glRasterPos2i(10, 60);
    char lightText[100];
    sprintf(lightText, "Light Position: (%.1f, %.1f, %.1f) (l to change)", lightPos[0], lightPos[1], lightPos[2]);
    for (const char *c = lightText; *c != '\0'; c++)
    {
        glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
    }

    glRasterPos2i(10, 80);
    const char *shadowText = enableShadows ? "Shadows: ON (s to toggle)" : "Shadows: OFF (s to toggle)";
    for (const char *c = shadowText; *c != '\0'; c++)
    {
        glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
    }

    glRasterPos2i(10, 100);
    const char *mouseText = "Mouse Controls: Left=Rotate, Middle=Mode, Right=Pick";
    for (const char *c = mouseText; *c != '\0'; c++)
    {
        glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
    }

    if (pickMode == 1)
    {
        glRasterPos2i(10, 120);
        const char *pickText = "Pick Mode: Select Q1 (Right Click)";
        for (const char *c = pickText; *c != '\0'; c++)
        {
            glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
        }
    }
    else if (pickMode == 2)
    {
        glRasterPos2i(10, 120);
        const char *pickText = "Pick Mode: Select Q2 (Right Click)";
        for (const char *c = pickText; *c != '\0'; c++)
        {
            glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
        }
    }

    if (vertexSelectionMode)
    {
        glRasterPos2i(10, 140);
        const char *selectText = "Vertex Selection Mode: Left Click to select vertex";
        for (const char *c = selectText; *c != '\0'; c++)
        {
            glutBitmapCharacter(GLUT_BITMAP_9_BY_15, *c);
        }
    }

    glPopMatrix();
    glMatrixMode(GL_PROJECTION);
    glPopMatrix();
    glMatrixMode(GL_MODELVIEW);
    glEnable(GL_DEPTH_TEST);
    glEnable(GL_LIGHTING);

    glutSwapBuffers();
}

// 鼠标点击回调函数
void mouse(int button, int state, int x, int y)
{
    mouseX = x;
    mouseY = y;
    lastMouseX = x;
    lastMouseY = y;

    if (button == GLUT_LEFT_BUTTON)
    {
        mouseLeftDown = (state == GLUT_DOWN);

        if (vertexSelectionMode && state == GLUT_DOWN)
        {
            GLint viewport[4];
            GLdouble modelview[16];
            GLdouble projection[16];
            GLfloat winX, winY, winZ;
            GLdouble posX, posY, posZ;

            glGetIntegerv(GL_VIEWPORT, viewport);
            glGetDoublev(GL_MODELVIEW_MATRIX, modelview);
            glGetDoublev(GL_PROJECTION_MATRIX, projection);

            winX = (float)x;
            winY = (float)viewport[3] - (float)y;
            glReadPixels(x, (int)winY, 1, 1, GL_DEPTH_COMPONENT, GL_FLOAT, &winZ);

            gluUnProject(winX, winY, winZ, modelview, projection, viewport, &posX, &posY, &posZ);

            float minDist = FLT_MAX;
            selectedVertex = -1;
            for (int i = 0; i < g_mesh->numVertices; i++)
            {
                float dx = g_mesh->vertices[3 * i] - (float)posX;
                float dy = g_mesh->vertices[3 * i + 1] - (float)posY;
                float dz = g_mesh->vertices[3 * i + 2] - (float)posZ;
                float dist = dx * dx + dy * dy + dz * dz;
                if (dist < minDist)
                {
                    minDist = dist;
                    selectedVertex = i;
                }
            }
            glutPostRedisplay();
        }
    }
    else if (button == GLUT_RIGHT_BUTTON)
    {
        mouseRightDown = (state == GLUT_DOWN);

        if (state == GLUT_DOWN)
        {
            if (pickMode == 1)
            {
                GLint viewport[4];
                GLdouble modelview[16];
                GLdouble projection[16];
                GLfloat winX, winY, winZ;
                GLdouble posX, posY, posZ;

                glGetIntegerv(GL_VIEWPORT, viewport);
                glGetDoublev(GL_MODELVIEW_MATRIX, modelview);
                glGetDoublev(GL_PROJECTION_MATRIX, projection);

                winX = (float)x;
                winY = (float)viewport[3] - (float)y;
                glReadPixels(x, (int)winY, 1, 1, GL_DEPTH_COMPONENT, GL_FLOAT, &winZ);

                gluUnProject(winX, winY, winZ, modelview, projection, viewport, &posX, &posY, &posZ);

                Q1[0] = (float)posX;
                Q1[1] = (float)posY;
                Q1[2] = (float)posZ;

                printf("Q1 selected at: (%.2f, %.2f, %.2f)\n", Q1[0], Q1[1], Q1[2]);
                pickMode = 2;
            }
            else if (pickMode == 2)
            {
                GLint viewport[4];
                GLdouble modelview[16];
                GLdouble projection[16];
                GLfloat winX, winY, winZ;
                GLdouble posX, posY, posZ;

                glGetIntegerv(GL_VIEWPORT, viewport);
                glGetDoublev(GL_MODELVIEW_MATRIX, modelview);
                glGetDoublev(GL_PROJECTION_MATRIX, projection);

                winX = (float)x;
                winY = (float)viewport[3] - (float)y;
                glReadPixels(x, (int)winY, 1, 1, GL_DEPTH_COMPONENT, GL_FLOAT, &winZ);

                gluUnProject(winX, winY, winZ, modelview, projection, viewport, &posX, &posY, &posZ);

                Q2[0] = (float)posX;
                Q2[1] = (float)posY;
                Q2[2] = (float)posZ;

                printf("Q2 selected at: (%.2f, %.2f, %.2f)\n", Q2[0], Q2[1], Q2[2]);
                pickMode = 0;

                centerTarget[0] = (Q1[0] + Q2[0]) / 2.0f;
                centerTarget[1] = (Q1[1] + Q2[1]) / 2.0f;
                centerTarget[2] = (Q1[2] + Q2[2]) / 2.0f;

                float dx = Q1[0] - Q2[0];
                float dy = Q1[1] - Q2[1];
                float dz = Q1[2] - Q2[2];
                scaleTarget = sqrt(dx * dx + dy * dy + dz * dz) / 2.0f;

                float *currentNorthPole = firstTransformation ? &g_mesh->originalVertices[0] : lastQ1;
                float *currentSouthPole = firstTransformation ? &g_mesh->originalVertices[3 * (g_mesh->numVertices - 1)] : lastQ2;

                float v1[3] = {
                    currentNorthPole[0] - centerTarget[0],
                    currentNorthPole[1] - centerTarget[1],
                    currentNorthPole[2] - centerTarget[2]};
                float v2[3] = {
                    Q1[0] - centerTarget[0],
                    Q1[1] - centerTarget[1],
                    Q1[2] - centerTarget[2]};
                normalize(v1);
                normalize(v2);

                float dot = v1[0] * v2[0] + v1[1] * v2[1] + v1[2] * v2[2];
                if (dot > 1.0f)
                    dot = 1.0f;
                if (dot < -1.0f)
                    dot = -1.0f;
                rotationAngle = acos(dot);

                crossProduct(v1, v2, rotationAxis);
                normalize(rotationAxis);

                if (isnan(rotationAxis[0]))
                {
                    rotationAxis[0] = 1.0f;
                    rotationAxis[1] = 0.0f;
                    rotationAxis[2] = 0.0f;
                }

                isTransforming = 1;
                transformProgress = 0.0f;
                glutTimerFunc(16, timer, 0);
            }
        }
    }
    else if (button == GLUT_MIDDLE_BUTTON)
    {
        mouseMiddleDown = (state == GLUT_DOWN);

        if (state == GLUT_DOWN)
        {
            g_renderMode = (enum RenderMode)((g_renderMode + 1) % 5);
            glutPostRedisplay();
        }
    }
    // FreeGLUT 鼠标滚轮支持
    else if (button == 3)
    { // 滚轮向上
        translateZ += 0.5f;
        glutPostRedisplay();
    }
    else if (button == 4)
    { // 滚轮向下
        translateZ -= 0.5f;
        glutPostRedisplay();
    }
}

// 鼠标移动回调函数
void motion(int x, int y)
{
    int dx = x - lastMouseX;
    int dy = y - lastMouseY;

    if (mouseLeftDown)
    {
        rotateY += dx * 0.5f;
        rotateX += dy * 0.5f;
    }
    else if (mouseRightDown)
    {
        translateX += dx * 0.01f;
        translateY -= dy * 0.01f;
    }
    else if (mouseMiddleDown)
    {
        scale += dy * 0.01f;
        if (scale < 0.1f)
            scale = 0.1f;
    }

    lastMouseX = x;
    lastMouseY = y;
    glutPostRedisplay();
}

// 加载BMP纹理
GLuint LoadBMPTexture(const char *filename)
{
    FILE *file = fopen(filename, "rb");
    if (!file)
    {
        fprintf(stderr, "Error: Could not open texture file %s\n", filename);
        return 0;
    }

    unsigned char header[54];
    if (fread(header, 1, 54, file) != 54)
    {
        fprintf(stderr, "Error: Invalid BMP file\n");
        fclose(file);
        return 0;
    }

    if (header[0] != 'B' || header[1] != 'M')
    {
        fprintf(stderr, "Error: Not a valid BMP file\n");
        fclose(file);
        return 0;
    }

    int width = *(int *)&header[18];
    int height = *(int *)&header[22];
    int dataPos = *(int *)&header[10];
    int imageSize = *(int *)&header[34];

    unsigned char *data = (unsigned char *)malloc(imageSize);
    if (!data)
    {
        fprintf(stderr, "Error: Memory allocation failed\n");
        fclose(file);
        return 0;
    }

    fseek(file, dataPos, SEEK_SET);
    fread(data, 1, imageSize, file);
    fclose(file);

    GLuint textureID;
    glGenTextures(1, &textureID);
    glBindTexture(GL_TEXTURE_2D, textureID);

    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_REPEAT);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_REPEAT);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_LINEAR);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_LINEAR);

    glTexImage2D(GL_TEXTURE_2D, 0, GL_RGB, width, height, 0, GL_BGR, GL_UNSIGNED_BYTE, data);

    free(data);
    return textureID;
}

// 键盘回调函数
void keyboard(unsigned char key, int x, int y)
{
    switch (key)
    {
    case '1':
        g_renderMode = RENDER_VERTICES;
        break;
    case '2':
        g_renderMode = RENDER_EDGES;
        break;
    case '3':
        g_renderMode = RENDER_FACES;
        break;
    case '4':
        g_renderMode = RENDER_LIT;
        break;
    case '5':
        g_renderMode = RENDER_TEXTURED;
        break;
    case 's':
    case 'S':
        enableShadows = !enableShadows;
        break;
    case 'l':
    case 'L':
    {
        printf("请输入光源位置(x y z): ");
        if (scanf("%f %f %f", &lightPos[0], &lightPos[1], &lightPos[2]) == 3)
        {
            lightPos[3] = 1.0f;
            printf("光源位置已更新为: (%.1f, %.1f, %.1f)\n",
                   lightPos[0], lightPos[1], lightPos[2]);
        }
        else
        {
            printf("输入格式错误，请重新输入。\n");
            while (getchar() != '\n')
                ;
        }
        break;
    }
    case 'c':
    case 'C':
        pickMode = 1;
        printf("请用鼠标右键选取Q1和Q2\n");
        break;
    case 'r':
    case 'R':
        isTransforming = 0;
        transformProgress = 0.0f;
        UpdateMeshVertices(0.0f);

        rotateX = rotateY = 0.0f;
        translateX = translateY = 0.0f;
        translateZ = -5.0f;
        scale = 1.0f;
        selectedVertex = -1;

        firstTransformation = 1;
        memcpy(lastQ1, Q1_initial, 3 * sizeof(float));
        memcpy(lastQ2, Q2_initial, 3 * sizeof(float));

        glutPostRedisplay();
        break;
    case 27:
        exit(0);
        break;
    }
    glutPostRedisplay();
}

// 特殊键回调函数 (FreeGLUT)
void specialKeys(int key, int x, int y)
{
    switch (key)
    {
    case GLUT_KEY_F1:
        pickMode = 1;
        printf("请用鼠标右键选取Q1和Q2\n");
        break;
    }
    glutPostRedisplay();
}

// 初始化OpenGL
void initGL()
{
    glClearColor(0.2f, 0.2f, 0.2f, 1.0f);
    glEnable(GL_DEPTH_TEST);
    glShadeModel(GL_SMOOTH);
    glEnable(GL_LIGHTING);
    glEnable(GL_LIGHT0);

    float lightAmbient[] = {0.2f, 0.2f, 0.2f, 1.0f};
    float lightDiffuse[] = {1.0f, 1.0f, 1.0f, 1.0f};
    float lightSpecular[] = {1.0f, 1.0f, 1.0f, 1.0f};

    glLightfv(GL_LIGHT0, GL_AMBIENT, lightAmbient);
    glLightfv(GL_LIGHT0, GL_DIFFUSE, lightDiffuse);
    glLightfv(GL_LIGHT0, GL_SPECULAR, lightSpecular);

    planetTextureID = LoadBMPTexture("earth.bmp");
    if (!planetTextureID)
    {
        fprintf(stderr, "Warning: Failed to load earth texture\n");
        g_renderMode = RENDER_LIT;
    }
    else
    {
        printf("Earth texture loaded successfully\n");
    }

    // 加载背景纹理
    backgroundTextureID = LoadBMPTexture("background.bmp");
    if (!backgroundTextureID)
    {
        fprintf(stderr, "Warning: Failed to load background texture\n");
    }
    else
    {
        printf("Background texture loaded successfully\n");
    }

    reshape(800, 600);
}

// 主函数
int main(int argc, char **argv)
{
    const char *filename = "sphere30x20.msh";

    if (argc >= 2)
    {
        filename = argv[1];
    }
    else
    {
        printf("No filename provided. Using default: %s\n", filename);
    }

    FILE *test = fopen(filename, "r");
    if (!test)
    {
        printf("Generating sphere mesh file: %s\n", filename);
        SphereMesh(50, 30, filename);
    }
    else
    {
        fclose(test);
    }

    g_mesh = ReadMesh(filename);
    if (!g_mesh)
    {
        fprintf(stderr, "Failed to load mesh\n");
        return 1;
    }

    printf("网格加载成功：\n");
    printf("  顶点数: %d\n", g_mesh->numVertices); // "顶点" 也可简写为 "点"
    printf("  边数: %d\n", g_mesh->numEdges);      // "边" 也可简写为 "棱"
    printf("  面数: %d\n", g_mesh->numFaces);      // "面" 也可指 "三角面"
    printf("\n控制键：\n");
    printf("  1 - 仅显示顶点\n");
    printf("  2 - 仅显示边\n");
    printf("  3 - 仅显示面\n");
    printf("  4 - 显示光照球体\n");
    printf("  5 - 显示带纹理的星球\n");
    printf("  s - 切换阴影显示\n");
    printf("  l - 设置光源位置\n");
    printf("  F1/c - 输入用于变换的 Q1 和 Q2 坐标\n"); // F1 是功能键，c 是字母键
    printf("  r - 将球体重置为初始状态\n");
    printf("  ESC - 退出程序\n");
    printf("\n鼠标控制：\n");
    printf("  左键 + 拖动 -> 旋转球体\n");
    printf("  中键单击 -> 切换渲染模式\n"); // 根据上下文，点击中键通常切换模式
    printf("  右键 + 拖动 -> 平移球体\n");  // 或 "移动视口"
    printf("  中键 + 拖动 -> 缩放视图\n");  // 或 "缩放球体"
    printf("  右键单击 -> 选择变换点\n");   // 根据上下文，右键单击用于选点
    printf("  鼠标滚轮 -> 缩放视图\n");     // 或 "放大/缩小"
    // 初始化FreeGLUT
    glutInit(&argc, argv);
    glutInitDisplayMode(GLUT_DOUBLE | GLUT_RGB | GLUT_DEPTH);
    glutInitWindowSize(800, 600);
    glutCreateWindow("Planet Rendering with Mouse Control");

    // 设置回调函数
    glutDisplayFunc(display);
    glutReshapeFunc(reshape);
    glutKeyboardFunc(keyboard);
    glutSpecialFunc(specialKeys); // 特殊键回调
    glutMouseFunc(mouse);
    glutMotionFunc(motion);

    // 初始化OpenGL
    initGL();

    // 进入主循环
    glutMainLoop();

    // 清理资源
    FreeMesh(g_mesh);
    return 0;
}