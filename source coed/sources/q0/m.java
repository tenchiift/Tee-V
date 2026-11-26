package q0;

import android.os.Handler;

/* JADX INFO: loaded from: classes.dex */
public final class m implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public f f31125a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public g f31126b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Handler f31127c;

    public class a implements Runnable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ g f31128a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ Object f31129b;

        public a(g gVar, Object obj) {
            this.f31128a = gVar;
            this.f31129b = obj;
        }

        @Override // java.lang.Runnable
        public final void run() {
            this.f31128a.accept(this.f31129b);
        }
    }

    @Override // java.lang.Runnable
    public final void run() {
        Object objCall;
        try {
            objCall = this.f31125a.call();
        } catch (Exception unused) {
            objCall = null;
        }
        this.f31127c.post(new a(this.f31126b, objCall));
    }
}
