package d7;

import android.os.Handler;
import android.os.Message;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class e0 implements k {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ArrayList f21483b = new ArrayList(50);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Handler f21484a;

    public static final class a implements k.a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Message f21485a;

        public final void a() {
            this.f21485a = null;
            ArrayList arrayList = e0.f21483b;
            synchronized (arrayList) {
                try {
                    if (arrayList.size() < 50) {
                        arrayList.add(this);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }

        public final void b() {
            Message message = this.f21485a;
            message.getClass();
            message.sendToTarget();
            a();
        }
    }

    public e0(Handler handler) {
        this.f21484a = handler;
    }

    public static a l() {
        a aVar;
        ArrayList arrayList = f21483b;
        synchronized (arrayList) {
            try {
                aVar = arrayList.isEmpty() ? new a() : (a) arrayList.remove(arrayList.size() - 1);
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aVar;
    }

    @Override // d7.k
    public final boolean a() {
        return this.f21484a.hasMessages(0);
    }

    @Override // d7.k
    public final a b(int i10) {
        a aVarL = l();
        aVarL.f21485a = this.f21484a.obtainMessage(i10);
        return aVarL;
    }

    @Override // d7.k
    public final void c() {
        this.f21484a.removeCallbacksAndMessages(null);
    }

    @Override // d7.k
    public final a d(int i10, Object obj) {
        a aVarL = l();
        aVarL.f21485a = this.f21484a.obtainMessage(i10, obj);
        return aVarL;
    }

    @Override // d7.k
    public final a e(int i10, int i11, int i12) {
        a aVarL = l();
        aVarL.f21485a = this.f21484a.obtainMessage(i10, i11, i12);
        return aVarL;
    }

    @Override // d7.k
    public final a f(int i10, Object obj) {
        a aVarL = l();
        aVarL.f21485a = this.f21484a.obtainMessage(20, 0, i10, obj);
        return aVarL;
    }

    @Override // d7.k
    public final boolean g(k.a aVar) {
        a aVar2 = (a) aVar;
        Message message = aVar2.f21485a;
        message.getClass();
        boolean zSendMessageAtFrontOfQueue = this.f21484a.sendMessageAtFrontOfQueue(message);
        aVar2.a();
        return zSendMessageAtFrontOfQueue;
    }

    @Override // d7.k
    public final void h() {
        this.f21484a.removeMessages(2);
    }

    @Override // d7.k
    public final boolean i(Runnable runnable) {
        return this.f21484a.post(runnable);
    }

    @Override // d7.k
    public final boolean j(long j) {
        return this.f21484a.sendEmptyMessageAtTime(2, j);
    }

    @Override // d7.k
    public final boolean k(int i10) {
        return this.f21484a.sendEmptyMessage(i10);
    }
}
