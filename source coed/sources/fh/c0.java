package fh;

import android.app.Activity;
import java.text.SimpleDateFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class c0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22913a;

    public /* synthetic */ c0(int i10) {
        this.f22913a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:12:0x0029  */
    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        int iB;
        switch (this.f22913a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("ss", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22984b + iA)) * 1000));
            case 1:
                Activity activity = (Activity) obj;
                String[] strArr = xa.k.f36809a;
                ah.a.f(112755776421888L, strArr);
                ah.a.f(112772956291072L, strArr);
                new sh.w(new th.h(activity), null, new ch.m(activity, 2), 2).m(activity);
                return cc.r.f5602a;
            default:
                qg.d dVar = (qg.d) obj;
                qg.d dVar2 = (qg.d) obj2;
                cc.j<Integer, Integer> jVar = dVar.f31821f;
                cc.j<Integer, Integer> jVar2 = dVar2.f31821f;
                if (jVar == null || jVar2 == null) {
                    iB = kotlin.jvm.internal.l.b(dVar.f31816a, dVar2.f31816a);
                } else {
                    int iIntValue = ((Number) jVar.f5588a).intValue();
                    int iIntValue2 = ((Number) jVar2.f5588a).intValue();
                    if (iIntValue < iIntValue2) {
                        iB = -1;
                    } else if (iIntValue > iIntValue2) {
                        iB = 1;
                    } else {
                        iB = kotlin.jvm.internal.l.b(dVar.f31816a, dVar2.f31816a);
                    }
                }
                return Integer.valueOf(iB);
        }
    }
}
