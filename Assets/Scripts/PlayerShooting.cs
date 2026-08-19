using UnityEngine;

public class PlayerShooting : MonoBehaviour {
    private void OnDrawGizmos() {
        Gizmos.color = Color.magenta;
        Gizmos.DrawRay(transform.position, transform.forward * 3f);
    }

    void Update() {
        if (Input.GetButtonDown("Fire1")) { // Left Click or Ctrl
            Shoot();
        }
    }

    void Shoot() {
        // 1. Ask the Manager for a bullet
        GameObject bullet = ObjectPool.Instance.GetPooledObject();

        if (bullet != null) {
            // 2. Move it to the Gun's position
            bullet.transform.position = transform.position;
            bullet.transform.rotation = transform.rotation;

            // 3. Wake it up!
            bullet.SetActive(true);
        }
    }
}