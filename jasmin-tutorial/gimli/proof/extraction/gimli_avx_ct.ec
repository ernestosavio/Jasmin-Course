require import AllCore IntDiv CoreMap List Distr.
from Jasmin require import JModel_x86.
import SLH64.

from Jasmin require import JLeakage.
require import Array12.
require import WArray48.

abbrev rotate24pattern = W128.of_int 16028905388486802350658220295983399425.


module M = {
  var leakages : leakages_t
  
  proc shift (x:W128.t, count:int) : W128.t = {
    var aux: W128.t;
    
    var r:W128.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- VPSLL_4u32 x (W128.of_int count);
    r <- aux;
    return (r);
  }
  
  proc rotate (r:W128.t, count:int) : W128.t = {
    var aux_0: int;
    var aux: W128.t;
    
    var a:W128.t;
    var b:W128.t;
    
    leakages <- LeakCond((count = 24)) :: LeakAddr([]) :: leakages;
    if ((count = 24)) {
      leakages <- LeakAddr([]) :: leakages;
      aux <- VPSHUFB_128 r rotate24pattern;
      r <- aux;
    } else {
      leakages <- LeakAddr([]) :: leakages;
      aux <@ shift (r, count);
      a <- aux;
      leakages <- LeakAddr([]) :: leakages;
      aux_0 <- (32 - count);
      count <- aux_0;
      leakages <- LeakAddr([]) :: leakages;
      aux <- VPSRL_4u32 r (W128.of_int count);
      b <- aux;
      leakages <- LeakAddr([]) :: leakages;
      aux <- (a `^` b);
      r <- aux;
    }
    return (r);
  }
  
  proc sboxv (x:W128.t, y:W128.t, z:W128.t) : W128.t * W128.t * W128.t = {
    var aux: W128.t;
    
    var a:W128.t;
    var b:W128.t;
    var c:W128.t;
    var d:W128.t;
    var e:W128.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <@ rotate (x, 24);
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ rotate (y, 9);
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ shift (z, 1);
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (y `&` z);
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ shift (b, 2);
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (x `^` a);
    d <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (d `^` c);
    e <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (x `|` z);
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ shift (a, 1);
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (y `^` x);
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (c `^` b);
    d <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (x `&` y);
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ shift (a, 3);
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (z `^` y);
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (c `^` b);
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- d;
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- e;
    z <- aux;
    return (x, y, z);
  }
  
  proc small_swapv (x:W128.t) : W128.t = {
    var aux: W128.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- VPSHUFD_128 x
    (W8.of_int (1 %% 2^2 + 2^2 * (0 %% 2^2 + 2^2 * (3 %% 2^2 + 2^2 * 2))));
    x <- aux;
    return (x);
  }
  
  proc big_swapv (x:W128.t) : W128.t = {
    var aux: W128.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- VPSHUFD_128 x
    (W8.of_int (2 %% 2^2 + 2^2 * (3 %% 2^2 + 2^2 * (0 %% 2^2 + 2^2 * 1))));
    x <- aux;
    return (x);
  }
  
  proc gimli_body (x:W128.t, y:W128.t, z:W128.t) : W128.t * W128.t * W128.t = {
    var aux: int;
    var aux_3: W32.t;
    var aux_2: W128.t;
    var aux_1: W128.t;
    var aux_0: W128.t;
    
    var round:int;
    var m:W32.t;
    var a:W128.t;
    
    leakages <- LeakFor(24,0) :: LeakAddr([]) :: leakages;
    round <- 24;
    while (0 < round) {
      leakages <- LeakAddr([]) :: leakages;
      (aux_2, aux_1, aux_0) <@ sboxv (x, y, z);
      x <- aux_2;
      y <- aux_1;
      z <- aux_0;
      leakages <- LeakCond(((round %% 4) = 0)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 0)) {
        leakages <- LeakAddr([]) :: leakages;
        aux_2 <@ small_swapv (x);
        x <- aux_2;
      } else {
        
      }
      leakages <- LeakCond(((round %% 4) = 2)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 2)) {
        leakages <- LeakAddr([]) :: leakages;
        aux_2 <@ big_swapv (x);
        x <- aux_2;
      } else {
        
      }
      leakages <- LeakCond(((round %% 4) = 0)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 0)) {
        leakages <- LeakAddr([]) :: leakages;
        aux_3 <- ((W32.of_int 2654435584) + (W32.of_int round));
        m <- aux_3;
        leakages <- LeakAddr([]) :: leakages;
        aux_2 <- (zeroextu128 m);
        a <- aux_2;
        leakages <- LeakAddr([]) :: leakages;
        aux_2 <- (x `^` a);
        x <- aux_2;
      } else {
        
      }
      round <- round - 1;
    }
    return (x, y, z);
  }
  
  proc gimliv (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux_1: W128.t;
    var aux_0: W128.t;
    var aux: W128.t;
    
    var x:W128.t;
    var y:W128.t;
    var z:W128.t;
    
    leakages <- LeakAddr([(16 * 0)]) :: leakages;
    aux_1 <- (get128_direct (WArray48.init32 (fun i => (state).[i]))
             (16 * 0));
    x <- aux_1;
    leakages <- LeakAddr([(16 * 1)]) :: leakages;
    aux_1 <- (get128_direct (WArray48.init32 (fun i => (state).[i]))
             (16 * 1));
    y <- aux_1;
    leakages <- LeakAddr([(16 * 2)]) :: leakages;
    aux_1 <- (get128_direct (WArray48.init32 (fun i => (state).[i]))
             (16 * 2));
    z <- aux_1;
    leakages <- LeakAddr([]) :: leakages;
    (aux_1, aux_0, aux) <@ gimli_body (x, y, z);
    x <- aux_1;
    y <- aux_0;
    z <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux_1 <- x;
    leakages <- LeakAddr([(16 * 0)]) :: leakages;
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 0) (aux_1)));
    leakages <- LeakAddr([]) :: leakages;
    aux_1 <- y;
    leakages <- LeakAddr([(16 * 1)]) :: leakages;
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 1) (aux_1)));
    leakages <- LeakAddr([]) :: leakages;
    aux_1 <- z;
    leakages <- LeakAddr([(16 * 2)]) :: leakages;
    state <-
    Array12.init
    (WArray48.get32 (WArray48.set128_direct (WArray48.init32 (fun i => (state).[i])) (16 * 2) (aux_1)));
    return (state);
  }
  
  proc jazz_gimliv (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t Array12.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- state;
    state <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ gimliv (state);
    state <- aux;
    return (state);
  }
}.

