package t3;

import android.content.Context;
import java.util.ArrayDeque;
import java.util.concurrent.LinkedBlockingQueue;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f34106a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f34107b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f34108c;

    public h() {
        this.f34107b = new ArrayDeque();
        this.f34108c = null;
        this.f34106a = new ThreadPoolExecutor(1, 1, 1L, TimeUnit.SECONDS, new LinkedBlockingQueue());
    }

    public h(Context context, a4.a aVar, a4.a aVar2) {
        this.f34106a = context;
        this.f34107b = aVar;
        this.f34108c = aVar2;
    }

    public void a() {
        va.b bVar = (va.b) ((ArrayDeque) this.f34107b).poll();
        this.f34108c = bVar;
        if (bVar != null) {
            bVar.executeOnExecutor((ThreadPoolExecutor) this.f34106a, new Object[0]);
        }
    }
}
