package mg;

import ag.h0;
import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements pc.l {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ o f28409a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ h f28410b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f28411c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f28412d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ String f28413e;

    public j(Activity activity, String str, String str2, h hVar, o oVar) {
        this.f28409a = oVar;
        this.f28410b = hVar;
        this.f28411c = activity;
        this.f28412d = str;
        this.f28413e = str2;
    }

    @Override // pc.l
    public final Object invoke(Object obj) {
        String strE = h0.E((String) obj);
        o oVar = this.f28409a;
        oVar.f28432e = strE;
        h.a(this.f28411c, this.f28412d, this.f28413e, this.f28410b, oVar);
        return cc.r.f5602a;
    }
}
