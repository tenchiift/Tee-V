package ah;

import android.app.Activity;
import android.util.SparseIntArray;
import java.io.BufferedInputStream;
import java.io.BufferedReader;
import java.io.InputStream;
import java.io.InputStreamReader;
import java.io.Reader;
import java.util.zip.GZIPInputStream;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f654a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f655b;

    public /* synthetic */ b0(hh.f fVar, hh.g0 g0Var) {
        this.f654a = 2;
        this.f655b = g0Var;
    }

    public /* synthetic */ b0(Object obj, int i10) {
        this.f654a = i10;
        this.f655b = obj;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        InputStream gZIPInputStream;
        switch (this.f654a) {
            case 0:
                ng.e eVar = (ng.e) this.f655b;
                int iIntValue = ((Integer) obj).intValue();
                return eVar.f29043a + "_" + iIntValue;
            case 1:
                SparseIntArray sparseIntArray = (SparseIntArray) this.f655b;
                int i10 = ((ng.e) obj).f29054m;
                sparseIntArray.put(i10, sparseIntArray.get(i10, 0) + 1);
                return cc.r.f5602a;
            case 2:
                hh.g0 g0Var = (hh.g0) this.f655b;
                BufferedInputStream bufferedInputStream = new BufferedInputStream((InputStream) obj, 8192);
                try {
                    int iA = hh.f.a(bufferedInputStream);
                    if (iA != 1) {
                        gZIPInputStream = iA != 2 ? bufferedInputStream : new qe.c0(bufferedInputStream);
                    } else {
                        gZIPInputStream = new GZIPInputStream(bufferedInputStream, 8192);
                    }
                    BufferedReader bufferedReader = new BufferedReader(new InputStreamReader(gZIPInputStream), 8192);
                    try {
                        bufferedReader.mark(1);
                        char[] cArr = new char[1];
                        bufferedReader.read(cArr);
                        if (cArr[0] != 65279) {
                            bufferedReader.reset();
                        }
                        int iC = g0Var.c(bufferedReader);
                        bufferedReader.close();
                        bufferedInputStream.close();
                        return Integer.valueOf(iC);
                    } catch (Throwable th2) {
                        try {
                            throw th2;
                        } catch (Throwable th3) {
                            jd.a.c(bufferedReader, th2);
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    try {
                        throw th4;
                    } catch (Throwable th5) {
                        jd.a.c(bufferedInputStream, th4);
                        throw th5;
                    }
                }
            case 3:
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                ((studio.scillarium.ottnavigator.c) this.f655b).e0((Activity) obj);
                return cc.r.f5602a;
            case 4:
                oh.k4 k4Var = (oh.k4) this.f655b;
                String str = (String) obj;
                kg.f3.f26631r.e(str);
                oh.d4 d4Var = k4Var.f30410a;
                d4Var.o0.f25893a = str;
                d4Var.X(true);
                return cc.r.f5602a;
            case 5:
                og.i0 i0Var = ((sh.q1) this.f655b).f33159e.f29189a.f33405s;
                if (i0Var == null) {
                    i0Var = null;
                }
                i0Var.w(true);
                return cc.r.f5602a;
            case 6:
                a.f(67005784784896L, xa.k.f36809a);
                ((pc.l) this.f655b).invoke((Reader) obj);
                return cc.r.f5602a;
            case 7:
                pc.a aVar = (pc.a) this.f655b;
                String[] strArr = xa.j.f36808a;
                wh.t0 t0Var = wh.a.f36431a;
                wh.a.d(wh.t0.c.a((String) obj));
                if (wh.a.f36431a != null) {
                    aVar.invoke();
                } else {
                    String strC = wh.p0.a.f36524a.c();
                    if (strC == null) {
                        strC = a.f(3332894621696L, strArr);
                    }
                    String strC2 = wh.p0.a.f36525b.c();
                    if (strC2 == null) {
                        strC2 = a.f(3337189588992L, strArr);
                    }
                    wh.a.b(strC, strC2, new jh.e(aVar, 8));
                }
                return cc.r.f5602a;
            case 8:
                ((hh.i) this.f655b).invoke(Boolean.valueOf(Boolean.parseBoolean((String) obj)));
                return cc.r.f5602a;
            default:
                jh.x xVar = (jh.x) this.f655b;
                Boolean bool = (Boolean) obj;
                bool.getClass();
                xVar.invoke(bool);
                return cc.r.f5602a;
        }
    }
}
