require import AllCore IntDiv CoreMap List Distr.
from Jasmin require import JModel_x86.
import SLH64.


require import Array12.
require import WArray48.



module M = {
  proc sbox1 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    
    var a:W32.t;
    var b:W32.t;
    var c:W32.t;
    
    b <- z;
    b <- (b `<<` (W8.of_int 1));
    c <- y;
    c <- (c `&` z);
    c <- (c `<<` (W8.of_int 2));
    a <- x;
    a <- (a `^` b);
    a <- (a `^` c);
    return (a);
  }
  
  proc sbox2 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    
    var a:W32.t;
    var b:W32.t;
    var _of_:bool;
    var _cf_:bool;
    var _sf_:bool;
    var _zf_:bool;
    var  _0:bool;
    
    a <- y;
    b <- x;
    b <- (b `|` z);
    b <- (b `<<` (W8.of_int 1));
    (_of_, _cf_, _sf_,  _0, _zf_, a) <- XOR_32 a x;
    a <- (a `^` b);
    return (a);
  }
  
  proc sbox3 (x:W32.t, y:W32.t, z:W32.t) : W32.t = {
    
    var a:W32.t;
    var b:W32.t;
    
    a <- z;
    b <- x;
    b <- (b `&` y);
    b <- (b `<<` (W8.of_int 3));
    a <- (a `^` y);
    a <- (a `^` b);
    return (a);
  }
  
  proc rol (x:W32.t, bits:int) : W32.t = {
    
    
    
    x <- (x `|<<|` (W8.of_int bits));
    return (x);
  }
  
  proc sbox (state:W32.t Array12.t, column:W64.t) : W32.t Array12.t = {
    
    var x:W32.t;
    var y:W32.t;
    var z:W32.t;
    var s1:W32.t;
    var s2:W32.t;
    var s3:W32.t;
    
    x <- state.[(W64.to_uint ((W64.of_int 0) + column))];
    x <@ rol (x, 24);
    y <- state.[(W64.to_uint ((W64.of_int 4) + column))];
    y <@ rol (y, 9);
    z <- state.[(W64.to_uint ((W64.of_int 8) + column))];
    s1 <@ sbox1 (x, y, z);
    state.[(W64.to_uint ((W64.of_int 8) + column))] <- s1;
    s2 <@ sbox2 (x, y, z);
    state.[(W64.to_uint ((W64.of_int 4) + column))] <- s2;
    s3 <@ sbox3 (x, y, z);
    state.[(W64.to_uint ((W64.of_int 0) + column))] <- s3;
    return (state);
  }
  
  proc small_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    
    var x:W32.t;
    var y:W32.t;
    
    x <- state.[0];
    y <- state.[1];
    state.[0] <- y;
    state.[1] <- x;
    x <- state.[2];
    y <- state.[3];
    state.[2] <- y;
    state.[3] <- x;
    return (state);
  }
  
  proc big_swap (state:W32.t Array12.t) : W32.t Array12.t = {
    
    var x:W32.t;
    var y:W32.t;
    
    x <- state.[0];
    y <- state.[2];
    state.[0] <- y;
    state.[2] <- x;
    x <- state.[1];
    y <- state.[3];
    state.[1] <- y;
    state.[3] <- x;
    return (state);
  }
  
  proc gimli (state:W32.t Array12.t) : W32.t Array12.t = {
    var aux: int;
    
    var column:int;
    var tmp:W64.t;
    var round:int;
    
    round <- 24;
    while (0 < round) {
      column <- 0;
      while (column < 4) {
        tmp <- (W64.of_int column);
        state <@ sbox (state, tmp);
        column <- column + 1;
      }
      if (((round %% 4) = 0)) {
        state <@ small_swap (state);
      } else {
        
      }
      if (((round %% 4) = 2)) {
        state <@ big_swap (state);
      } else {
        
      }
      if (((round %% 4) = 0)) {
        state.[0] <- (state.[0] `^` (W32.of_int (round + 2654435584)));
      } else {
        
      }
      round <- round - 1;
    }
    return (state);
  }
  
  proc jazz_gimli (state:W32.t Array12.t) : W32.t Array12.t = {
    
    
    
    state <- state;
    state <@ gimli (state);
    return (state);
  }
}.

