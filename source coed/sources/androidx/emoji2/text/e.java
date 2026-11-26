package androidx.emoji2.text;

import java.util.concurrent.ThreadPoolExecutor;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d.i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ d.i f2667a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ ThreadPoolExecutor f2668b;

    public e(d.i iVar, ThreadPoolExecutor threadPoolExecutor) {
        this.f2667a = iVar;
        this.f2668b = threadPoolExecutor;
    }

    @Override // androidx.emoji2.text.d.i
    public final void a(Throwable th2) {
        ThreadPoolExecutor threadPoolExecutor = this.f2668b;
        try {
            this.f2667a.a(th2);
        } finally {
            threadPoolExecutor.shutdown();
        }
    }

    @Override // androidx.emoji2.text.d.i
    public final void b(h hVar) {
        ThreadPoolExecutor threadPoolExecutor = this.f2668b;
        try {
            this.f2667a.b(hVar);
        } finally {
            threadPoolExecutor.shutdown();
        }
    }
}
