using UnityEngine;

public class MoverScript_8a3f1b4e2d5c : MonoBehaviour
{
    public float speed = 5.0f;

    void Update()
    {
        transform.Translate(Vector3.forward * speed * Time.deltaTime);
    }
}