package ah;

import android.util.JsonReader;
import java.util.HashMap;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class g1 implements pc.p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f799a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f800b;

    public /* synthetic */ g1(Object obj, int i10) {
        this.f799a = i10;
        this.f800b = obj;
    }

    @Override // pc.p
    public final Object invoke(Object obj, Object obj2) {
        switch (this.f799a) {
            case 0:
                ((HashMap) obj).put((String) this.f800b, Integer.valueOf(((JsonReader) obj2).nextInt()));
                break;
            case 1:
                sh.c4 c4Var = (sh.c4) this.f800b;
                ng.c cVar = (ng.c) obj;
                ng.e eVar = (ng.e) obj2;
                c4Var.f32749l = true;
                sh.w4 w4Var = c4Var.f32751b;
                if (w4Var == null) {
                    w4Var = null;
                }
                w4Var.dismiss();
                c4Var.f32746h.invoke(cVar, eVar);
                break;
            default:
                zf.g gVar = (zf.g) this.f800b;
                Integer num = (Integer) obj;
                num.getClass();
                gVar.invoke(num);
                break;
        }
        return cc.r.f5602a;
    }
}
