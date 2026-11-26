package ah;

import androidx.fragment.app.FragmentActivity;
import java.util.concurrent.CopyOnWriteArrayList;

/* JADX INFO: loaded from: classes4.dex */
public final class l3 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ dg.a f882a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ FragmentActivity f883b;

    public l3(dg.a aVar, FragmentActivity fragmentActivity) {
        this.f882a = aVar;
        this.f883b = fragmentActivity;
    }

    @Override // java.lang.Runnable
    public final void run() {
        try {
            CopyOnWriteArrayList<dg.a> copyOnWriteArrayList = b3.f659a;
            b3.i(this.f882a, new j3(this.f883b, 0));
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
    }
}
