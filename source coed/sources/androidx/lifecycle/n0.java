package androidx.lifecycle;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class n0 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t f2974a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Handler f2975b = new Handler();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public a f2976c;

    public static final class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final t f2977a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final k.a f2978b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f2979c;

        public a(t tVar, k.a aVar) {
            this.f2977a = tVar;
            this.f2978b = aVar;
        }

        @Override // java.lang.Runnable
        public final void run() {
            if (this.f2979c) {
                return;
            }
            this.f2977a.f(this.f2978b);
            this.f2979c = true;
        }
    }

    public n0(LifecycleService lifecycleService) {
        this.f2974a = new t(lifecycleService);
    }

    public final void a(k.a aVar) {
        a aVar2 = this.f2976c;
        if (aVar2 != null) {
            aVar2.run();
        }
        a aVar3 = new a(this.f2974a, aVar);
        this.f2976c = aVar3;
        this.f2975b.postAtFrontOfQueue(aVar3);
    }
}
