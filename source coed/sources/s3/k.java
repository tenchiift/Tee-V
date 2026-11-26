package s3;

import android.content.Context;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static volatile d f32402e;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final a4.a f32403a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a4.a f32404b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final w3.d f32405c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final x3.j f32406d;

    public k(a4.a aVar, a4.a aVar2, w3.d dVar, x3.j jVar, x3.l lVar) {
        this.f32403a = aVar;
        this.f32404b = aVar2;
        this.f32405c = dVar;
        this.f32406d = jVar;
        lVar.f36662a.execute(new qd.b(lVar));
    }

    public static k a() {
        d dVar = f32402e;
        if (dVar != null) {
            return (k) dVar.f32392e.get();
        }
        throw new IllegalStateException("Not initialized!");
    }

    public static void b(Context context) {
        if (f32402e == null) {
            synchronized (k.class) {
                try {
                    if (f32402e == null) {
                        d.a aVar = new d.a();
                        context.getClass();
                        aVar.f32393a = context;
                        f32402e = aVar.a();
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
    }
}
