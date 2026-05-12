#include <iostream>
#include <cuda.h>

using namespace std;

__global__ void vectorAddition(int *A, int *B, int *C, int n) {

    int id = blockIdx.x * blockDim.x + threadIdx.x;

    if (id < n) {
        C[id] = A[id] + B[id];
    }
}

int main() {

    int n = 10;
    int size = n * sizeof(int);

    int A[n], B[n], C[n];

    int *d_A, *d_B, *d_C;

    // Initialize vectors
    for (int i = 0; i < n; i++) {
        A[i] = i + 1;
        B[i] = (i + 1) * 10;
    }

    // Allocate memory on GPU
    cudaMalloc((void**)&d_A, size);
    cudaMalloc((void**)&d_B, size);
    cudaMalloc((void**)&d_C, size);

    // Copy data from CPU to GPU
    cudaMemcpy(d_A, A, size, cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, size, cudaMemcpyHostToDevice);

    // Launch kernel
    vectorAddition<<<1, n>>>(d_A, d_B, d_C, n);

    // Copy result back to CPU
    cudaMemcpy(C, d_C, size, cudaMemcpyDeviceToHost);

    cout << "Vector A:\n";
    for (int i = 0; i < n; i++)
        cout << A[i] << " ";

    cout << "\n\nVector B:\n";
    for (int i = 0; i < n; i++)
        cout << B[i] << " ";

    cout << "\n\nVector Addition Result:\n";
    for (int i = 0; i < n; i++)
        cout << C[i] << " ";

    // Free GPU memory
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    return 0;
}
