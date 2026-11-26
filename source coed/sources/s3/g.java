package s3;

import java.util.concurrent.Executor;
import java.util.concurrent.Executors;

/* JADX INFO: loaded from: classes.dex */
public final class g implements u3.b<Executor> {

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final g f32396a = new g();
    }

    @Override // bc.a
    public final Object get() {
        return new h(Executors.newSingleThreadExecutor());
    }
}
