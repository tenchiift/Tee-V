package cg;

import ag.g0;
import ah.m4;
import ah.q2;
import ah.u3;
import android.content.Context;
import android.os.Looper;
import android.util.LruCache;
import com.ctc.wstx.cfg.InputConfigFlags;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Context f5863a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static String f5866d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile eg.d f5867e;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f5864b = new a(InputConfigFlags.CFG_XMLID_UNIQ_CHECKS);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final ag.z<String, String> f5865c = new ag.z<>(3);

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final cc.n f5868f = new cc.n(new q2(1));

    public static final class a extends LruCache<String, byte[]> {
        @Override // android.util.LruCache
        public final int sizeOf(String str, byte[] bArr) {
            return bArr.length;
        }
    }

    public static final class b implements xb.a {
        @Override // xb.a
        public final byte[] a(byte[] bArr) {
            return x.a(bArr);
        }

        @Override // xb.a
        public final int b(int i10) {
            return i10;
        }

        @Override // xb.a
        public final long c(long j) {
            return j;
        }

        @Override // xb.a
        public final byte[] d(byte[] bArr) {
            return x.a(bArr);
        }

        @Override // xb.a
        public final int e(int i10) {
            return i10;
        }

        @Override // xb.a
        public final long f(long j) {
            return j;
        }
    }

    public static eg.d a() {
        eg.d dVar = f5867e;
        if (dVar == null) {
            cc.n nVar = g0.f588c;
            new Throwable();
        }
        return dVar;
    }

    public static w b(l lVar, String str) {
        byte[] bArrG;
        byte[] bArrD;
        String strE = e(lVar, str);
        a aVar = f5864b;
        byte[] bArr = aVar.get(strE);
        if (bArr == null) {
            if (lVar.f5891c) {
                wb.m mVar = (wb.m) f5868f.getValue();
                synchronized (mVar) {
                    wb.b bVar = mVar.f36204g.get(strE);
                    if (bVar != null && bVar.a() == 7) {
                        wb.a aVar2 = (wb.a) bVar;
                        if (aVar2.f36193e) {
                            bArrD = wb.o.d(mVar, aVar2, mVar.f36201d);
                            if (bArrD == null || bArrD.length == 0) {
                                mVar.remove(strE);
                            } else {
                                aVar2.f36190b = bArrD;
                                aVar2.f36193e = false;
                            }
                        } else {
                            bArrD = (byte[]) aVar2.f36190b;
                        }
                    }
                    bArrD = null;
                }
                bArrG = bArrD;
            } else {
                eg.d dVarA = a();
                bArrG = dVarA != null ? dVarA.g(1, eg.d.l(strE)) : null;
            }
            if (bArrG == null) {
                return null;
            }
            bArr = bArrG;
        }
        if (bArr.length < 419430) {
            aVar.put(strE, bArr);
        }
        return w.a.a(bArr);
    }

    public static byte[] c(String str) {
        byte[] bArrG;
        a aVar = f5864b;
        byte[] bArr = aVar.get(str);
        if (bArr != null) {
            return bArr;
        }
        eg.d dVarA = a();
        if (dVarA == null || (bArrG = dVarA.g(1, eg.d.l(str))) == null) {
            return null;
        }
        if (bArrG.length < 419430) {
            aVar.put(str, bArrG);
        }
        return bArrG;
    }

    public static String d(z zVar, String str) {
        String strF = f(zVar, str);
        String strD = f5865c.d(strF);
        if (strD != null) {
            return strD;
        }
        return ((wb.m) f5868f.getValue()).getString("p/" + strF, null);
    }

    public static String e(l lVar, String str) {
        boolean z10 = lVar.f5892d;
        String str2 = lVar.f5889a;
        if (z10 && !kotlin.jvm.internal.l.a(str, "<none>")) {
            if ((str == null ? f5866d : str) != null) {
                if (str == null) {
                    str = f5866d;
                }
                return a9.a.e("PS/", str, "/", str2);
            }
        }
        return str2;
    }

    public static String f(z zVar, String str) {
        boolean z10 = zVar.j;
        String str2 = zVar.f5926a;
        if (z10 && !kotlin.jvm.internal.l.a(str, "<none>")) {
            if ((str == null ? f5866d : str) != null) {
                if (str == null) {
                    str = f5866d;
                }
                return a9.a.e("PS/", str, "/", str2);
            }
        }
        return str2;
    }

    public static String g(String str) {
        return ((wb.m) f5868f.getValue()).getString("*/" + str, null);
    }

    public static void h(l lVar, String str) {
        String strE = e(lVar, str);
        f5864b.remove(strE);
        if (lVar.f5891c) {
            ((wb.m) f5868f.getValue()).remove(strE);
            return;
        }
        if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
            g0.d(new u3(strE, 1));
            return;
        }
        eg.d dVarA = a();
        if (dVarA != null) {
            dVarA.j(strE, null, null);
        }
    }

    public static void i(l lVar, w wVar, String str) {
        byte[] bArrA = wVar.a();
        if (bArrA == null) {
            return;
        }
        String strE = e(lVar, str);
        m(strE, bArrA);
        if (lVar.f5891c) {
            ((wb.m) f5868f.getValue()).h(strE, bArrA);
            return;
        }
        if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
            g0.d(new m4(1, strE, bArrA));
            return;
        }
        eg.d dVarA = a();
        if (dVarA != null) {
            dVarA.j(strE, bArrA, null);
        }
    }

    public static void j(String str, byte[] bArr, Long l10) {
        m(str, bArr);
        if (kotlin.jvm.internal.l.a(Looper.getMainLooper(), Looper.myLooper())) {
            g0.d(new d(str, bArr, l10, 0));
            return;
        }
        eg.d dVarA = a();
        if (dVarA != null) {
            dVarA.j(str, bArr, l10);
        }
    }

    public static void k(z zVar, String str, String str2) {
        String strF = f(zVar, str2);
        f5865c.i(strF, str);
        cc.n nVar = f5868f;
        if (str != null) {
            ((wb.m) nVar.getValue()).putString("p/" + strF, str);
            return;
        }
        ((wb.m) nVar.getValue()).remove("p/" + strF);
    }

    public static void l(String str, String str2) {
        cc.n nVar = f5868f;
        if (str2 != null) {
            ((wb.m) nVar.getValue()).putString("*/" + str, str2);
            return;
        }
        ((wb.m) nVar.getValue()).remove("*/" + str);
    }

    public static void m(String str, byte[] bArr) {
        a aVar = f5864b;
        if (aVar.get(str) == null) {
            cc.r rVar = cc.r.f5602a;
        } else if (bArr == null || bArr.length >= 419430) {
            aVar.remove(str);
        } else {
            aVar.put(str, bArr);
        }
    }
}
