package mf;

import android.os.ConditionVariable;
import android.os.Looper;
import com.applovin.impl.mediation.x;
import com.unity3d.services.core.di.ServiceProvider;
import dc.s;
import java.io.IOException;
import java.util.concurrent.CountDownLatch;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes.dex */
public final class r implements Thread.UncaughtExceptionHandler {
    /* JADX WARN: Code duplicated, block: B:19:0x0045  */
    @Override // java.lang.Thread.UncaughtExceptionHandler
    public final void uncaughtException(Thread thread, Throwable th2) throws IOException {
        boolean z10;
        if (ze.i.f37619b) {
            tf.c cVar = tf.c.f34435a;
            return;
        }
        try {
            e eVar = p.f28347b;
            if (eVar == null) {
                throw new IllegalStateException("Required value was null.");
            }
            if (ze.i.f37619b) {
                tf.c cVar2 = tf.c.f34435a;
                return;
            }
            qf.b bVar = eVar.f28295b;
            bVar.getClass();
            qf.b.d(bVar, false, 6);
            tf.d dVar = uf.a.f34782a;
            if (dVar == null) {
                throw new IllegalStateException("Tracer settings are not initialized.");
            }
            if (!androidx.appcompat.widget.i.a(dVar, "system.shutdown.until.ts")) {
                StringBuilder sb2 = new StringBuilder("system.");
                sb2.append("CRASH_REPORT");
                sb2.append(".shutdown.until.ts");
                z10 = androidx.appcompat.widget.i.a(dVar, sb2.toString());
            }
            if (z10) {
                tf.c cVar3 = tf.c.f34435a;
                return;
            }
            c cVarB = eVar.f28294a.b(1, th2, eVar.f28295b.c(), eVar.f28296c.c(), Thread.getAllStackTraces(), s.x0(eVar.f28297d.f28321h));
            if (cVarB != null) {
                CountDownLatch countDownLatch = new CountDownLatch(1);
                tf.h.b(new x(eVar, cVarB, countDownLatch, 1));
                long j = kotlin.jvm.internal.l.a(Looper.myLooper(), Looper.getMainLooper()) ? ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT : 100000000L;
                try {
                    ConditionVariable conditionVariable = eVar.f28298e.f28337a;
                    if (conditionVariable != null) {
                        conditionVariable.block(j);
                    }
                } catch (Exception unused) {
                }
                if (countDownLatch.await(j, TimeUnit.MILLISECONDS)) {
                    tf.c cVar4 = tf.c.f34435a;
                } else {
                    tf.c cVar5 = tf.c.f34435a;
                }
            }
        } catch (IllegalStateException unused2) {
        }
    }
}
