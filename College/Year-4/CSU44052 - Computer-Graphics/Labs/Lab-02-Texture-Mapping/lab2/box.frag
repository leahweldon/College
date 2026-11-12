#version 330 core

in vec3 color; // Color from vertex shader
in vec2 UV;    // UV coordinates from vertex shader

// Texture sampler
uniform sampler2D myTextureSampler;

out vec3 finalColor;

void main()
{
    // Sample the texture using UV coordinates
    vec4 textureColor = texture(myTextureSampler, UV);
    
    // Combine color with the texture color
    finalColor = textureColor.rgb * color; // Modulate color by texture color
}
