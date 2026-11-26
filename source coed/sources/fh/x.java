package fh;

import ah.p0;
import ah.x3;
import java.text.SimpleDateFormat;
import java.util.Locale;
import kg.g3;
import sh.q1;
import studio.scillarium.ottnavigator.PlayerActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class x implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23033a;

    public /* synthetic */ x(int i10) {
        this.f23033a = i10;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        int iA;
        boolean zL;
        switch (this.f23033a) {
            case 0:
                i0.b bVar = (i0.b) obj;
                String str = (String) obj2;
                if (str != null) {
                    i0.f22972e.getClass();
                    iA = i0.a.a(str);
                } else {
                    iA = 0;
                }
                return new SimpleDateFormat("dd", Locale.getDefault()).format(Long.valueOf(((long) (bVar.f22985c + iA)) * 1000));
            case 1:
                i0.b bVar2 = (i0.b) obj;
                return String.valueOf((bVar2.f22985c - bVar2.f22984b) / 60);
            default:
                PlayerActivity playerActivity = ((q1) obj2).f33159e.f29189a;
                Boolean bool = p0.f956a;
                int i10 = 1;
                if (bool != null) {
                    zL = bool.booleanValue();
                } else {
                    zL = g3.f26666e0.l(true);
                    p0.f956a = Boolean.valueOf(zL);
                }
                if (!zL) {
                    cc.n nVar = x3.f1092a;
                    x3.f(playerActivity, new kg.n(playerActivity, i10));
                }
                return cc.r.f5602a;
        }
    }
}
