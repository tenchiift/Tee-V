package wb;

import com.applovin.impl.sdk.b0;
import java.util.concurrent.Executor;

/* JADX INFO: loaded from: classes3.dex */
public final class p implements Executor {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public b0 f36226a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public b0 f36227b;

    public final synchronized void a() {
        b0 b0Var = this.f36227b;
        this.f36226a = b0Var;
        this.f36227b = null;
        if (b0Var != null) {
            n.a().execute(this.f36226a);
        }
    }

    @Override // java.util.concurrent.Executor
    public final synchronized void execute(Runnable runnable) {
        try {
            if (this.f36226a == null) {
                this.f36226a = new b0(4, this, runnable);
                n.a().execute(this.f36226a);
            } else if (this.f36227b == null) {
                this.f36227b = new b0(4, this, runnable);
            }
        } catch (Throwable th2) {
            throw th2;
        }
    }
}
