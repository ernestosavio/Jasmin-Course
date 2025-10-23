#### Binary search en Jasmin:
```
fn j_bsearch(reg ptr u64[10] p, reg u64 x) -> reg u64 {
  reg u64 low;
  reg u64 high;
  reg u64 mid;
  reg u64 v;
  reg u64 res;

  low = 0;
  high = 9;
  res = -1;

  while (low <= high) {
      // Calculamos mid = low + (high - low)/2
      mid = high;
      mid -= low;
      mid >>= 1;
      mid += low;

      v = p[mid];

      if (v == x) {
          res = mid;
          high = 0;  // Forzamos salida del bucle
          low = 1;   // Rompemos la condicion low <= high
      } else {
          if (v < x) {
              low = mid;
              low += 1;
          } else {
              high = mid;
              high -= 1;
          }
      }
  }

  return res;
}
```

#### Binary search en C:
```c
uint64_t c_bsearch(const uint64_t p[10], uint64_t x) {
    uint64_t low = 0, high = 9;

    while (low <= high) {
        uint64_t mid = low + (high - low) / 2;
        uint64_t v = p[mid];

        if (v < x) {
            low = mid + 1;
        } else if (v > x) {
            high = mid - 1;
        } else {
            return mid;
        }
    }

    // Bajo la precondición no debe de llegar nunca hasta aca
    return 0;
}
```

#### Test:
```c
// Comparador para qsort sobre uint64_t
static int cmp_u64(const void *p, const void *q) {
  uint64_t a = *(const uint64_t*)p;
  uint64_t b = *(const uint64_t*)q;
  return (a < b) ? -1 : (a > b) ? 1 : 0;
}

// Test de binary search
int test_bsearch(void) {
  uint64_t a[10], a_jazz[10];
  // Rellenamos aleatoriamente ambos arrays
  for (int i = 0; i < 10; i++) {
    a[i] = rand_uint64_between(0, UINT64_MAX);
    a_jazz[i] = a[i];
  }
  // Ordenamos los arrays
  qsort(a, 10, sizeof(uint64_t), cmp_u64);
  memcpy(a_jazz, a, 10 * sizeof(uint64_t));

  // Elegimos un valor existente
  uint64_t v = a[rand() % 10];

  // Llamamos a ambas implementaciones
  uint64_t idx_c    = c_bsearch(a, v);
  uint64_t idx_jazz = jazz_bsearch(a_jazz, v);

  // Verificamos sus resultados
  if (idx_c != idx_jazz || a[idx_c] != v || a_jazz[idx_jazz] != v) {
    printf("ERROR en bsearch(%" PRIu64 "): C idx=%" PRIu64 "  JAZZ idx=%" PRIu64 "\n",
           v, idx_c, idx_jazz);
    return 1;
  }
  return 0;
}
```
