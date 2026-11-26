package cg;

import ag.g0;
import java.text.SimpleDateFormat;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class w {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f5917a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final fg.c f5918b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Map<String, String> f5919c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final r f5920d;

    public static final class a {
        public static w a(byte[] bArr) {
            Map map;
            r.a aVar;
            if (bArr == null) {
                return null;
            }
            try {
                oe.m mVarC = oe.g.c(bArr);
                try {
                    byte bV = mVarC.v();
                    if (bV > 3) {
                        mVarC.close();
                        return null;
                    }
                    int iX = mVarC.x();
                    byte bV2 = mVarC.v();
                    fg.c cVarC = bV2 == 0 ? null : fg.d.c(mVarC, bV2);
                    int iA = mVarC.A();
                    if (iA == 0) {
                        map = dc.v.f21756a;
                    } else {
                        HashMap map2 = new HashMap(iA);
                        int i10 = 1;
                        if (1 <= iA) {
                            while (true) {
                                map2.put(mVarC.G(), mVarC.G());
                                if (i10 == iA) {
                                    break;
                                }
                                i10++;
                            }
                        }
                        map = map2;
                    }
                    short sF = mVarC.F();
                    r.a[] aVarArr = (r.a[]) r.a.f5899c.getValue();
                    int length = aVarArr.length;
                    int i11 = 0;
                    while (true) {
                        if (i11 >= length) {
                            aVar = null;
                            break;
                        }
                        aVar = aVarArr[i11];
                        if (aVar.f5905a == sF) {
                            break;
                        }
                        i11++;
                    }
                    w wVar = new w(iX, cVarC, (Map<String, String>) map, (r) (aVar != null ? aVar.f5906b.invoke(mVarC, Byte.valueOf(bV)) : null));
                    mVarC.close();
                    return wVar;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(mVarC, th2);
                        throw th3;
                    }
                }
            } catch (Exception e10) {
                g0.b(e10, null);
                return null;
            }
            g0.b(e10, null);
            return null;
        }
    }

    public w() {
        this((fg.c) null, (Map) null, (r) null, 15);
    }

    public w(int i10, fg.c cVar, Map<String, String> map, r rVar) {
        this.f5917a = i10;
        this.f5918b = cVar;
        this.f5919c = map;
        this.f5920d = rVar;
    }

    /* JADX WARN: 'this' call moved to the top of the method (can break code semantics) */
    public w(fg.c cVar, Map map, r rVar, int i10) {
        this((int) ((System.currentTimeMillis() + g0.f586a) / ((long) 1000)), (i10 & 2) != 0 ? null : cVar, (Map<String, String>) ((i10 & 4) != 0 ? dc.v.f21756a : map), (i10 & 8) != 0 ? null : rVar);
        cc.n nVar = g0.f588c;
    }

    public final byte[] a() {
        Map<String, String> map = this.f5919c;
        try {
            oe.a aVarA = oe.g.a();
            try {
                aVarA.k((byte) 3);
                aVarA.m(this.f5917a);
                fg.c cVar = this.f5918b;
                short s10 = 0;
                if (cVar == null) {
                    aVarA.k((byte) 0);
                } else {
                    aVarA.k((byte) 6);
                    fg.d.b(aVarA, cVar, new StringBuilder());
                }
                aVarA.p(map.size());
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    String key = entry.getKey();
                    String value = entry.getValue();
                    aVarA.u(key);
                    aVarA.u(value);
                }
                r rVar = this.f5920d;
                if (rVar != null) {
                    s10 = rVar.f5898a.f5905a;
                } else {
                    cc.n nVar = r.a.f5899c;
                }
                aVarA.s(s10);
                if (rVar != null) {
                    rVar.a(aVarA);
                }
                byte[] bArrF = aVarA.F();
                aVarA.close();
                return bArrF;
            } catch (Throwable th2) {
                try {
                    throw th2;
                } catch (Throwable th3) {
                    jd.a.c(aVarA, th2);
                    throw th3;
                }
            }
        } catch (Exception e10) {
            g0.b(e10, null);
            return null;
        }
    }

    public final String toString() {
        String str = new SimpleDateFormat("MMM-dd HH:mm", Locale.getDefault()).format(Long.valueOf(((long) this.f5917a) * 1000));
        r rVar = this.f5920d;
        return "DB{" + str + " ; " + this.f5918b + " ; " + this.f5919c + " ; " + (rVar != null ? rVar.f5898a : null) + "}";
    }
}
