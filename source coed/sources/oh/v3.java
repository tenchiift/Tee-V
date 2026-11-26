package oh;

import java.io.InputStream;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class v3 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f30667a;

    public /* synthetic */ v3(int i10) {
        this.f30667a = i10;
    }

    /* JADX WARN: Code duplicated, block: B:26:0x0061  */
    @Override // pc.l
    public final Object invoke(Object obj) {
        boolean z10;
        switch (this.f30667a) {
            case 0:
                return ((jh.j) obj).f25967c.f22868a;
            case 1:
                nh.u uVar = (nh.u) obj;
                if (uVar.g() && uVar.f29190b.f29052k) {
                    z10 = kg.g3.B1.l(true);
                }
                return Boolean.valueOf(z10);
            case 2:
                nh.u uVar2 = (nh.u) obj;
                new sh.o0(uVar2, 5, null, uVar2.f29190b, 12).a(uVar2.f29189a);
                return cc.r.f5602a;
            case 3:
                return ((ng.h) obj).k();
            case 4:
                return cc.r.f5602a;
            case 5:
                InputStream inputStream = (InputStream) obj;
                if (inputStream != null) {
                    vh.a0.c(inputStream);
                }
                return cc.r.f5602a;
            case 6:
                return new gg.a(16);
            default:
                kg.k kVar = (kg.k) obj;
                new wh.e(kVar.f26826a, kVar.j);
                return cc.r.f5602a;
        }
    }
}
