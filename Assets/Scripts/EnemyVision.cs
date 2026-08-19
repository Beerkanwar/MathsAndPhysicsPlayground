using System.Collections;
using System.Collections.Generic;
using UnityEngine;

public class EnemyVision : MonoBehaviour {
    [SerializeField] private Transform player; // Drag the player here
    [SerializeField, Range(0, 180)] private float viewAngle = 45f;

    // Cheks for the player in a 2D sector of infinite height
    private void OnDrawGizmos() {
        if (player == null) return;

        // --- STEP 1: Get the Vector ---
        Vector3 dirToPlayer3D = player.position - transform.position;

        // --- STEP 2: FLATTEN IT (The Magic Trick) ---
        // We create a new vector where Y is always 0. 
        // This turns the "3D sphere" logic into "2D circle" logic.
        Vector3 dirToPlayerFlat = new Vector3(dirToPlayer3D.x, 0, dirToPlayer3D.z).normalized;

        // We also must flatten the Enemy's forward direction, 
        // in case the enemy is looking slightly up or down.
        Vector3 enemyForwardFlat = new Vector3(transform.forward.x, 0, transform.forward.z).normalized;

        // --- STEP 3: Calculate Dot on the Flat Vectors ---
        float dotResult = Vector3.Dot(enemyForwardFlat, dirToPlayerFlat);
        float threshold = Mathf.Cos(viewAngle / 2 * Mathf.Deg2Rad);

        if (dotResult > threshold) {
            Gizmos.color = Color.green;
        } else {
            Gizmos.color = Color.red;
        }

        // Draw the line to the ACTUAL 3D position to see the difference
        Gizmos.DrawLine(transform.position, player.position);

        // Visual Aid: The Boundaries (These are naturally flat, so they now match perfectly)
        Gizmos.color = Color.black;
        Vector3 leftBoundary = Quaternion.Euler(0, -viewAngle / 2, 0) * enemyForwardFlat;
        Vector3 rightBoundary = Quaternion.Euler(0, viewAngle / 2, 0) * enemyForwardFlat;
        Gizmos.DrawRay(transform.position, leftBoundary * 5);
        Gizmos.DrawRay(transform.position, rightBoundary * 5);
    }

    /*
     * Checks for player inside a 3D cone
    private void OnDrawGizmos() {
        if (player == null) return;

        // 1. Get the direction TO the player (Normalized!)
        Vector3 playerDirection = (player.position - transform.position).normalized;

        // 2. Calculate Dot Product
        // Compare "My Forward" vs "Direction to Player"
        float dotProdVal = Vector3.Dot(transform.forward, playerDirection);

        // 1. Convert our Angle to a "Threshold"
        // We divide by 2 because the cone goes both left and right from the center.
        // Example: For a 90 degree cone, we check 45 degrees left and 45 degrees right.
        float dotProdThreshold = Mathf.Cos((viewAngle / 2) * Mathf.Deg2Rad);

        // 2. The Check: "Is our similarity HIGH enough?"
        // Remember: Higher Dot Product = Closer to center.
        if (dotProdVal > dotProdThreshold) {
            Gizmos.color = Color.green;
        } else {
            Gizmos.color = Color.red;
        }

        Gizmos.DrawLine(transform.position, player.position);

        // Debug Tip: Draw the Enemy's forward so you know which way it's looking
        Gizmos.color = Color.blue;
        Gizmos.DrawRay(transform.position, transform.forward * 2);

        // Visual Aid: Draw the cone limits (Optional but helpful)
        Gizmos.color = Color.black;
        Vector3 leftBoundary = Quaternion.Euler(0, -viewAngle / 2, 0) * transform.forward;
        Vector3 rightBoundary = Quaternion.Euler(0, viewAngle / 2, 0) * transform.forward;
        Gizmos.DrawRay(transform.position, leftBoundary * 5);
        Gizmos.DrawRay(transform.position, rightBoundary * 5);
    }
    */
}
