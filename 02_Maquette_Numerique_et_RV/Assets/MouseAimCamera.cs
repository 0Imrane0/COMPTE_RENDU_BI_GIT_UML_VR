using UnityEngine;

public class MouseAimCamera : MonoBehaviour 
{
    public GameObject target; // Remember to set this to Main Camera as warned! 
    public float rotateSpeed = 5;
    
    // Variables for X and Y rotation
    private float yaw = 0.0f;
    private float pitch = 0.0f;

    void Start() 
    {
        // Initialize the angles based on current rotation
        Vector3 angles = transform.eulerAngles;
        yaw = angles.y;
        pitch = angles.x;
    }

    void LateUpdate() 
    {
        if (target == null) return;

        [cite_start]// Get both Mouse X and Mouse Y inputs (Challenge solved! )
        yaw += Input.GetAxis("Mouse X") * rotateSpeed;
        pitch -= Input.GetAxis("Mouse Y") * rotateSpeed;

        // Clamp the pitch so we don't do awkward backflips
        pitch = Mathf.Clamp(pitch, -80f, 80f);

        // Apply the new rotation
        target.transform.eulerAngles = new Vector3(pitch, yaw, 0.0f);
    }
}