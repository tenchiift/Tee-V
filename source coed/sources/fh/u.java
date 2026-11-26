package fh;

import java.text.SimpleDateFormat;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class u implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23030a;

    public /* synthetic */ u(int i10) {
        this.f23030a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        switch (this.f23030a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("MM", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
            case 1:
                return ((i0.b) obj).f22983a.f29891f;
            default:
                String[] strArr = xa.k.f36809a;
                ah.a.f(143447612719104L, strArr);
                ah.a.f(143503447293952L, strArr);
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 1);
                return cc.r.f5602a;
        }
    }
}
