"""
This module provides utilities shared by the `saw.py` scripts that use
the SAW Remote API to verify Rust implementations against their Cryptol
specifications. Scripts locate it relative to the repository root, for
example:

    repository = next(p for p in Path(__file__).absolute().parents
                      if (p/"shared"/"SAW").is_dir())
    sys.path.append(str(repository/"shared"/"SAW"))
    from saw_utils import ref_to_fresh
"""

from typing import Optional, Tuple

from saw_client.crucible import Contract, FreshVar, SetupVal
from saw_client.mir_type import MIRType


def ref_to_fresh(c : Contract, ty : MIRType, name : Optional[str] = None,
                 read_only : bool = False) -> Tuple[FreshVar, SetupVal]:
    """Add to ``Contract`` ``c`` an allocation of a reference of type ``ty`` initialized to an unknown fresh value.
    If ``read_only == True`` then the allocated memory is immutable.

    :returns A fresh variable bound to the reference's initial value and the newly allocated reference. (The fresh
             variable will be assigned ``name`` if provided/available.)"""
    var = c.fresh_var(ty, name)
    ptr = c.alloc(ty, points_to = var, read_only = read_only)
    return (var, ptr)
