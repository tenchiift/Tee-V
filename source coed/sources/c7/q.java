package c7;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class q implements i.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f5473a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final r.a f5474b;

    public q(Context context, r.a aVar) {
        this.f5473a = context.getApplicationContext();
        this.f5474b = aVar;
    }

    @Override // c7.i.a
    public final i a() {
        return new p(this.f5473a, this.f5474b.a());
    }
}
