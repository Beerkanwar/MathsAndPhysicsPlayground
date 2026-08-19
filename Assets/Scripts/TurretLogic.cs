using UnityEngine;

public class TurretLogic : MonoBehaviour {
    [SerializeField] private Transform target;
    [SerializeField] private float rotationSpeed = 90f;

    private void OnDrawGizmos() {
        if (target == null) return;

        // 1. Get Directions (Flattened for a Tank/Turret!)
        Vector3 myForward = new Vector3(transform.forward.x, 0, transform.forward.z).normalized;
        Vector3 dirToTarget = (target.position - transform.position);
        Vector3 dirToTargetFlat = new Vector3(dirToTarget.x, 0, dirToTarget.z).normalized;

        // 2. THE CROSS PRODUCT
        // "Math, give me the vector perpendicular to both of these."
        Vector3 crossResult = Vector3.Cross(myForward, dirToTargetFlat);

        // 3. Visualize the "Axle"
        // If target is to the RIGHT, this vector points UP (Positive Y)
        // If target is to the LEFT, this vector points DOWN (Negative Y)
        Gizmos.color = Color.magenta;
        Gizmos.DrawRay(transform.position, crossResult * 5); // Draw a long axle

        // Draw the forward and target lines for context
        Gizmos.color = Color.blue;
        Gizmos.DrawRay(transform.position, myForward * 3);
        Gizmos.color = Color.green;
        Gizmos.DrawRay(transform.position, dirToTargetFlat * 3);
    }

    private void Update() {
        if (target == null) return;

        // 1. Recalculate the math (We need this every frame)
        Vector3 myForward = new Vector3(transform.forward.x, 0, transform.forward.z).normalized;
        Vector3 dirToTarget = (target.position - transform.position);
        Vector3 dirToTargetFlat = new Vector3(dirToTarget.x, 0, dirToTarget.z).normalized;

        // 2. The Cross Product
        //Vector3 crossResult = Vector3.Cross(myForward, dirToTargetFlat).normalized; // Not to be normalized
        /*
        Is Normalizing "Correct"?
        Mathematically: Yes, normalizing forces the length to 1, giving you constant rotation speed. 
        Practically (in Games): It is usually worse because it causes Jitter.
        The "Bang-Bang" Problem: If you normalize, your turret spins at full speed (e.g., 90 degrees/sec) 
        even when it is only 0.1 degrees away from the target.
        It overshoots the target slightly to the left.
        In the next frame, it detects it is on the left, so it spins full speed to the right.
        It overshoots to the right.
        Result: The turret vibrates/jitters rapidly when aiming at the player.
        The "Proportional" Advantage (Why the original way is often better): The original behavior (slowing down as you align)
        acts like a Soft Landing. It naturally reduces speed as crossResult.y approaches 0,
        allowing the turret to stop smoothly without jitter. This is a basic form of a P-Controller (Proportional Controller).
         */
        Vector3 crossResult = Vector3.Cross(myForward, dirToTargetFlat);

        // 3. APPLY ROTATION
        // crossResult.y will be roughly +1 (Right) or -1 (Left) or 0 (Center)
        // We use that number to drive the rotation direction.
        float turnAmount = crossResult.y;

        transform.Rotate(0, turnAmount * rotationSpeed * Time.deltaTime, 0);
    }
}