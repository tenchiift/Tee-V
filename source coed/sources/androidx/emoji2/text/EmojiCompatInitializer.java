package androidx.emoji2.text;

import android.content.Context;
import android.os.Build;
import android.os.Handler;
import android.os.Looper;
import android.os.Trace;
import androidx.lifecycle.ProcessLifecycleInitializer;
import androidx.lifecycle.k;
import androidx.lifecycle.r;
import com.applovin.impl.sdk.c0;
import java.lang.reflect.Method;
import java.util.Collections;
import java.util.HashSet;
import java.util.List;
import java.util.concurrent.LinkedBlockingDeque;
import java.util.concurrent.ThreadPoolExecutor;
import java.util.concurrent.TimeUnit;
import p0.j;

/* JADX INFO: loaded from: classes.dex */
public class EmojiCompatInitializer implements b2.b<Boolean> {

    public class a implements androidx.lifecycle.d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ k f2644a;

        public a(EmojiCompatInitializer emojiCompatInitializer, k kVar) {
            this.f2644a = kVar;
        }

        @Override // androidx.lifecycle.d
        public final /* synthetic */ void b() {
        }

        @Override // androidx.lifecycle.d
        public final /* synthetic */ void c() {
        }

        @Override // androidx.lifecycle.d
        public final void i() {
            (Build.VERSION.SDK_INT >= 28 ? e1.b.a(Looper.getMainLooper()) : new Handler(Looper.getMainLooper())).postDelayed(new d(), 500L);
            this.f2644a.c(this);
        }

        @Override // androidx.lifecycle.d
        public final /* synthetic */ void onStart() {
        }
    }

    public static class b extends androidx.emoji2.text.d.c {
    }

    public static class c implements androidx.emoji2.text.d.h {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f2645a;

        public c(Context context) {
            this.f2645a = context.getApplicationContext();
        }

        @Override // androidx.emoji2.text.d.h
        public final void a(androidx.emoji2.text.d.i iVar) {
            ThreadPoolExecutor threadPoolExecutor = new ThreadPoolExecutor(0, 1, 15L, TimeUnit.SECONDS, new LinkedBlockingDeque(), new e1.a("EmojiCompatInitializer"));
            threadPoolExecutor.allowCoreThreadTimeOut(true);
            threadPoolExecutor.execute(new c0(this, iVar, threadPoolExecutor, 4));
        }
    }

    public static class d implements Runnable {
        @Override // java.lang.Runnable
        public final void run() {
            try {
                Method method = j.f30765b;
                Trace.beginSection("EmojiCompat.EmojiCompatInitializer.run");
                if (androidx.emoji2.text.d.f2649k != null) {
                    androidx.emoji2.text.d.a().c();
                }
            } finally {
                Method method2 = j.f30765b;
                Trace.endSection();
            }
        }
    }

    public final void a(Context context) {
        Object objB;
        b2.a aVarC = b2.a.c(context);
        aVarC.getClass();
        synchronized (b2.a.f4404e) {
            try {
                objB = aVarC.f4405a.get(ProcessLifecycleInitializer.class);
                if (objB == null) {
                    objB = aVarC.b(ProcessLifecycleInitializer.class, new HashSet());
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        k lifecycle = ((r) objB).getLifecycle();
        lifecycle.a(new a(this, lifecycle));
    }

    @Override // b2.b
    public final Object create(Context context) {
        b bVar = new b(new c(context));
        bVar.f2663b = 1;
        if (androidx.emoji2.text.d.f2649k == null) {
            synchronized (androidx.emoji2.text.d.j) {
                try {
                    if (androidx.emoji2.text.d.f2649k == null) {
                        androidx.emoji2.text.d.f2649k = new androidx.emoji2.text.d(bVar);
                    }
                } catch (Throwable th2) {
                    throw th2;
                }
            }
        }
        a(context);
        return Boolean.TRUE;
    }

    @Override // b2.b
    public final List<Class<? extends b2.b<?>>> dependencies() {
        return Collections.singletonList(ProcessLifecycleInitializer.class);
    }
}
