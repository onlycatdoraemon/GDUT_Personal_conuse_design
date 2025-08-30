#include <GL/freeglut.h>
#include <math.h>

#ifndef M_PI
#define M_PI 3.14159265358979323846
#endif

int m = 30;  // 经线数
int n = 20;  // 纬线数
float radius = 1.0f;

// 摄像机旋转角
float angleX = 20.0f;
float angleY = -30.0f;
int lastX, lastY;
int mouseDown = 0;

// 绘制经纬网格球体
void drawSphereGrid(int m, int n) {
    // 画纬线（水平圈）
    for (int j = 1; j < n; j++) {
        float phi = M_PI * j / n;
        glBegin(GL_LINE_LOOP);
        for (int i = 0; i < m; i++) {
            float theta = 2 * M_PI * i / m;
            float x = radius * sin(phi) * cos(theta);
            float y = radius * sin(phi) * sin(theta);
            float z = radius * cos(phi);
            glVertex3f(x, y, z);
        }
        glEnd();
    }

    // 画经线（竖直圈）
    for (int i = 0; i < m; i++) {
        float theta = 2 * M_PI * i / m;
        glBegin(GL_LINE_STRIP);
        glVertex3f(0.0f, 0.0f, radius); // 北极
        for (int j = 1; j < n; j++) {
            float phi = M_PI * j / n;
            float x = radius * sin(phi) * cos(theta);
            float y = radius * sin(phi) * sin(theta);
            float z = radius * cos(phi);
            glVertex3f(x, y, z);
        }
        glVertex3f(0.0f, 0.0f, -radius); // 南极
        glEnd();
    }
}

void display() {
    glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

    glPushMatrix();

    // 相机旋转
    glRotatef(angleX, 1, 0, 0);
    glRotatef(angleY, 0, 1, 0);

    glColor3f(0.8f, 0.9f, 1.0f);
    drawSphereGrid(m, n);

    glPopMatrix();
    glutSwapBuffers();
}

void reshape(int w, int h) {
    glViewport(0, 0, w, h);
    float aspect = (float)w / h;
    glMatrixMode(GL_PROJECTION);
    glLoadIdentity();
    gluPerspective(45.0, aspect, 1.0, 10.0);
    glMatrixMode(GL_MODELVIEW);
    glLoadIdentity();
    gluLookAt(0, 0, 3.0, 0, 0, 0, 0, 1, 0);
}

void mouse(int button, int state, int x, int y) {
    if (button == GLUT_LEFT_BUTTON) {
        if (state == GLUT_DOWN) {
            mouseDown = 1;
            lastX = x;
            lastY = y;
        } else {
            mouseDown = 0;
        }
    }
}

void motion(int x, int y) {
    if (mouseDown) {
        angleX += (y - lastY) * 0.5f;
        angleY += (x - lastX) * 0.5f;
        lastX = x;
        lastY = y;
        glutPostRedisplay();
    }
}

int main(int argc, char** argv) {
    glutInit(&argc, argv);
    glutInitDisplayMode(GLUT_RGB | GLUT_DOUBLE | GLUT_DEPTH);
    glutInitWindowSize(800, 600);
    glutCreateWindow("单位球面网格 - FreeGLUT");

    glEnable(GL_DEPTH_TEST);
    glClearColor(0.1f, 0.1f, 0.1f, 1.0f);

    glutDisplayFunc(display);
    glutReshapeFunc(reshape);
    glutMouseFunc(mouse);
    glutMotionFunc(motion);

    glutMainLoop();
    return 0;
}
