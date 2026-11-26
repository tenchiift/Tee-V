package v5;

import com.google.android.exoplayer2.Format;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import q9.l0;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f35121a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final List<Format> f35122b;

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public g(int i10) {
        this(i10, l0.f31543e);
        q9.r.b bVar = q9.r.f31581b;
    }

    public g(int i10, List<Format> list) {
        this.f35121a = i10;
        this.f35122b = list;
    }

    public final d0 a(int i10, d0.b bVar) {
        String str = bVar.f35080a;
        if (i10 == 2) {
            return new t(new k(new e0(b(bVar))));
        }
        if (i10 == 3 || i10 == 4) {
            return new t(new q(str));
        }
        if (i10 == 21) {
            return new t(new o());
        }
        if (i10 == 27) {
            if (c(4)) {
                return null;
            }
            return new t(new m(new z(b(bVar)), c(1), c(8)));
        }
        if (i10 == 36) {
            return new t(new n(new z(b(bVar))));
        }
        if (i10 == 89) {
            return new t(new i(bVar.f35081b));
        }
        if (i10 != 138) {
            if (i10 == 172) {
                return new t(new d(str));
            }
            if (i10 == 257) {
                return new y(new s("application/vnd.dvb.ait"));
            }
            if (i10 != 129) {
                if (i10 != 130) {
                    if (i10 == 134) {
                        if (c(16)) {
                            return null;
                        }
                        return new y(new s("application/x-scte35"));
                    }
                    if (i10 != 135) {
                        switch (i10) {
                            case 15:
                                if (c(2)) {
                                    return null;
                                }
                                return new t(new f(false, str));
                            case 16:
                                return new t(new l(new e0(b(bVar))));
                            case 17:
                                if (c(2)) {
                                    return null;
                                }
                                return new t(new p(str));
                            default:
                                return null;
                        }
                    }
                } else if (!c(64)) {
                    return null;
                }
            }
            return new t(new b(str));
        }
        return new t(new h(str));
    }

    public final List<Format> b(d0.b bVar) {
        String str;
        int i10;
        boolean zC = c(32);
        List<Format> list = this.f35122b;
        if (zC) {
            return list;
        }
        d7.x xVar = new d7.x(bVar.f35082c);
        while (xVar.a() > 0) {
            int iQ = xVar.q();
            int iQ2 = xVar.f21582b + xVar.q();
            if (iQ == 134) {
                ArrayList arrayList = new ArrayList();
                int iQ3 = xVar.q() & 31;
                for (int i11 = 0; i11 < iQ3; i11++) {
                    String strO = xVar.o(3, p9.c.f30913c);
                    int iQ4 = xVar.q();
                    boolean z10 = (iQ4 & 128) != 0;
                    if (z10) {
                        i10 = iQ4 & 63;
                        str = "application/cea-708";
                    } else {
                        str = "application/cea-608";
                        i10 = 1;
                    }
                    byte bQ = (byte) xVar.q();
                    xVar.B(1);
                    List<byte[]> listSingletonList = z10 ? Collections.singletonList((bQ & 64) != 0 ? new byte[]{1} : new byte[]{0}) : null;
                    Format.b bVar2 = new Format.b();
                    bVar2.f9448k = str;
                    bVar2.f9441c = strO;
                    bVar2.C = i10;
                    bVar2.f9450m = listSingletonList;
                    arrayList.add(new Format(bVar2));
                }
                list = arrayList;
            }
            xVar.A(iQ2);
        }
        return list;
    }

    public final boolean c(int i10) {
        return (i10 & this.f35121a) != 0;
    }
}
