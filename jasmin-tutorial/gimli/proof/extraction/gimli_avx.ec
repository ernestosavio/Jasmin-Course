require import AllCore IntDiv CoreMap List Distr.
from Jasmin require import JModel_x86.
import SLH64.


require import Array12.
require import WArray48.

abbrev rotate24pattern = W128.of_int 16028905388486802350658220295983399425.


module M = {
  proc shift (x:W128.t, count:int) : W128.t = {
    
    var r:W128.t;
    
    r <- VPSLL_4u32 x (W128.of_int count);
    return (r);
  }
  
  proc rotate (r:W128.t, count:int) : W128.t = {
    
    var a:W128.t;
    var b:W128.t;
    
    if ((count = 24)) {
      r <- VPSHUFB_128 r rotate24pattern;
    } else {
      a <@ shift (r, count);
      count <- (32 - count);
      b <- VPSRL_4u32 r (W128.of_int count);
      r <- (a `^` b);
    }
    return (r);
  }
  
  proc sboxv (x:W128.t, y:W128.t, z:W128.t) : W128.t * W128.t * W128.t = {
    
    var a:W128.t;
    var b:W128.t;
    var c:W128.t;
    var d:W128.t;
    var e:W128.t;
    
    x <@ rotate (x, 24);
    y <@ rotate (y, 9);
    a <@ shift (z, 1);
    b <- (y `&` z);
    c <@ shift (b, 2);
    d <- (x `^` a);
    e <- (d `^` c);
    a <- (x `|` z);
    b <@ shift (a, 1);
    c <- (y `^` x);
    d <- (c `^` b);
    a <- (x `&` y);
    b <@ shift (a, 3);
    c <- (z `^` y);
    x <- (c `^` b);
    y <- d;
    z <- e;
    return (x, y, z);
  }
  
  proc small_swapv (x:W128.t) : W128.t = {
    
    
    
    x <- VPSHUFD_128 x
    (W8.of_int (1 %% 2^2 + 2^2 * (0 %% 2^2 + 2^2 * (3 %% 2^2 + 2^2 * 2))));
    return (x);
  }
  
  proc big_swapv (x:W128.t) : W128.t = {
    
    
    
    x <- VPSHUFD_128 x
    (W8.of_int (2 %% 2^2 + 2^2 * (3 %% 2^2 + 2^2 * (0 %% 2^2 + 2^2 * 1))));
    return (x);
  }
  
  proc gimli_body (x:W128.t, y:W128.t, z:W128.t) : W128.t * W128.t * W128.t = {
    var aux: int;
    
    var round:int;
    var m:W32.t;
    var a:W128.t;
    
    round <- 24;
    while (0 < round) {
      (x, y, z) <@ sboxv (x, y, z);
      if (((round %% 4) = 0)) {
        x <@ small_swapv (x);
      } else {
        
      }
      if (((round %% 4) = 2)) {
        x <@ big_swapv (x);
      } else {
        
      }
      if (((round %% 4) = 0)) {
        m <- ((W32.of_int 2654435584) + (W32.of_int round));
        a <- (zeroextu128 m);
        x <- (x `^` a);
      } else {
        
      }
      round <- round - 1;
    }
    return (x, y, z);
  }
  
  proc gimliv (state:W32.t Array12.t) : W32.t Array12.t = {
    
    var x:W128.t;
    var y:W128.t;
    var z:W128.t;
    
    x <- (get128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 0));
    y <- (get128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 1));
    z <- (get128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 2));
    (x, y, z) <@ gimli_body (x, y, z);
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 0) (x)));
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 1) (y)));
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 2) (z)));
    return (state);
  }
  
  proc jazz_gimliv (state:W32.t Array12.t) : W32.t Array12.t = {
    
    
    
    state <- state;
    state <@ gimliv (state);
    return (state);
  }
}.

