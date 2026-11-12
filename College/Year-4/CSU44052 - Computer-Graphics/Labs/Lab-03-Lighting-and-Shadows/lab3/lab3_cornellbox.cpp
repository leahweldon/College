#include <glad/gl.h>
#include <GLFW/glfw3.h>
#include <glm/glm.hpp>
#include <glm/gtc/matrix_transform.hpp>

#define STB_IMAGE_WRITE_IMPLEMENTATION
#include <stb/stb_image_write.h>

#include <render/shader.h>

#include <vector>
#include <iostream>
#define _USE_MATH_DEFINES
#include <math.h>

static GLFWwindow *window;
static int windowWidth = 1024;
static int windowHeight = 768;

static void key_callback(GLFWwindow *window, int key, int scancode, int action, int mode);
static void cursor_callback(GLFWwindow *window, double xpos, double ypos);

// OpenGL camera view parameters
static glm::vec3 eye_center(-278.0f, 273.0f, 800.0f);
static glm::vec3 lookat(-278.0f, 273.0f, 0.0f);
static glm::vec3 up(0.0f, 1.0f, 0.0f);
static float FoV = 45.0f;
static float zNear = 600.0f;
static float zFar = 1500.0f;

// Lighting control
const glm::vec3 wave500(0.0f, 255.0f, 146.0f);
const glm::vec3 wave600(255.0f, 190.0f, 0.0f);
const glm::vec3 wave700(205.0f, 0.0f, 0.0f);
static glm::vec3 lightIntensity = (8.0f * wave500 + 15.6f * wave600 + 18.4f * wave700);
static glm::vec3 lightPosition(-275.0f, 500.0f, -275.0f);

// Exposure control
static float exposure = 1.0f;

// Shadow mapping
static glm::vec3 lightUp(0, 0, 1);
static int shadowMapWidth = 0;
static int shadowMapHeight = 0;
static GLuint depthMapFBO;
static GLuint depthMap;
static float depthNear = 1.0f;
static float depthFar = 2000.0f;
static float depthOrthoSize = 600.0f;
const unsigned int SHADOW_WIDTH = 1024, SHADOW_HEIGHT = 1024;

// Helper flag and function to save depth maps for debugging
static bool saveDepth = false;

// This function retrieves and stores the depth map of the default frame buffer
// or a particular frame buffer (indicated by texture ID) to a PNG image.
static void saveDepthTexture(GLuint texture, std::string filename) {
    int width = SHADOW_WIDTH;
    int height = SHADOW_HEIGHT;
    int channels = 1; // Depth texture is single channel

    std::vector<float> depthData(width * height);
    glBindTexture(GL_TEXTURE_2D, texture);
    glGetTexImage(GL_TEXTURE_2D, 0, GL_DEPTH_COMPONENT, GL_FLOAT, depthData.data());
    glBindTexture(GL_TEXTURE_2D, 0);

    // Convert to 8-bit grayscale image
    std::vector<unsigned char> img(width * height);
    for (int i = 0; i < width * height; ++i)
    {
        float depthValue = depthData[i];
        img[i] = static_cast<unsigned char>(depthValue * 255.0f);
    }

    stbi_write_png(filename.c_str(), width, height, 1, img.data(), width);
}

struct CornellBox {

    // Refer to original Cornell Box data
    // from https://www.graphics.cornell.edu/online/box/data.html

    GLfloat vertex_buffer_data[180] = {
        // Floor
        -552.8, 0.0,   0.0,
        -0.0, 0.0,   0.0,
        -0.0, 0.0, -559.2,
        -549.6, 0.0, -559.2,

        // Ceiling
        -556.0, 548.8, 0.0,
        -556.0, 548.8, -559.2,
        -0.0, 548.8, -559.2,
        -0.0, 548.8,   0.0,

        // Left wall
        -552.8,   0.0,   0.0,
        -549.6,   0.0, -559.2,
        -556.0, 548.8, -559.2,
        -556.0, 548.8,   0.0,

        // Right wall
        -0.0,   0.0, -559.2,
        -0.0,   0.0,   0.0,
        -0.0, 548.8,   0.0,
        -0.0, 548.8, -559.2,

        // Back wall
        -552.8,   0.0, -559.2,
        -0.0,   0.0, -559.2,
        -0.0, 548.8, -559.2,
        -552.8, 548.8, -559.2,

        // Short block
        // Top face
        -130.0, 165.0, -65.0,
        -82.0, 165.0, -225.0,
        -240.0, 165.0, -272.0,
        -290.0, 165.0, -114.0,

        // Side face 1
        -290.0, 0.0, -114.0,
        -290.0, 165.0, -114.0,
        -240.0, 165.0, -272.0,
        -240.0, 0.0, -272.0,

        // Side face 2
        -130.0, 0.0, -65.0,
        -130.0, 165.0, -65.0,
        -290.0, 165.0, -114.0,
        -290.0, 0.0, -114.0,

        // Side face 3
        -82.0, 0.0, -225.0,
        -82.0, 165.0, -225.0,
        -130.0, 165.0, -65.0,
        -130.0, 0.0, -65.0,

        // Side face 4
        -240.0, 0.0, -272.0,
        -240.0, 165.0, -272.0,
        -82.0, 165.0, -225.0,
        -82.0, 0.0, -225.0,

        // Tall block
        // Top face
        -423.0, 330.0, -247.0,
        -265.0, 330.0, -296.0,
        -314.0, 330.0, -456.0,
        -472.0, 330.0, -406.0,

        // Side face 1
        -423.0, 0.0, -247.0,
        -423.0, 330.0, -247.0,
        -472.0, 330.0, -406.0,
        -472.0, 0.0, -406.0,

        // Side face 2
        -472.0, 0.0, -406.0,
        -472.0, 330.0, -406.0,
        -314.0, 330.0, -456.0,
        -314.0, 0.0, -456.0,

        // Side face 3
        -314.0, 0.0, -456.0,
        -314.0, 330.0, -456.0,
        -265.0, 330.0, -296.0,
        -265.0, 0.0, -296.0,

        // Side face 4
        -265.0, 0.0, -296.0,
        -265.0, 330.0, -296.0,
        -423.0, 330.0, -247.0,
        -423.0, 0.0, -247.0
    };

    // Normal vectors for each vertex
    GLfloat normal_buffer_data[180] = {
        // Floor
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,

        // Ceiling
        0.0, -1.0, 0.0,
        0.0, -1.0, 0.0,
        0.0, -1.0, 0.0,
        0.0, -1.0, 0.0,

        // Left wall
        1.0, 0.0, 0.0,
        1.0, 0.0, 0.0,
        1.0, 0.0, 0.0,
        1.0, 0.0, 0.0,

        // Right wall
        -1.0, 0.0, 0.0,
        -1.0, 0.0, 0.0,
        -1.0, 0.0, 0.0,
        -1.0, 0.0, 0.0,

        // Back wall
        0.0, 0.0, 1.0,
        0.0, 0.0, 1.0,
        0.0, 0.0, 1.0,
        0.0, 0.0, 1.0,

        // Short block
        // Top face
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,

        // Side face 1
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,

        // Side face 2
        0.4472, 0.0, -0.8944,
        0.4472, 0.0, -0.8944,
        0.4472, 0.0, -0.8944,
        0.4472, 0.0, -0.8944,

        // Side face 3
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,

        // Side face 4
        -0.4472, 0.0, 0.8944,
        -0.4472, 0.0, 0.8944,
        -0.4472, 0.0, 0.8944,
        -0.4472, 0.0, 0.8944,

        // Tall block
        // Top face
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,
        0.0, 1.0, 0.0,

        // Side face 1
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,
        -0.8944, 0.0, -0.4472,

        // Side face 2
        -0.4472, 0.0, -0.8944,
        -0.4472, 0.0, -0.8944,
        -0.4472, 0.0, -0.8944,
        -0.4472, 0.0, -0.8944,

        // Side face 3
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,
        0.8944, 0.0, 0.4472,

        // Side face 4
        0.4472, 0.0, 0.8944,
        0.4472, 0.0, 0.8944,
        0.4472, 0.0, 0.8944,
        0.4472, 0.0, 0.8944
    };

    GLfloat color_buffer_data[180] = {
        // Floor
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,

        // Ceiling
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,

        // Left wall (Red)
        0.63f, 0.065f, 0.05f,
        0.63f, 0.065f, 0.05f,
        0.63f, 0.065f, 0.05f,
        0.63f, 0.065f, 0.05f,

        // Right wall (Green)
        0.14f, 0.45f, 0.091f,
        0.14f, 0.45f, 0.091f,
        0.14f, 0.45f, 0.091f,
        0.14f, 0.45f, 0.091f,

        // Back wall
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,
        0.725f, 0.71f, 0.68f,

        // Short block
        // Top face
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        // Side faces
        0.9f, 0.9f, 0.9f, // Side face 1
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 2
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 3
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 4
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        // Tall block
        // Top face
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        // Side faces
        0.9f, 0.9f, 0.9f, // Side face 1
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 2
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 3
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,

        0.9f, 0.9f, 0.9f, // Side face 4
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f,
        0.9f, 0.9f, 0.9f
    };

    GLuint index_buffer_data[90] = {
        // Floor
        0, 1, 2,
        0, 2, 3,

        // Ceiling
        4, 5, 6,
        4, 6, 7,

        // Left wall
        8, 9, 10,
        8, 10, 11,

        // Right wall
        12, 13, 14,
        12, 14, 15,

        // Back wall
        16, 17, 18,
        16, 18, 19,

        // Short block
        // Top face
        20, 21, 22,
        20, 22, 23,

        // Side face 1
        24, 25, 26,
        24, 26, 27,

        // Side face 2
        28, 29, 30,
        28, 30, 31,

        // Side face 3
        32, 33, 34,
        32, 34, 35,

        // Side face 4
        36, 37, 38,
        36, 38, 39,

        // Tall block
        // Top face
        40, 41, 42,
        40, 42, 43,

        // Side face 1
        44, 45, 46,
        44, 46, 47,

        // Side face 2
        48, 49, 50,
        48, 50, 51,

        // Side face 3
        52, 53, 54,
        52, 54, 55,

        // Side face 4
        56, 57, 58,
        56, 58, 59
    };

    // OpenGL buffers
    GLuint vertexArrayID;
    GLuint vertexBufferID;
    GLuint indexBufferID;
    GLuint colorBufferID;
    GLuint normalBufferID;

    // Shader variable IDs
    GLuint mvpMatrixID;
    GLuint lightPositionID;
    GLuint lightIntensityID;
    GLuint exposureID;
    GLuint lightSpaceMatrixID;
    GLuint shadowMapID;
    GLuint programID;

    // Depth shader IDs
    GLuint depthProgramID;
    GLuint depthMVPMatrixID;

    void initialize() {


        // Create a vertex array object
        glGenVertexArrays(1, &vertexArrayID);
        glBindVertexArray(vertexArrayID);

        // Create a vertex buffer object to store the vertex data
        glGenBuffers(1, &vertexBufferID);
        glBindBuffer(GL_ARRAY_BUFFER, vertexBufferID);
        glBufferData(GL_ARRAY_BUFFER, sizeof(vertex_buffer_data), vertex_buffer_data, GL_STATIC_DRAW);

        // Create a vertex buffer object to store the color data
        glGenBuffers(1, &colorBufferID);
        glBindBuffer(GL_ARRAY_BUFFER, colorBufferID);
        glBufferData(GL_ARRAY_BUFFER, sizeof(color_buffer_data), color_buffer_data, GL_STATIC_DRAW);

        // Create a vertex buffer object to store the vertex normals
        glGenBuffers(1, &normalBufferID);
        glBindBuffer(GL_ARRAY_BUFFER, normalBufferID);
        glBufferData(GL_ARRAY_BUFFER, sizeof(normal_buffer_data), normal_buffer_data, GL_STATIC_DRAW);

        // Create an index buffer object to store the index data that defines triangle faces
        glGenBuffers(1, &indexBufferID);
        glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, indexBufferID);
        glBufferData(GL_ELEMENT_ARRAY_BUFFER, sizeof(index_buffer_data), index_buffer_data, GL_STATIC_DRAW);

        // Create and compile our GLSL program from the shaders
        programID = LoadShadersFromFile("../lab3/box.vert", "../lab3/box.frag");
        if (programID == 0)
        {
            std::cerr << "Failed to load shaders." << std::endl;
        }

        // Get a handle for our uniforms
        mvpMatrixID = glGetUniformLocation(programID, "MVP");
        lightPositionID = glGetUniformLocation(programID, "lightPosition");
        lightIntensityID = glGetUniformLocation(programID, "lightIntensity");
        exposureID = glGetUniformLocation(programID, "exposure");
        lightSpaceMatrixID = glGetUniformLocation(programID, "lightSpaceMatrix");
        shadowMapID = glGetUniformLocation(programID, "shadowMap");

        // Depth shader
        depthProgramID = LoadShadersFromFile("../lab3/depth_shader.vert", "../lab3/depth_shader.frag");
        if (depthProgramID == 0)
        {
            std::cerr << "Failed to load depth shaders." << std::endl;
        }
        depthMVPMatrixID = glGetUniformLocation(depthProgramID, "lightSpaceMatrix");
    }


    void renderDepth(glm::mat4 lightSpaceMatrix) {
        glUseProgram(depthProgramID);

        glEnableVertexAttribArray(0);
        glBindBuffer(GL_ARRAY_BUFFER, vertexBufferID);
        glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, 0);

        glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, indexBufferID);

        // Set light-space matrix
        glUniformMatrix4fv(depthMVPMatrixID, 1, GL_FALSE, &lightSpaceMatrix[0][0]);

        // Draw the box
        glDrawElements(
            GL_TRIANGLES,      // mode
            90,                // number of indices
            GL_UNSIGNED_INT,   // type
            (void*)0           // element array buffer offset
        );

        glDisableVertexAttribArray(0);
    }

    void render(glm::mat4 cameraMatrix, glm::mat4 lightSpaceMatrix) {
        glUseProgram(programID);

        glEnableVertexAttribArray(0);
        glBindBuffer(GL_ARRAY_BUFFER, vertexBufferID);
        glVertexAttribPointer(0, 3, GL_FLOAT, GL_FALSE, 0, 0);

        glEnableVertexAttribArray(1);
        glBindBuffer(GL_ARRAY_BUFFER, colorBufferID);
        glVertexAttribPointer(1, 3, GL_FLOAT, GL_FALSE, 0, 0);

        glEnableVertexAttribArray(2);
        glBindBuffer(GL_ARRAY_BUFFER, normalBufferID);
        glVertexAttribPointer(2, 3, GL_FLOAT, GL_FALSE, 0, 0);

        glBindBuffer(GL_ELEMENT_ARRAY_BUFFER, indexBufferID);

        // Set uniforms
        glUniformMatrix4fv(mvpMatrixID, 1, GL_FALSE, &cameraMatrix[0][0]);
        glUniform3fv(lightPositionID, 1, &lightPosition[0]);
        glUniform3fv(lightIntensityID, 1, &lightIntensity[0]);
        glUniform1f(exposureID, exposure);
        glUniformMatrix4fv(lightSpaceMatrixID, 1, GL_FALSE, &lightSpaceMatrix[0][0]);

        // Bind depth map
        glActiveTexture(GL_TEXTURE0);
        glBindTexture(GL_TEXTURE_2D, depthMap);
        glUniform1i(shadowMapID, 0);

        // Draw the box
        glDrawElements(
            GL_TRIANGLES,      // mode
            90,                // number of indices
            GL_UNSIGNED_INT,   // type
            (void*)0           // element array buffer offset
        );

        glDisableVertexAttribArray(0);
        glDisableVertexAttribArray(1);
        glDisableVertexAttribArray(2);
    }

    void cleanup() {
        glDeleteBuffers(1, &vertexBufferID);
        glDeleteBuffers(1, &colorBufferID);
        glDeleteBuffers(1, &indexBufferID);
        glDeleteBuffers(1, &normalBufferID);
        glDeleteVertexArrays(1, &vertexArrayID);
        glDeleteProgram(programID);
        glDeleteProgram(depthProgramID);
    }
};

int main(void)
{
    // Initialise GLFW
    if (!glfwInit())
    {
        std::cerr << "Failed to initialize GLFW." << std::endl;
        return -1;
    }

    glfwWindowHint(GLFW_CONTEXT_VERSION_MAJOR, 3);
    glfwWindowHint(GLFW_CONTEXT_VERSION_MINOR, 3);
    glfwWindowHint(GLFW_OPENGL_FORWARD_COMPAT, GL_TRUE); // For MacOS
    glfwWindowHint(GLFW_OPENGL_PROFILE, GLFW_OPENGL_CORE_PROFILE);

    // Open a window and create its OpenGL context
    window = glfwCreateWindow(windowWidth, windowHeight, "Lab 3", NULL, NULL);
    if (window == NULL)
    {
        std::cerr << "Failed to open a GLFW window." << std::endl;
        glfwTerminate();
        return -1;
    }
    glfwMakeContextCurrent(window);

    // Ensure we can capture the escape key being pressed below
    glfwSetInputMode(window, GLFW_STICKY_KEYS, GL_TRUE);
    glfwSetKeyCallback(window, key_callback);

    glfwSetCursorPosCallback(window, cursor_callback);

    // Load OpenGL functions, gladLoadGL returns the loaded version, 0 on error.
    int version = gladLoadGL(glfwGetProcAddress);
    if (version == 0)
    {
        std::cerr << "Failed to initialize OpenGL context." << std::endl;
        return -1;
    }

    // Prepare shadow map size for shadow mapping.
    glfwGetFramebufferSize(window, &shadowMapWidth, &shadowMapHeight);

    // Background
    glClearColor(0.2f, 0.2f, 0.25f, 0.0f);

    glEnable(GL_DEPTH_TEST);
    glEnable(GL_CULL_FACE);

    // Create the classical Cornell Box
    CornellBox b;
    b.initialize();

    // Create framebuffer object for shadow mapping
    glGenFramebuffers(1, &depthMapFBO);

    // Create depth texture
    glGenTextures(1, &depthMap);
    glBindTexture(GL_TEXTURE_2D, depthMap);
    glTexImage2D(GL_TEXTURE_2D, 0, GL_DEPTH_COMPONENT,
                 SHADOW_WIDTH, SHADOW_HEIGHT, 0, GL_DEPTH_COMPONENT, GL_FLOAT, NULL);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MIN_FILTER, GL_NEAREST);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_MAG_FILTER, GL_NEAREST);
    // Prevents outside shadow edges
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_S, GL_CLAMP_TO_BORDER);
    glTexParameteri(GL_TEXTURE_2D, GL_TEXTURE_WRAP_T, GL_CLAMP_TO_BORDER);
    float borderColor[] = {1.0, 1.0, 1.0, 1.0};
    glTexParameterfv(GL_TEXTURE_2D, GL_TEXTURE_BORDER_COLOR, borderColor);

    // Attach depth texture as FBO's depth buffer
    glBindFramebuffer(GL_FRAMEBUFFER, depthMapFBO);
    glFramebufferTexture2D(GL_FRAMEBUFFER, GL_DEPTH_ATTACHMENT, GL_TEXTURE_2D, depthMap, 0);
    glDrawBuffer(GL_NONE);
    glReadBuffer(GL_NONE);
    if (glCheckFramebufferStatus(GL_FRAMEBUFFER) != GL_FRAMEBUFFER_COMPLETE)
        std::cerr << "Framebuffer not complete!" << std::endl;
    glBindFramebuffer(GL_FRAMEBUFFER, 0);

    // Camera setup
    glm::mat4 viewMatrix, projectionMatrix;
    projectionMatrix = glm::perspective(glm::radians(FoV), (float)windowWidth / windowHeight, zNear, zFar);

    // Light's view and projection matrices
    glm::mat4 lightProjection, lightView;
    glm::mat4 lightSpaceMatrix;

    do
    {
        // Update light's view and projection matrices
        lightProjection = glm::ortho(-depthOrthoSize, depthOrthoSize, -depthOrthoSize, depthOrthoSize, depthNear, depthFar);
        lightView = glm::lookAt(lightPosition, lightPosition + glm::vec3(0.0f, -1.0f, 0.0f), glm::vec3(0.0f, 0.0f, -1.0f));
        lightSpaceMatrix = lightProjection * lightView;

        // First pass: render scene from light's point of view
        glViewport(0, 0, SHADOW_WIDTH, SHADOW_HEIGHT);
        glBindFramebuffer(GL_FRAMEBUFFER, depthMapFBO);
        glClear(GL_DEPTH_BUFFER_BIT);

        // Render scene to depth map
        b.renderDepth(lightSpaceMatrix);

        glBindFramebuffer(GL_FRAMEBUFFER, 0);

        // Second pass: render scene from camera's point of view
        glViewport(0, 0, windowWidth, windowHeight);
        glClear(GL_COLOR_BUFFER_BIT | GL_DEPTH_BUFFER_BIT);

        viewMatrix = glm::lookAt(eye_center, lookat, up);
        // Centering the view in the middle of the screen
        glViewport(0, 0, windowWidth, windowHeight);
        glm::mat4 vp = projectionMatrix * viewMatrix;

        // Render scene with shadows
        b.render(vp, lightSpaceMatrix);

        if (saveDepth) {
            // Save depth texture
            std::string filename = "depth_texture.png";
            saveDepthTexture(depthMap, filename);
            std::cout << "Depth texture saved to " << filename << std::endl;
            saveDepth = false;
        }

        // Swap buffers
        glfwSwapBuffers(window);
        glfwPollEvents();

    } while (!glfwWindowShouldClose(window));

    // Clean up
    b.cleanup();
    glDeleteFramebuffers(1, &depthMapFBO);
    glDeleteTextures(1, &depthMap);

    // Close OpenGL window and terminate GLFW
    glfwTerminate();

    return 0;
}

static void key_callback(GLFWwindow *window, int key, int scancode, int action, int mode)
{
    if (key == GLFW_KEY_R && action == GLFW_PRESS)
    {
        eye_center = glm::vec3(-278.0f, 273.0f, 800.0f);
        lightPosition = glm::vec3(-275.0f, 500.0f, -275.0f);
    }

    if (key == GLFW_KEY_UP && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        eye_center.y += 20.0f;
    }

    if (key == GLFW_KEY_DOWN && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        eye_center.y -= 20.0f;
    }

    if (key == GLFW_KEY_LEFT && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        eye_center.x -= 20.0f;
    }

    if (key == GLFW_KEY_RIGHT && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        eye_center.x += 20.0f;
    }

    if (key == GLFW_KEY_W && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        lightPosition.z -= 20.0f;
    }

    if (key == GLFW_KEY_S && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        lightPosition.z += 20.0f;
    }

    if (key == GLFW_KEY_E && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        exposure += 0.1f;
    }

    if (key == GLFW_KEY_Q && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        exposure -= 0.1f;
        if (exposure < 0.1f) exposure = 0.1f;
    }

    if (key == GLFW_KEY_SPACE && (action == GLFW_REPEAT || action == GLFW_PRESS))
    {
        saveDepth = true;
    }

    if (key == GLFW_KEY_ESCAPE && action == GLFW_PRESS)
        glfwSetWindowShouldClose(window, GL_TRUE);
}

static void cursor_callback(GLFWwindow *window, double xpos, double ypos) {
    if (xpos < 0 || xpos >= windowWidth || ypos < 0 || ypos > windowHeight)
        return;

    // Normalize to [0, 1]
    float x = xpos / windowWidth;
    float y = ypos / windowHeight;

    // To [-1, 1] and flip y up
    x = x * 2.0f - 1.0f;
    y = 1.0f - y * 2.0f;

    const float scale = 250.0f;
    lightPosition.x = x * scale - 278;
    lightPosition.y = y * scale + 278;
}
