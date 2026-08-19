using UnityEngine;
using System.Collections;

public class PooledObject : MonoBehaviour {
    [SerializeField] private float lifeTime = 2f;
    private float timer;

    private void OnDrawGizmos() {
        Gizmos.color = Color.magenta;
        Gizmos.DrawRay(transform.position, transform.forward * 3f);
    }

    // This replaces "Start()" because pooled objects are not re-Instantiated
    private void OnEnable() {
        timer = 0;
    }

    private void Update() {
        // 1. Move the bullet (Simulating your previous physics work)
        transform.Translate(Vector3.forward * 10 * Time.deltaTime);

        // 2. Handle the "Death" Logic manually
        timer += Time.deltaTime;
        if (timer >= lifeTime) {
            ReturnToPool();
        }
    }

    private void ReturnToPool() {
        // Instead of Destroy(gameObject), we just hide it.
        // later, the Pool Manager will "find" this hidden object and reuse it.
        gameObject.SetActive(false);
    }
}