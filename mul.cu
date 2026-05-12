#include <iostream>
#include <cuda.h>

using namespace std;

#define N 2

__global__ void matrixMultiplication(int A[N][N], int B[N][N], int C[N][N]) {

    int row = threadIdx.y;
    int col = threadIdx.x;

    int sum = 0;

    for (int k = 0; k < N; k++) {
        sum += A[row][k] * B[k][col];
    }

    C[row][col] = sum;
}

int main() {

    int A[N][N] = {
        {1, 2},
        {3, 4}
    };

    int B[N][N] = {
        {5, 6},
        {7, 8}
    };

    int C[N][N];

    int (*d_A)[N], (*d_B)[N], (*d_C)[N];

    // Allocate GPU memory
    cudaMalloc((void**)&d_A, sizeof(A));
    cudaMalloc((void**)&d_B, sizeof(B));
    cudaMalloc((void**)&d_C, sizeof(C));

    // Copy matrices to GPU
    cudaMemcpy(d_A, A, sizeof(A), cudaMemcpyHostToDevice);
    cudaMemcpy(d_B, B, sizeof(B), cudaMemcpyHostToDevice);

    // Launch kernel
    dim3 threadsPerBlock(N, N);

    matrixMultiplication<<<1, threadsPerBlock>>>(d_A, d_B, d_C);

    // Copy result back
    cudaMemcpy(C, d_C, sizeof(C), cudaMemcpyDeviceToHost);

    cout << "Matrix A:\n";
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            cout << A[i][j] << " ";
        }
        cout << endl;
    }

    cout << "\nMatrix B:\n";
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            cout << B[i][j] << " ";
        }
        cout << endl;
    }

    cout << "\nMatrix Multiplication Result:\n";
    for (int i = 0; i < N; i++) {
        for (int j = 0; j < N; j++) {
            cout << C[i][j] << " ";
        }
        cout << endl;
    }

    // Free GPU memory
    cudaFree(d_A);
    cudaFree(d_B);
    cudaFree(d_C);

    return 0;
}
