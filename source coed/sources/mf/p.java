package mf;

import com.applovin.impl.ga;
import java.util.Arrays;
import java.util.concurrent.ConcurrentLinkedQueue;

/* JADX INFO: loaded from: classes.dex */
public final class p {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final p f28346a = new p();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static e f28347b;

    public static final void a(String str) {
        if (ze.i.f37619b) {
            return;
        }
        try {
            e eVar = f28347b;
            if (eVar == null) {
                throw new IllegalStateException("Required value was null.");
            }
            l lVar = eVar.f28297d;
            ConcurrentLinkedQueue<k> concurrentLinkedQueue = lVar.f28321h;
            long jCurrentTimeMillis = System.currentTimeMillis() - lVar.f28322i;
            byte[] bytes = str.getBytes(xc.a.f36811b);
            int i10 = 65506;
            if (bytes.length > 65506) {
                if ((bytes[65506] & 192) == 128) {
                    do {
                        i10--;
                        if (i10 < 0) {
                            break;
                        }
                    } while ((bytes[i10] & 192) == 128);
                }
                a8.d.h(i10, bytes.length);
                bytes = Arrays.copyOfRange(bytes, 0, i10);
            }
            k kVar = new k(jCurrentTimeMillis, bytes);
            concurrentLinkedQueue.add(kVar);
            lVar.f28320g += kVar.f28313c;
            while (lVar.f28320g > 65536) {
                k kVarPoll = concurrentLinkedQueue.poll();
                if (kVarPoll != null) {
                    lVar.f28320g -= kVarPoll.f28313c;
                } else {
                    lVar.f28320g = 0;
                }
            }
            tf.h.a(new ga(lVar, str, kVar));
        } catch (IllegalStateException unused) {
        }
    }
}
