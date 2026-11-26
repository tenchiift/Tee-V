package vd;

import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.GregorianCalendar;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.zip.Inflater;

/* JADX INFO: loaded from: classes3.dex */
public final class k0 extends l {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final z f35436e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final z f35437b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final l f35438c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final LinkedHashMap f35439d;

    static {
        String str = z.f35459b;
        f35436e = z.a.b("/");
    }

    public k0(z zVar, t tVar, LinkedHashMap linkedHashMap) {
        this.f35437b = zVar;
        this.f35438c = tVar;
        this.f35439d = linkedHashMap;
    }

    @Override // vd.l
    public final g0 a(z zVar) throws IOException {
        throw new IOException("zip file systems are read-only");
    }

    @Override // vd.l
    public final void b(z zVar, z zVar2) throws IOException {
        throw new IOException("zip file systems are read-only");
    }

    @Override // vd.l
    public final void c(z zVar) throws IOException {
        throw new IOException("zip file systems are read-only");
    }

    @Override // vd.l
    public final void d(z zVar) throws IOException {
        throw new IOException("zip file systems are read-only");
    }

    @Override // vd.l
    public final List<z> f(z zVar) throws IOException {
        z zVar2 = f35436e;
        zVar2.getClass();
        wd.h hVar = (wd.h) this.f35439d.get(wd.c.b(zVar2, zVar, true));
        if (hVar != null) {
            return dc.s.x0(hVar.f36313q);
        }
        throw new IOException("not a directory: " + zVar);
    }

    /* JADX WARN: Code duplicated, block: B:64:0x0115  */
    /* JADX WARN: Code duplicated, block: B:66:0x0123  */
    /* JADX WARN: Code duplicated, block: B:68:0x0127  */
    /* JADX WARN: Code duplicated, block: B:69:0x0133  */
    @Override // vd.l
    public final k h(z zVar) throws Throwable {
        Long lValueOf;
        long j;
        Long l10;
        Long lValueOf2;
        Long l11;
        Integer num;
        Long l12;
        Long lValueOf3;
        Throwable th2;
        Throwable th3;
        wd.h hVarE;
        z zVar2 = f35436e;
        zVar2.getClass();
        wd.h hVar = (wd.h) this.f35439d.get(wd.c.b(zVar2, zVar, true));
        if (hVar == null) {
            return null;
        }
        long j10 = hVar.f36305h;
        if (j10 != -1) {
            j jVarI = this.f35438c.i(this.f35437b);
            try {
                c0 c0Var = new c0(jVarI.h(j10));
                try {
                    hVarE = wd.l.e(c0Var, hVar);
                    try {
                        c0Var.close();
                        th3 = null;
                    } catch (Throwable th4) {
                        th3 = th4;
                    }
                } catch (Throwable th5) {
                    try {
                        c0Var.close();
                    } catch (Throwable th6) {
                        a1.h.b(th5, th6);
                    }
                    th3 = th5;
                    hVarE = null;
                }
                if (th3 != null) {
                    throw th3;
                }
                try {
                    jVarI.close();
                    th = null;
                } catch (Throwable th7) {
                    th = th7;
                }
                wd.h hVar2 = hVarE;
                th2 = th;
                hVar = hVar2;
            } catch (Throwable th8) {
                th2 = th8;
                if (jVarI != null) {
                    try {
                        jVarI.close();
                    } catch (Throwable th9) {
                        a1.h.b(th2, th9);
                    }
                }
                hVar = null;
            }
            if (th2 != null) {
                throw th2;
            }
        }
        boolean z10 = hVar.f36299b;
        boolean z11 = !z10;
        Long lValueOf4 = z10 ? null : Long.valueOf(hVar.f36303f);
        Long l13 = hVar.f36309m;
        if (l13 != null) {
            lValueOf = Long.valueOf((l13.longValue() / ((long) 10000)) - 11644473600000L);
        } else {
            Integer num2 = hVar.f36312p;
            lValueOf = num2 != null ? Long.valueOf(((long) num2.intValue()) * 1000) : null;
        }
        Long l14 = hVar.f36307k;
        if (l14 != null) {
            j = 11644473600000L;
            lValueOf2 = Long.valueOf((l14.longValue() / ((long) 10000)) - 11644473600000L);
        } else {
            j = 11644473600000L;
            Integer num3 = hVar.f36310n;
            if (num3 == null) {
                int i10 = hVar.j;
                if (i10 != -1) {
                    int i11 = hVar.f36306i;
                    if (i10 != -1) {
                        int i12 = (i10 >> 11) & 31;
                        int i13 = (i10 >> 5) & 63;
                        int i14 = (i10 & 31) << 1;
                        GregorianCalendar gregorianCalendar = new GregorianCalendar();
                        gregorianCalendar.set(14, 0);
                        gregorianCalendar.set(((i11 >> 9) & 127) + 1980, ((i11 >> 5) & 15) - 1, i11 & 31, i12, i13, i14);
                        lValueOf2 = Long.valueOf(gregorianCalendar.getTime().getTime());
                    }
                    l11 = hVar.f36308l;
                    if (l11 == null) {
                        num = hVar.f36311o;
                        if (num != null) {
                            lValueOf3 = Long.valueOf(((long) num.intValue()) * 1000);
                        } else {
                            l12 = null;
                        }
                        return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
                    }
                    lValueOf3 = Long.valueOf((l11.longValue() / ((long) 10000)) - j);
                    l12 = lValueOf3;
                    return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
                }
                l10 = null;
                l11 = hVar.f36308l;
                if (l11 == null) {
                    num = hVar.f36311o;
                    if (num != null) {
                        lValueOf3 = Long.valueOf(((long) num.intValue()) * 1000);
                    } else {
                        l12 = null;
                    }
                    return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
                }
                lValueOf3 = Long.valueOf((l11.longValue() / ((long) 10000)) - j);
                l12 = lValueOf3;
                return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
            }
            lValueOf2 = Long.valueOf(((long) num3.intValue()) * 1000);
        }
        l10 = lValueOf2;
        l11 = hVar.f36308l;
        if (l11 == null) {
            num = hVar.f36311o;
            if (num != null) {
                lValueOf3 = Long.valueOf(((long) num.intValue()) * 1000);
            } else {
                l12 = null;
            }
            return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
        }
        lValueOf3 = Long.valueOf((l11.longValue() / ((long) 10000)) - j);
        l12 = lValueOf3;
        return new k(z11, z10, null, lValueOf4, lValueOf, l10, l12);
    }

    @Override // vd.l
    public final j i(z zVar) {
        throw new UnsupportedOperationException("not implemented yet!");
    }

    @Override // vd.l
    public final g0 j(z zVar) throws IOException {
        throw new IOException("zip file systems are read-only");
    }

    @Override // vd.l
    public final i0 k(z zVar) throws Throwable {
        c0 c0Var;
        Throwable th2;
        z zVar2 = f35436e;
        zVar2.getClass();
        wd.h hVar = (wd.h) this.f35439d.get(wd.c.b(zVar2, zVar, true));
        if (hVar == null) {
            throw new FileNotFoundException("no such file: " + zVar);
        }
        long j = hVar.f36303f;
        j jVarI = this.f35438c.i(this.f35437b);
        try {
            c0Var = new c0(jVarI.h(hVar.f36305h));
            try {
                jVarI.close();
                th2 = null;
            } catch (Throwable th3) {
                th2 = th3;
            }
        } catch (Throwable th4) {
            if (jVarI != null) {
                try {
                    jVarI.close();
                } catch (Throwable th5) {
                    a1.h.b(th4, th5);
                }
            }
            c0Var = null;
            th2 = th4;
        }
        if (th2 != null) {
            throw th2;
        }
        wd.l.e(c0Var, null);
        return hVar.f36304g == 0 ? new wd.e(c0Var, j, true) : new wd.e(new q(new wd.e(c0Var, hVar.f36302e, true), new Inflater(true)), j, false);
    }
}
