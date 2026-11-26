package fa;

import java.util.concurrent.CountDownLatch;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    public static class a<TResult> implements ea.b, ea.c<TResult> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final CountDownLatch f22805a = new CountDownLatch(1);

        @Override // ea.b
        public final void onFailure(Exception exc) {
            this.f22805a.countDown();
        }

        @Override // ea.c
        public final void onSuccess(TResult tresult) {
            this.f22805a.countDown();
        }
    }
}
