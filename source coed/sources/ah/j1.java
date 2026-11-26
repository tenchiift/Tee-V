package ah;

import android.app.Activity;
import android.util.JsonWriter;
import java.io.IOException;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class j1 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f852a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f853b;

    public /* synthetic */ j1(Object obj, int i10) {
        this.f852a = i10;
        this.f853b = obj;
    }

    public /* synthetic */ j1(pc.l lVar, zf.a aVar) {
        this.f852a = 2;
        this.f853b = lVar;
    }

    /* JADX WARN: Type inference failed for: r5v2, types: [java.lang.Object, java.util.Map] */
    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) throws IOException {
        int i10 = this.f852a;
        Object obj3 = this.f853b;
        switch (i10) {
            case 0:
                String str = (String) obj3;
                JsonWriter jsonWriter = (JsonWriter) obj2;
                Object obj4 = ((m1) obj).u.get(str);
                if (obj4 != null) {
                    jsonWriter.name(str).value((String) obj4);
                }
                break;
            case 1:
                vh.h0.h((Activity) obj3, (ng.e) obj, (ng.h) obj2);
                break;
            default:
                ((Integer) obj).getClass();
                a.f(2409476653056L, xa.j.f36808a);
                wh.a.f36432b.release();
                cc.n nVar = ag.g0.f588c;
                xa.j.a(2430951489536L);
                ((pc.l) obj3).invoke(ag.h0.E((String) obj2));
                break;
        }
        return cc.r.f5602a;
    }
}
