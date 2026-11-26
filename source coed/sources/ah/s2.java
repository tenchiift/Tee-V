package ah;

import android.app.Activity;
import android.os.Handler;
import android.util.JsonReader;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class s2 implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1011a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1012b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1013c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ Object f1014d;

    public /* synthetic */ s2(Object obj, Object obj2, Object obj3, int i10) {
        this.f1011a = i10;
        this.f1012b = obj;
        this.f1013c = obj2;
        this.f1014d = obj3;
    }

    @Override // pc.l
    public final Object invoke(Object obj) throws IOException {
        int i10 = this.f1011a;
        Object obj2 = this.f1014d;
        Object obj3 = this.f1013c;
        Object obj4 = this.f1012b;
        switch (i10) {
            case 0:
                dg.a aVar = (dg.a) obj4;
                Activity activity = (Activity) obj3;
                pc.a aVar2 = (pc.a) obj2;
                String str = (String) obj;
                if (kotlin.jvm.internal.l.a(str, aVar.f21827e)) {
                    cc.n nVar = ag.g0.f588c;
                    Integer num = 50;
                    long jLongValue = num.longValue();
                    b3.k kVar = new b3.k(activity, aVar, aVar2);
                    if (jLongValue <= 0) {
                        ((Handler) ag.g0.f588c.getValue()).post(kVar);
                    } else {
                        ((Handler) ag.g0.f588c.getValue()).postDelayed(kVar, jLongValue);
                    }
                }
                return Boolean.valueOf(kotlin.jvm.internal.l.a(str, aVar.f21827e));
            default:
                JsonReader jsonReader = (JsonReader) obj4;
                vg.f fVar = (vg.f) obj3;
                String str2 = (String) obj2;
                String[] strArr = xa.k.f36809a;
                a.f(85371064942592L, strArr);
                if (kotlin.jvm.internal.l.a((String) obj, a.f(85388244811776L, strArr))) {
                    cc.n nVar2 = ag.k.f605a;
                    ag.k.d(jsonReader, new cg.b(fVar, jsonReader, str2, 3));
                } else {
                    jsonReader.skipValue();
                }
                return cc.r.f5602a;
        }
    }
}
