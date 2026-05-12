#include <iostream>
#include <omp.h>

using namespace std;

int main() {

    int arr[10] = {1,2,3,4,5,6,7,8,9,10};

    int sum = 0;
    int min = arr[0];
    int max = arr[0];

    #pragma omp parallel for reduction(+:sum) reduction(min:min) reduction(max:max)
    for (int i = 0; i < 10; i++) {

        sum += arr[i];

        if (arr[i] < min)
            min = arr[i];

        if (arr[i] > max)
            max = arr[i];
    }

    double avg = (double)sum / 10;

    cout << "Sum = " << sum << endl;
    cout << "Minimum = " << min << endl;
    cout << "Maximum = " << max << endl;
    cout << "Average = " << avg << endl;

    return 0;
}
