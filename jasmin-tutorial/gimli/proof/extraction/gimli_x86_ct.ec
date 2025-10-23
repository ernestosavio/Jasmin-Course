require import AllCore IntDiv CoreMap List Distr.
from Jasmin require import JModel_x86.
import SLH64.

from Jasmin require import JLeakage.
require import Array12.
require import WArray48.



module M = {
  var leakages : leakages_t
  
  proc sbox1 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux: W32.t;
    
    var a:W32.t;
    var b:W32.t;
    var c:W32.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- z;
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (b `<<` (W8.of_int 1));
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (c `&` z);
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (c `<<` (W8.of_int 2));
    c <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (a `^` b);
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (a `^` c);
    a <- aux;
    return (a);
  }
  
  proc sbox2 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux_4: bool;
    var aux_3: bool;
    var aux_2: bool;
    var aux_1: bool;
    var aux_0: bool;
    var aux: W32.t;
    
    var a:W32.t;
    var b:W32.t;
    var _of_:bool;
    var _cf_:bool;
    var _sf_:bool;
    var _zf_:bool;
    var  _0:bool;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (b `|` z);
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (b `<<` (W8.of_int 1));
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    (aux_4, aux_3, aux_2, aux_1, aux_0, aux) <- XOR_32 a x;
    _of_ <- aux_4;
    _cf_ <- aux_3;
    _sf_ <- aux_2;
     _0 <- aux_1;
    _zf_ <- aux_0;
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (a `^` b);
    a <- aux;
    return (a);
  }
  
  proc sbox3 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux: W32.t;
    
    var a:W32.t;
    var b:W32.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- z;
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (b `&` y);
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (b `<<` (W8.of_int 3));
    b <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (a `^` y);
    a <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- (a `^` b);
    a <- aux;
    return (a);
  }
  
  proc rol (x:W32.t, bits:int) : W32.t = {
    var aux: W32.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- (x `|<<|` (W8.of_int bits));
    x <- aux;
    return (x);
  }
  
  proc sbox (state:W32.t Array12.t, column:W64.t) : W32.t Array12.t = {
    var aux: W32.t;
    
    var x:W32.t;
    var y:W32.t;
    var z:W32.t;
    var s1:W32.t;
    var s2:W32.t;
    var s3:W32.t;
    
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 0) + column))]) :: leakages;
    aux <- state.[(W64.to_uint ((W64.of_int 0) + column))];
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ rol (x, 24);
    x <- aux;
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 4) + column))]) :: leakages;
    aux <- state.[(W64.to_uint ((W64.of_int 4) + column))];
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ rol (y, 9);
    y <- aux;
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 8) + column))]) :: leakages;
    aux <- state.[(W64.to_uint ((W64.of_int 8) + column))];
    z <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox1 (x, y, z);
    s1 <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- s1;
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 8) + column))]) :: leakages;
    state.[(W64.to_uint ((W64.of_int 8) + column))] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox2 (x, y, z);
    s2 <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- s2;
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 4) + column))]) :: leakages;
    state.[(W64.to_uint ((W64.of_int 4) + column))] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox3 (x, y, z);
    s3 <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- s3;
    leakages <- LeakAddr([(W64.to_uint ((W64.of_int 0) + column))]) :: leakages;
    state.[(W64.to_uint ((W64.of_int 0) + column))] <- aux;
    return (state);
  }
  
  proc small_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t;
    
    var x:W32.t;
    var y:W32.t;
    
    leakages <- LeakAddr([0]) :: leakages;
    aux <- state.[0];
    x <- aux;
    leakages <- LeakAddr([1]) :: leakages;
    aux <- state.[1];
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    leakages <- LeakAddr([0]) :: leakages;
    state.[0] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    leakages <- LeakAddr([1]) :: leakages;
    state.[1] <- aux;
    leakages <- LeakAddr([2]) :: leakages;
    aux <- state.[2];
    x <- aux;
    leakages <- LeakAddr([3]) :: leakages;
    aux <- state.[3];
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    leakages <- LeakAddr([2]) :: leakages;
    state.[2] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    leakages <- LeakAddr([3]) :: leakages;
    state.[3] <- aux;
    return (state);
  }
  
  proc big_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t;
    
    var x:W32.t;
    var y:W32.t;
    
    leakages <- LeakAddr([0]) :: leakages;
    aux <- state.[0];
    x <- aux;
    leakages <- LeakAddr([2]) :: leakages;
    aux <- state.[2];
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    leakages <- LeakAddr([0]) :: leakages;
    state.[0] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    leakages <- LeakAddr([2]) :: leakages;
    state.[2] <- aux;
    leakages <- LeakAddr([1]) :: leakages;
    aux <- state.[1];
    x <- aux;
    leakages <- LeakAddr([3]) :: leakages;
    aux <- state.[3];
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    leakages <- LeakAddr([1]) :: leakages;
    state.[1] <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    leakages <- LeakAddr([3]) :: leakages;
    state.[3] <- aux;
    return (state);
  }
  
  proc gimli (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: int;
    var aux_2: W32.t;
    var aux_0: W64.t;
    var aux_1: W32.t Array12.t;
    
    var column:int;
    var tmp:W64.t;
    var round:int;
    
    leakages <- LeakFor(24,0) :: LeakAddr([]) :: leakages;
    round <- 24;
    while (0 < round) {
      leakages <- LeakFor(0,4) :: LeakAddr([]) :: leakages;
      column <- 0;
      while (column < 4) {
        leakages <- LeakAddr([]) :: leakages;
        aux_0 <- (W64.of_int column);
        tmp <- aux_0;
        leakages <- LeakAddr([]) :: leakages;
        aux_1 <@ sbox (state, tmp);
        state <- aux_1;
        column <- column + 1;
      }
      leakages <- LeakCond(((round %% 4) = 0)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 0)) {
        leakages <- LeakAddr([]) :: leakages;
        aux_1 <@ small_swap (state);
        state <- aux_1;
      } else {
        
      }
      leakages <- LeakCond(((round %% 4) = 2)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 2)) {
        leakages <- LeakAddr([]) :: leakages;
        aux_1 <@ big_swap (state);
        state <- aux_1;
      } else {
        
      }
      leakages <- LeakCond(((round %% 4) = 0)) :: LeakAddr([]) :: leakages;
      if (((round %% 4) = 0)) {
        leakages <- LeakAddr([0]) :: leakages;
        aux_2 <- (state.[0] `^` (W32.of_int (round + 2654435584)));
        leakages <- LeakAddr([0]) :: leakages;
        state.[0] <- aux_2;
      } else {
        
      }
      round <- round - 1;
    }
    return (state);
  }
  
  proc jazz_sbox1 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux: W32.t;
    
    var r:W32.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- z;
    z <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox1 (x, y, z);
    r <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- r;
    r <- aux;
    return (r);
  }
  
  proc jazz_sbox2 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux: W32.t;
    
    var r:W32.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- z;
    z <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox2 (x, y, z);
    r <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- r;
    r <- aux;
    return (r);
  }
  
  proc jazz_sbox3 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    var aux: W32.t;
    
    var r:W32.t;
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- x;
    x <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- y;
    y <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- z;
    z <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox3 (x, y, z);
    r <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <- r;
    r <- aux;
    return (r);
  }
  
  proc jazz_sbox (state:W32.t Array12.t, column:W64.t) : W32.t Array12.t = {
    var aux_0: W64.t;
    var aux: W32.t Array12.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- state;
    state <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux_0 <- column;
    column <- aux_0;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ sbox (state, column);
    state <- aux;
    return (state);
  }
  
  proc jazz_small_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t Array12.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- state;
    state <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ small_swap (state);
    state <- aux;
    return (state);
  }
  
  proc jazz_big_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t Array12.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- state;
    state <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ big_swap (state);
    state <- aux;
    return (state);
  }
  
  proc jazz_gimli (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: W32.t Array12.t;
    
    
    
    leakages <- LeakAddr([]) :: leakages;
    aux <- state;
    state <- aux;
    leakages <- LeakAddr([]) :: leakages;
    aux <@ gimli (state);
    state <- aux;
    return (state);
  }
}.

