package nh;

import ag.g0;
import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final class t implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ ng.e f29184a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ String f29185b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Activity f29186c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final /* synthetic */ String f29187d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final /* synthetic */ boolean f29188e;

    public t(ng.e eVar, String str, Activity activity, String str2, boolean z10) {
        this.f29184a = eVar;
        this.f29185b = str;
        this.f29186c = activity;
        this.f29187d = str2;
        this.f29188e = z10;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            String strA = this.f29184a.a("ext");
            Activity activity = this.f29186c;
            String str = this.f29185b;
            if (strA != null && str != null) {
                fh.b.b(str, strA, activity);
                return;
            }
            og.l.i iVar = new og.l.i(activity, false);
            iVar.a(str);
            iVar.f30060d = this.f29187d;
            cc.n nVar = og.l.f30053a;
            og.l.a(iVar, !this.f29188e ? 1 : 0);
        } catch (Exception e10) {
            g0.b(e10, null);
        }
    }
}
