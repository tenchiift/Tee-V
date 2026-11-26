package h3;

import java.io.IOException;
import vd.f0;
import zc.g1;

/* JADX INFO: loaded from: classes.dex */
public class k implements d {
    public static void a(Appendable appendable, Object obj, pc.l lVar) throws IOException {
        if (lVar != null) {
            appendable.append((CharSequence) lVar.invoke(obj));
            return;
        }
        if (obj == null ? true : obj instanceof CharSequence) {
            appendable.append((CharSequence) obj);
        } else if (obj instanceof Character) {
            appendable.append(((Character) obj).charValue());
        } else {
            appendable.append(obj.toString());
        }
    }

    public static String b(String str) {
        return "TransportRuntime.".concat(str);
    }

    public static final int c(sc.d dVar, uc.f fVar) {
        boolean zIsEmpty = fVar.isEmpty();
        int i10 = fVar.f34756a;
        if (zIsEmpty) {
            throw new IllegalArgumentException("Cannot get random in empty range: " + fVar);
        }
        int i11 = fVar.f34757b;
        if (i11 < Integer.MAX_VALUE) {
            return dVar.t(i10, i11 + 1);
        }
        return i10 > Integer.MIN_VALUE ? dVar.t(i10 - 1, i11) + 1 : dVar.r();
    }

    public static final long d(sc.d dVar, uc.i iVar) {
        boolean zIsEmpty = iVar.isEmpty();
        long j = iVar.f34764a;
        if (zIsEmpty) {
            throw new IllegalArgumentException("Cannot get random in empty range: " + iVar);
        }
        long j10 = iVar.f34765b;
        if (j10 < Long.MAX_VALUE) {
            return dVar.w(j, j10 + 1);
        }
        return j > Long.MIN_VALUE ? dVar.w(j - 1, j10) + 1 : dVar.u();
    }

    public static Object e(pc.a aVar, ic.c cVar) {
        return zc.f.d(gc.g.f23466a, new g1(aVar, null), cVar);
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0021 A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:12:0x0022  */
    public static final int f(f0 f0Var, int i10) {
        int i11;
        int[] iArr = f0Var.f35413f;
        int i12 = i10 + 1;
        int length = f0Var.f35412e.length - 1;
        int i13 = 0;
        while (i13 <= length) {
            i11 = (i13 + length) >>> 1;
            int i14 = iArr[i11];
            if (i14 < i12) {
                i13 = i11 + 1;
            } else {
                if (i14 <= i12) {
                    if (i11 >= 0) {
                        return i11;
                    }
                    return ~i11;
                }
                length = i11 - 1;
            }
        }
        i11 = (-i13) - 1;
        if (i11 >= 0) {
            return i11;
        }
        return ~i11;
    }

    public static void g(int i10, int i11, boolean z10, zb.e[][] eVarArr) {
        zb.e[] eVarArr2 = eVarArr[i10];
        zb.e eVar = eVarArr2[i11];
        if (eVar != null) {
            eVar.f37443a = z10;
        } else {
            eVarArr2[i11] = new zb.e(z10, i10, i11, eVarArr.length, new zb.f(zb.g.f37453d, zb.d.f37441k));
        }
    }

    public static void h(int i10, int i11, zb.e[][] eVarArr) {
        int i12;
        int length = eVarArr.length;
        int i13 = -1;
        while (true) {
            int i14 = -1;
            while (true) {
                int i15 = i13 + i10;
                if (i15 >= 0 && i15 < length && (i12 = i14 + i11) >= 0 && i12 < length) {
                    boolean z10 = (i14 >= 0 && i14 < 7 && (i13 == 0 || i13 == 6)) || (i13 >= 0 && i13 < 7 && (i14 == 0 || i14 == 6)) || (2 <= i13 && i13 < 5 && 2 <= i14 && i14 <= 4);
                    zb.d dVar = zb.d.j;
                    if (i13 == 0) {
                        if (i14 == 0) {
                            dVar = zb.d.f37432a;
                        } else if (i14 == 6) {
                            dVar = zb.d.f37433b;
                        } else if (i14 != 7) {
                            dVar = zb.d.f37434c;
                        }
                    } else if (i13 == 6) {
                        if (i14 == 0) {
                            dVar = zb.d.f37438g;
                        } else if (i14 == 6) {
                            dVar = zb.d.f37439h;
                        } else if (i14 != 7) {
                            dVar = zb.d.f37440i;
                        }
                    } else if (i13 != 7) {
                        if (i14 == 0) {
                            dVar = zb.d.f37435d;
                        } else if (i14 == 6) {
                            dVar = zb.d.f37436e;
                        } else if (i14 != 7) {
                            dVar = zb.d.f37437f;
                        }
                    }
                    eVarArr[i15][i12] = new zb.e(z10, i15, i12, length, new zb.f(zb.g.f37450a, dVar));
                }
                if (i14 == 7) {
                    break;
                } else {
                    i14++;
                }
            }
            if (i13 == 7) {
                return;
            } else {
                i13++;
            }
        }
    }
}
