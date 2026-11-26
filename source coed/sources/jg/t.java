package jg;

import ah.x3;
import android.app.Activity;
import kg.g3;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class t implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25774a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f25775b;

    public /* synthetic */ t(Activity activity, int i10) {
        this.f25774a = i10;
        this.f25775b = activity;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        int i10 = this.f25774a;
        Activity activity = this.f25775b;
        switch (i10) {
            case 0:
                String str = (String) obj;
                cc.j<Long, ? extends pc.p<? super Activity, ? super studio.scillarium.ottnavigator.c, cc.r>> jVar = studio.scillarium.ottnavigator.c.o0;
                boolean z10 = true;
                if (!kotlin.jvm.internal.l.a(str, ag.h0.E((String) x3.f1092a.getValue())) || kotlin.jvm.internal.l.a(str, g3.W.v())) {
                    if (!kotlin.jvm.internal.l.a(str, g3.f26661d0.y(true))) {
                        z10 = false;
                    }
                    return Boolean.valueOf(z10);
                }
                cc.n nVar = ag.g0.f588c;
                x3.f1096e = System.currentTimeMillis() + ag.g0.f586a;
                ah.p0.a(activity);
                return Boolean.valueOf(z10);
            default:
                new sh.r((ng.h) obj, activity).a();
                return cc.r.f5602a;
        }
    }
}
