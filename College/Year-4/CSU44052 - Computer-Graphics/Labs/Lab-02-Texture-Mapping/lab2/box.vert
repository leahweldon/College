#version 330 core

// Input
layout(location = 0) in vec3 vertexPosition; // Vertex position
layout(location = 1) in vec3 vertexColor;    // Vertex color
layout(location = 2) in vec2 vertexUV;       // Vertex UV coordinates

// Output data, to be interpolated for each fragment
out vec3 color; // Color output
out vec2 UV;   // UV coordinates output

// Matrix for vertex transformation
uniform mat4 MVP;

void main() {
    // Transform vertex
    gl_Position = MVP * vec4(vertexPosition, 1);

    // Pass vertex color and UV to the fragment shader
    color = vertexColor;
    UV = vertexUV; // Pass UV coordinates
}
