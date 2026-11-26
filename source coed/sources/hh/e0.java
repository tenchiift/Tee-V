package hh;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.io.IOException;
import java.io.Reader;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import sh.w4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class e0 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f24044a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f24045b;

    public /* synthetic */ e0(Object obj, int i10) {
        this.f24044a = i10;
        this.f24045b = obj;
    }

    /* JADX WARN: Code duplicated, block: B:56:0x0156  */
    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int iIntValue;
        int i10 = this.f24044a;
        Integer num = null;
        num = null;
        boolean z10 = true;
        int iIntValue2 = 0;
        String[] strArr = xa.k.f36809a;
        Object obj2 = this.f24045b;
        switch (i10) {
            case 0:
                pc.p pVar = (pc.p) obj2;
                String str = (String) obj;
                Integer numN = xc.k.n(10, xc.n.l0(xc.n.i0(str, ":")).toString());
                if (numN == null) {
                    iIntValue = 0;
                } else {
                    int iIntValue3 = numN.intValue();
                    if (-12 > iIntValue3 || iIntValue3 >= 13) {
                        numN = null;
                    }
                    if (numN != null) {
                        iIntValue = numN.intValue();
                    } else {
                        iIntValue = 0;
                    }
                }
                Integer numN2 = xc.k.n(10, xc.n.l0(xc.n.d0(str, ":")).toString());
                if (numN2 != null) {
                    int iIntValue4 = numN2.intValue();
                    if (iIntValue4 >= 0 && iIntValue4 < 60) {
                        num = numN2;
                    }
                    if (num != null) {
                        iIntValue2 = num.intValue();
                    }
                }
                pVar.invoke(Integer.valueOf(iIntValue), Integer.valueOf(iIntValue2));
                return cc.r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) obj2;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                cc.n nVar = ag.g0.f588c;
                Integer num2 = 100;
                long jLongValue = num2.longValue();
                studio.scillarium.ottnavigator.c.h hVar = new studio.scillarium.ottnavigator.c.h(new WeakReference(cVar.n()), cVar, (List) obj);
                if (jLongValue <= 0) {
                    ((Handler) ag.g0.f588c.getValue()).post(hVar);
                } else {
                    ((Handler) ag.g0.f588c.getValue()).postDelayed(hVar, jLongValue);
                }
                return cc.r.f5602a;
            case 2:
                ah.a.f(107657650241536L, strArr);
                String str2 = ((xc.e) obj).a().get(1);
                cc.n nVar2 = ag.g0.f588c;
                xa.k.a(107683420045312L);
                return str2 + "\n" + ((String) obj2);
            case 3:
                sh.w wVar = (sh.w) obj2;
                ng.e eVar = (ng.e) obj;
                w4 w4Var = wVar.f32751b;
                (w4Var != null ? w4Var : null).dismiss();
                pc.l<ng.e, cc.r> lVar = wVar.f33333g;
                if (lVar != null) {
                    lVar.invoke(eVar);
                }
                return cc.r.f5602a;
            case 4:
                kotlin.jvm.internal.w wVar2 = (kotlin.jvm.internal.w) obj2;
                ah.a.f(92036854185984L, strArr);
                String strC = nc.f.c((Reader) obj);
                if (xc.n.y(strC, ah.a.f(92066918957056L, strArr), false) && xc.n.y(strC, ah.a.f(92101278695424L, strArr), false) && strC.length() > 1024) {
                    wVar2.f27027a = true;
                }
                return cc.r.f5602a;
            case 5:
                kotlin.jvm.internal.y yVar = (kotlin.jvm.internal.y) obj2;
                String str3 = (String) obj;
                ah.a.f(68049461837824L, strArr);
                if (yVar.f27029a <= 0 || xc.n.y(str3, ah.a.f(68058051772416L, strArr), false)) {
                    z10 = false;
                } else {
                    yVar.f27029a--;
                }
                return Boolean.valueOf(z10);
            default:
                ArrayList arrayList = (ArrayList) obj2;
                ah.a.f(80805514706944L, strArr);
                cc.n nVar3 = ag.k.f605a;
                JsonReader jsonReaderE = ag.k.e((Reader) obj);
                try {
                    ag.k.d(jsonReaderE, new vg.l(jsonReaderE, arrayList));
                    cc.r rVar = cc.r.f5602a;
                    jsonReaderE.close();
                    return cc.r.f5602a;
                } catch (Throwable th2) {
                    try {
                        throw th2;
                    } catch (Throwable th3) {
                        jd.a.c(jsonReaderE, th2);
                        throw th3;
                    }
                }
        }
    }
}
