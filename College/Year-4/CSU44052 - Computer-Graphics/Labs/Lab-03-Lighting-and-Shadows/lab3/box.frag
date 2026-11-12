#version 330 core

in vec3 color;
in vec3 worldPosition;
in vec3 worldNormal;

out vec3 finalColor;

uniform vec3 lightPosition;
uniform vec3 lightIntensity;

const float gamma = 2.2;
const float ambientIntensity = 0.1;  // Increased ambient value for more balanced brightness
const float exposure = 0.7;          // Adjusted exposure value for better tone
const float constantAttenuation = 1.0;
const float linearAttenuation = 0.09;
const float quadraticAttenuation = 0.032;

void main()
{
    // Ambient term
    vec3 ambient = ambientIntensity * color;

    // Calculate direction of light and normalize
    vec3 lightDir = normalize(lightPosition - worldPosition);
    
    // Normalize the fragment's normal vector
    vec3 normal = normalize(worldNormal);

    // Calculate the distance between light and fragment position
    float distance = length(lightPosition - worldPosition);

    // Attenuation factor with constant, linear, and quadratic terms
    float attenuation = 1.0 / (constantAttenuation + linearAttenuation * distance + quadraticAttenuation * (distance * distance));

    // Calculate the diffuse term using Lambert's Cosine Law
    float diff = max(dot(normal, lightDir), 0.0);
    vec3 diffuse = lightIntensity * color * diff * attenuation * 0.7;  // Scaled light intensity to reduce brightness

    // Combine ambient and diffuse components
    vec3 lighting = ambient + diffuse;

    // Apply exposure to adjust brightness
    lighting = lighting * exposure;

    // Tone mapping using the Reinhard operator
    vec3 toneMappedColor = lighting / (vec3(1.0) + lighting);

    // Apply gamma correction for the final color
    vec3 gammaCorrectedColor = pow(toneMappedColor, vec3(1.0 / gamma));

    // Output final color
    finalColor = gammaCorrectedColor;
}
