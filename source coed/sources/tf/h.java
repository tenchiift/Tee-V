package tf;

import cc.n;
import java.util.concurrent.Executor;
import java.util.concurrent.Executors;
import java.util.concurrent.ThreadFactory;
import java.util.concurrent.atomic.AtomicInteger;
import kotlin.jvm.internal.m;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final n f34439a = new n(b.f34442a);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final n f34440b = new n(a.f34441a);

    public static final class a extends m implements pc.a<Executor> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final a f34441a = new a(0);

        @Override // pc.a
        public final Object invoke() {
            ze.i iVar = ze.i.f37618a;
            Object obj = ze.i.c().get(ze.b.f37592a);
            if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
                new ze.a.C0406a().a();
            }
            return Executors.newSingleThreadExecutor(new g());
        }
    }

    public static final class b extends m implements pc.a<Executor> {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final b f34442a = new b(0);

        @Override // pc.a
        public final Object invoke() {
            ze.i iVar = ze.i.f37618a;
            Object obj = ze.i.c().get(ze.b.f37592a);
            if ((obj instanceof ze.a ? (ze.a) obj : null) == null) {
                new ze.a.C0406a().a();
            }
            final AtomicInteger atomicInteger = new AtomicInteger(0);
            return Executors.newCachedThreadPool(new ThreadFactory() { // from class: tf.i
                @Override // java.util.concurrent.ThreadFactory
                public final Thread newThread(Runnable runnable) {
                    return new Thread(runnable, "tracer-io-" + atomicInteger.getAndIncrement());
                }
            });
        }
    }

    public static void a(Runnable runnable) {
        ((Executor) f34440b.getValue()).execute(runnable);
    }

    public static void b(Runnable runnable) {
        ((Executor) f34439a.getValue()).execute(runnable);
    }
}
