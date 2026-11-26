package ah;

import android.app.Activity;
import studio.scillarium.ottnavigator.ui.BaseTopLevelActivity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w0 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1071a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f1072b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f1073c;

    public /* synthetic */ w0(int i10, Object obj, Object obj2) {
        this.f1071a = i10;
        this.f1072b = obj;
        this.f1073c = obj2;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.a
    public final Object invoke() throws Throwable {
        switch (this.f1071a) {
            case 0:
                ((d1.a) this.f1072b).n((BaseTopLevelActivity) this.f1073c);
                return cc.r.f5602a;
            case 1:
                studio.scillarium.ottnavigator.c cVar = (studio.scillarium.ottnavigator.c) this.f1072b;
                String str = (String) this.f1073c;
                ag.p.c(cVar.K(), null, kotlin.jvm.internal.l.a(str, "pm"), kotlin.jvm.internal.l.a(str, "hwi"), 114);
                return cc.r.f5602a;
            case 2:
                ((oh.b0) this.f1072b).q((Activity) this.f1073c);
                return cc.r.f5602a;
            case 3:
                return oh.i2.a((oh.i2) this.f1072b, (sh.x) this.f1073c);
            case 4:
                ((nh.u) this.f1072b).f29203p = (Integer) this.f1073c;
                return cc.r.f5602a;
            case 5:
                sh.f2.b(12, (Activity) this.f1072b, (pc.a) this.f1073c);
                return cc.r.f5602a;
            case 6:
                ((lh.v) ((nh.u) this.f1072b).f29189a.A.getValue()).g((ng.e) ((cc.j) this.f1073c).f5588a);
                return cc.r.f5602a;
            default:
                vh.r0 r0Var = (vh.r0) this.f1072b;
                String str2 = (String) this.f1073c;
                ag.z<String, String> zVar = r0Var.f35982b.f29897m;
                String strD = zVar.d(str2);
                String[] strArr = xa.k.f36809a;
                if (kotlin.jvm.internal.l.a(strD, a.f(11304353923072L, strArr))) {
                    zVar.i(str2, null);
                } else {
                    zVar.i(str2, a.f(11312943857664L, strArr));
                }
                vh.r0.d(null);
                return cc.r.f5602a;
        }
    }
}
