#include <iostream>
#include <omp.h>

using namespace std;

void bubbleSort(int arr[], int n) {

    for (int i = 0; i < n; i++) {

        #pragma omp parallel for
        for (int j = 0; j < n - i - 1; j++) {

            if (arr[j] > arr[j + 1]) {
                swap(arr[j], arr[j + 1]);
            }
        }
    }
}

int main() {
    int arr[] = {5, 2, 9, 1, 6};
    int n = sizeof(arr) / sizeof(arr[0]);

    double start = omp_get_wtime();

    bubbleSort(arr, n);

    double end = omp_get_wtime();

    cout << "Sorted Array: ";
    for (int i = 0; i < n; i++)
        cout << arr[i] << " ";

    cout << "\nExecution Time: " << end - start << " seconds";

    return 0;
}
