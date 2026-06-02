using UnityEngine;

public class PlanetOrbit : MonoBehaviour
{
    public Transform targetSun; // Drag your 'Soleil' object here in the inspector
    public float rotationSpeed = 35f; // Speed it spins on its own axis
    public float orbitSpeed = 70f;    // Speed it revolves around the sun

    void Update()
    {
        // 1. Rotate the planet on its own Y axis
        transform.Rotate(0, rotationSpeed * Time.deltaTime, 0);

        // 2. Orbit around the Sun
        if (targetSun != null)
        {
            transform.RotateAround(targetSun.position, Vector3.up, orbitSpeed * Time.deltaTime);
        }
    }
}