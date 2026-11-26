package fh;

import ah.i5;
import java.text.SimpleDateFormat;
import java.util.Collection;
import java.util.Locale;
import kg.f3;
import oh.d4;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class b0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22904a;

    public /* synthetic */ b0(int i10) {
        this.f22904a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f22904a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("mm", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
            case 1:
                f3.f26613g0.e(dc.s.h0((Collection) obj, ",", null, null, null, 62));
                return cc.r.f5602a;
            case 2:
                String[] strArr = xa.k.f36809a;
                ah.a.f(112845970735104L, strArr);
                ah.a.f(112901805309952L, strArr);
                ((studio.scillarium.ottnavigator.c) obj2).l0(ah.a.f(112940460015616L, strArr), new d4(), false, new jd.a());
                return cc.r.f5602a;
            default:
                return Integer.valueOf(i5.b(((og.a0.a) obj).f29889d, ((og.a0.a) obj2).f29889d));
        }
    }
}
