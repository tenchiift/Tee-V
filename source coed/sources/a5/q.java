package a5;

import com.huawei.hms.framework.common.NetworkUtil;
import java.util.PriorityQueue;

/* JADX INFO: loaded from: classes.dex */
public final class q {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final q f400d = new q();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Object f401a = new Object();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final PriorityQueue<Integer> f402b = new PriorityQueue<>();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f403c = NetworkUtil.UNAVAILABLE;

    public final void a() {
        synchronized (this.f401a) {
            this.f402b.remove(0);
            this.f403c = this.f402b.isEmpty() ? NetworkUtil.UNAVAILABLE : this.f402b.peek().intValue();
            this.f401a.notifyAll();
        }
    }
}
