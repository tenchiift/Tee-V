package ah;

import android.app.Activity;

/* JADX INFO: loaded from: classes4.dex */
public final /* synthetic */ class w3 implements pc.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f1075a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Activity f1076b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ pc.a f1077c;

    public /* synthetic */ w3(int i10, Activity activity, pc.a aVar) {
        this.f1075a = i10;
        this.f1076b = activity;
        this.f1077c = aVar;
    }

    @Override // pc.a
    public final Object invoke() throws Throwable {
        switch (this.f1075a) {
            case 0:
                x3.g(1, this.f1076b, this.f1077c);
                break;
            default:
                sh.f2.b(12, this.f1076b, this.f1077c);
                break;
        }
        return cc.r.f5602a;
    }
}
