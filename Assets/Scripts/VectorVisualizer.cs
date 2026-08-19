using System;
using UnityEngine;
using UnityEngine.UIElements.Experimental;

public class VectorVisualizer : MonoBehaviour {

    /*
     * AI: Player Targets Enemy (stored in 'target' variable)
    [SerializeField] private Transform target; // Drag the Enemy here
    //[SerializeField] private float speed = 5f;

    private void OnDrawGizmos() {
        if (target == null) return;

        // 1. Get the positions
        //Vector3 myPos = transform.position;
        //Vector3 targetPos = target.position;

        //// 2. Calculate the Vector to the target (Head minus Tail)
        //Vector3 directionToTarget = targetPos - myPos;

        //// 3. DRAW the vector
        //Gizmos.color = Color.magenta;
        //Gizmos.DrawLine(myPos, targetPos);
        ////Gizmos.color = Color.cyan;
        ////Gizmos.DrawRay(myPos, directionToTarget);

        //// Draw the "Arrowhead" (Visual flair)
        //Gizmos.DrawSphere(targetPos, 0.2f);

        // 4. Print the Math to the Console (The "Text" part)
        // This is better than reading a book. You move the object, the numbers change.
        // Try moving the objects in the Scene View and watch these numbers update in real-time.
        //float x1 = myPos.x, y1 = myPos.y, z1 = myPos.z;
        //float x2 = targetPos.x, y2 = targetPos.y, z2 = targetPos.z;

        //float distance = Mathf.Sqrt(Mathf.Pow(x1 - x2, 2) + Mathf.Pow(y1 - y2, 2) + Mathf.Pow(z1 - z2, 2));
        //Debug.Log($"My calculated: {distance}\nAuto calculated: {Vector3.Distance(myPos, targetPos)}");


        //// 1. Your existing math
        //Vector3 heading = target.position - transform.position;
        //float distance = heading.magnitude; // or your Math.Sqrt formula

        //// 2. The New Math: Normalization
        //// We divide the vector by its length to get a "Unit Vector" (Length of 1)
        //Vector3 direction = heading / distance;

        //// 3. Visualize the difference
        //// Yellow Line = The full distance
        //Gizmos.color = Color.yellow;
        //Gizmos.DrawLine(transform.position, target.position);

        //// Green Ray = Just the direction (Always 1 unit long)
        //Gizmos.color = Color.green;
        //Gizmos.DrawRay(transform.position, direction);
    }

    public void Update() {
        //// --- MANUALLY CALCULATING MOVEMENT ---

        //// 1. Get the vector
        //Vector3 heading = target.position - transform.position;

        //// 2. Get the distance
        //float distance = heading.magnitude;

        //// 3. Stop jittering when we arrive
        //if (distance > 0.1f) {
        //    // 4. Normalize manually
        //    Vector3 direction = heading / distance;

        //    // 5. Apply Movement: Position += Direction * Speed * Time
        //    transform.position += direction * speed * Time.deltaTime;
        //}
    }
    */
}