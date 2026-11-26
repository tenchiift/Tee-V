package fa;

import ha.l;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f22792a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f22793b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final /* synthetic */ Object f22794c;

    public /* synthetic */ d(int i10, Object obj, Object obj2) {
        this.f22792a = i10;
        this.f22794c = obj;
        this.f22793b = obj2;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f22792a) {
            case 0:
                synchronized (((e) this.f22794c).f22797c) {
                    ((e) this.f22794c).f22795a.onSuccess(((f) this.f22793b).b());
                    break;
                }
                return;
            default:
                ((l) this.f22794c).f(Arrays.asList((String) this.f22793b));
                return;
        }
    }
}
