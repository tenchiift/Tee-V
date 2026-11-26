package ah;

import android.util.JsonReader;
import java.util.HashMap;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class k1 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f871a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f872b;

    public /* synthetic */ k1(Object obj, int i10) {
        this.f871a = i10;
        this.f872b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        switch (this.f871a) {
            case 0:
                ((HashMap) obj).put((String) this.f872b, ((JsonReader) obj2).nextString());
                break;
            default:
                vg.m mVar = (vg.m) this.f872b;
                String str = (String) obj;
                String str2 = (String) obj2;
                String[] strArr = xa.k.f36809a;
                a.f(92200062943232L, strArr);
                a.f(92217242812416L, strArr);
                if (kotlin.jvm.internal.l.a(str, a.f(92243012616192L, strArr))) {
                    og.a0.a aVar = mVar.f30064a;
                    (aVar != null ? aVar : null).e(a.f(92281667321856L, strArr), str2);
                } else if (kotlin.jvm.internal.l.a(str, a.f(92320322027520L, strArr))) {
                    og.a0.a aVar2 = mVar.f30064a;
                    (aVar2 != null ? aVar2 : null).e(a.f(92354681765888L, strArr), str2);
                }
                mVar.A();
                break;
        }
        return cc.r.f5602a;
    }
}
