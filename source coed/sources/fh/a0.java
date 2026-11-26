package fh;

import ah.i5;
import java.text.SimpleDateFormat;
import java.util.Locale;
import wh.t0;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class a0 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22902a;

    public /* synthetic */ a0(int i10) {
        this.f22902a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        int iA2;
        switch (this.f22902a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("mm", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22984b + iA)) * 1000));
            case 1:
                i0.b bVar2 = (i0.b) obj;
                String str2 = (String) obj2;
                if (str2 != null) {
                    i0.f22972e.getClass();
                    iA2 = i0.a.a(str2);
                } else {
                    iA2 = 0;
                }
                return new SimpleDateFormat("MM", Locale.getDefault()).format(Long.valueOf(((long) (bVar2.f22984b + iA2)) * 1000));
            case 2:
                studio.scillarium.ottnavigator.c.b0((studio.scillarium.ottnavigator.c) obj2, 3);
                return cc.r.f5602a;
            default:
                return Integer.valueOf(i5.b(((t0.b) obj).f36549a, ((t0.b) obj2).f36549a));
        }
    }
}
