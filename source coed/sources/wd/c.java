package wd;

import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.y;
import dc.s;
import java.io.EOFException;
import java.util.ArrayList;
import vd.z;

/* JADX INFO: loaded from: classes3.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final vd.h f36283a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final vd.h f36284b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final vd.h f36285c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final vd.h f36286d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final vd.h f36287e;

    static {
        vd.h hVar = new vd.h("/".getBytes(xc.a.f36811b));
        hVar.f35417c = "/";
        f36283a = hVar;
        vd.h hVar2 = new vd.h("\\".getBytes(xc.a.f36811b));
        hVar2.f35417c = "\\";
        f36284b = hVar2;
        vd.h hVar3 = new vd.h("/\\".getBytes(xc.a.f36811b));
        hVar3.f35417c = "/\\";
        f36285c = hVar3;
        vd.h hVar4 = new vd.h(".".getBytes(xc.a.f36811b));
        hVar4.f35417c = ".";
        f36286d = hVar4;
        vd.h hVar5 = new vd.h("..".getBytes(xc.a.f36811b));
        hVar5.f35417c = "..";
        f36287e = hVar5;
    }

    public static final int a(z zVar) {
        vd.h hVar = zVar.f35460a;
        if (hVar.p() != 0) {
            if (hVar.v(0) != 47) {
                if (hVar.v(0) == 92) {
                    if (hVar.p() > 2 && hVar.v(1) == 92) {
                        int iR = hVar.r(f36284b.u(), 2);
                        return iR == -1 ? hVar.p() : iR;
                    }
                } else if (hVar.p() > 2 && hVar.v(1) == 58 && hVar.v(2) == 92) {
                    char cV = (char) hVar.v(0);
                    if ('a' <= cV && cV < '{') {
                        return 3;
                    }
                    if ('A' <= cV && cV < '[') {
                        return 3;
                    }
                }
            }
            return 1;
        }
        return -1;
    }

    public static final z b(z zVar, z zVar2, boolean z10) {
        zVar2.getClass();
        if (a(zVar2) != -1 || zVar2.e() != null) {
            return zVar2;
        }
        vd.h hVarC = c(zVar);
        if (hVarC == null && (hVarC = c(zVar2)) == null) {
            hVarC = f(z.f35459b);
        }
        vd.e eVar = new vd.e();
        eVar.q(zVar.f35460a);
        if (eVar.f35400b > 0) {
            eVar.q(hVarC);
        }
        eVar.q(zVar2.f35460a);
        return d(eVar, z10);
    }

    public static final vd.h c(z zVar) {
        vd.h hVar = zVar.f35460a;
        vd.h hVar2 = f36283a;
        if (vd.h.s(hVar, hVar2) != -1) {
            return hVar2;
        }
        vd.h hVar3 = zVar.f35460a;
        vd.h hVar4 = f36284b;
        if (vd.h.s(hVar3, hVar4) != -1) {
            return hVar4;
        }
        return null;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x011a A[EDGE_INSN: B:101:0x011a->B:84:0x011a BREAK  A[LOOP:1: B:53:0x00a9->B:116:0x00a9], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:102:0x0108 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:114:0x00cf A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:127:0x0126 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:50:0x00a1  */
    /* JADX WARN: Code duplicated, block: B:51:0x00a3  */
    /* JADX WARN: Code duplicated, block: B:55:0x00b1  */
    /* JADX WARN: Code duplicated, block: B:57:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:58:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:86:0x0121 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:87:0x0123  */
    /* JADX WARN: Code duplicated, block: B:91:0x0138  */
    public static final z d(vd.e eVar, boolean z10) throws EOFException {
        vd.h hVar;
        long j;
        char cI;
        boolean z11;
        ArrayList arrayList;
        boolean zExhausted;
        vd.h hVar2;
        int size;
        int i10;
        long jK;
        vd.h byteString;
        vd.h hVar3;
        vd.e eVar2 = new vd.e();
        vd.h hVarE = null;
        int i11 = 0;
        while (true) {
            if (!eVar.M(0L, f36283a)) {
                hVar = f36284b;
                if (!eVar.M(0L, hVar)) {
                    break;
                }
            }
            byte b10 = eVar.readByte();
            if (hVarE == null) {
                hVarE = e(b10);
            }
            i11++;
        }
        boolean z12 = i11 >= 2 && kotlin.jvm.internal.l.a(hVarE, hVar);
        vd.h hVar4 = f36285c;
        if (z12) {
            eVar2.q(hVarE);
            hVarE.F(hVarE.p(), eVar2);
        } else {
            if (i11 <= 0) {
                long jK2 = eVar.k(hVar4);
                if (hVarE == null) {
                    hVarE = jK2 == -1 ? f(z.f35459b) : e(eVar.i(jK2));
                }
                if (kotlin.jvm.internal.l.a(hVarE, hVar) && eVar.f35400b >= 2) {
                    j = -1;
                    if (eVar.i(1L) == 58 && (('a' <= (cI = (char) eVar.i(0L)) && cI < '{') || ('A' <= cI && cI < '['))) {
                        if (jK2 == 2) {
                            eVar2.write(eVar, 3L);
                        } else {
                            eVar2.write(eVar, 2L);
                        }
                    }
                }
                if (eVar2.f35400b > 0) {
                    z11 = true;
                } else {
                    z11 = false;
                }
                arrayList = new ArrayList();
                while (true) {
                    zExhausted = eVar.exhausted();
                    hVar2 = f36286d;
                    if (!zExhausted) {
                        break;
                    }
                    jK = eVar.k(hVar4);
                    if (jK == j) {
                        byteString = eVar.readByteString(eVar.f35400b);
                    } else {
                        byteString = eVar.readByteString(jK);
                        eVar.readByte();
                    }
                    hVar3 = f36287e;
                    if (byteString.equals(hVar3)) {
                        if (z11 || !arrayList.isEmpty()) {
                            if (z10 || (!z11 && (arrayList.isEmpty() || kotlin.jvm.internal.l.a(s.i0(arrayList), hVar3)))) {
                                arrayList.add(byteString);
                            } else if (!z12 || arrayList.size() != 1) {
                                if (!arrayList.isEmpty()) {
                                    arrayList.remove(arrayList.size() - 1);
                                }
                            }
                        }
                    } else if (byteString.equals(hVar2) && !byteString.equals(vd.h.f35414d)) {
                        arrayList.add(byteString);
                    }
                }
                size = arrayList.size();
                for (i10 = 0; i10 < size; i10++) {
                    if (i10 > 0) {
                        eVar2.q(hVarE);
                    }
                    eVar2.q((vd.h) arrayList.get(i10));
                }
                if (eVar2.f35400b == 0) {
                    eVar2.q(hVar2);
                }
                return new z(eVar2.readByteString(eVar2.f35400b));
            }
            eVar2.q(hVarE);
        }
        j = -1;
        if (eVar2.f35400b > 0) {
            z11 = true;
        } else {
            z11 = false;
        }
        arrayList = new ArrayList();
        while (true) {
            zExhausted = eVar.exhausted();
            hVar2 = f36286d;
            if (!zExhausted) {
                break;
                break;
            }
            jK = eVar.k(hVar4);
            if (jK == j) {
                byteString = eVar.readByteString(eVar.f35400b);
            } else {
                byteString = eVar.readByteString(jK);
                eVar.readByte();
            }
            hVar3 = f36287e;
            if (byteString.equals(hVar3)) {
                if (z11) {
                }
                if (z10) {
                }
                arrayList.add(byteString);
            } else if (byteString.equals(hVar2)) {
            }
        }
        size = arrayList.size();
        while (i10 < size) {
            if (i10 > 0) {
                eVar2.q(hVarE);
            }
            eVar2.q((vd.h) arrayList.get(i10));
        }
        if (eVar2.f35400b == 0) {
            eVar2.q(hVar2);
        }
        return new z(eVar2.readByteString(eVar2.f35400b));
    }

    public static final vd.h e(byte b10) {
        if (b10 == 47) {
            return f36283a;
        }
        if (b10 == 92) {
            return f36284b;
        }
        throw new IllegalArgumentException(r.f(b10, "not a directory separator: "));
    }

    public static final vd.h f(String str) {
        if (kotlin.jvm.internal.l.a(str, "/")) {
            return f36283a;
        }
        if (kotlin.jvm.internal.l.a(str, "\\")) {
            return f36284b;
        }
        throw new IllegalArgumentException(y.e("not a directory separator: ", str));
    }
}
