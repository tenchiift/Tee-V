package yh;

import androidx.appcompat.widget.x0;
import cc.r;
import com.applovin.impl.ma;
import com.huawei.hms.framework.common.ContainerUtils;
import dc.s;
import dc.v;
import java.io.IOException;
import java.util.Map;
import mf.e;
import mf.p;
import tf.d;
import tf.h;
import xh.c;
import ze.g;
import ze.i;

/* JADX INFO: loaded from: classes4.dex */
public final class b implements c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public boolean f37221a;

    @Override // xh.c
    public final void a(String str) {
        try {
            qf.b bVar = i.f37622e;
            if (bVar == null) {
                bVar = null;
            }
            bVar.g(str);
        } catch (Exception unused) {
        }
    }

    @Override // xh.c
    public final void b(studio.scillarium.ottnavigator.b bVar) {
    }

    @Override // xh.c
    public final void c(String str, Map<String, String> map) {
        if (this.f37221a) {
            p.a(str + " (" + map + ")");
        }
    }

    /* JADX WARN: Code duplicated, block: B:35:0x0093  */
    @Override // xh.c
    public final void d(Throwable th2, Map<String, String> map) throws IOException {
        boolean z10;
        if (this.f37221a) {
            if (!map.isEmpty()) {
                for (Map.Entry<String, String> entry : map.entrySet()) {
                    p.a("prelog: " + entry.getKey() + ContainerUtils.KEY_VALUE_DELIMITER + entry.getValue());
                }
            }
            if (i.f37619b) {
                tf.c cVar = tf.c.f34435a;
                return;
            }
            try {
                e eVar = p.f28347b;
                if (eVar == null) {
                    throw new IllegalStateException("Required value was null.");
                }
                if (i.f37619b) {
                    tf.c cVar2 = tf.c.f34435a;
                    return;
                }
                qf.b bVar = eVar.f28295b;
                synchronized (bVar.f31782b) {
                    bVar.b();
                    qf.a aVar = bVar.f31790k;
                    if (aVar == null) {
                        aVar = null;
                    }
                    g gVar = aVar.f31774g;
                    r rVar = r.f5602a;
                }
                d dVar = uf.a.f34782a;
                if (dVar == null) {
                    throw new IllegalStateException("Tracer settings are not initialized.");
                }
                if (androidx.appcompat.widget.i.a(dVar, "system.shutdown.until.ts")) {
                    z10 = true;
                } else {
                    if (androidx.appcompat.widget.i.a(dVar, "system.CRASH_REPORT.shutdown.until.ts")) {
                        z10 = true;
                    } else {
                        z10 = false;
                    }
                }
                if (z10) {
                    tf.c cVar3 = tf.c.f34435a;
                    return;
                }
                int iIncrementAndGet = eVar.f28300g.incrementAndGet();
                if (iIncrementAndGet > 8) {
                    tf.c cVar4 = tf.c.f34435a;
                    if (iIncrementAndGet - 8 == 1) {
                        h.a(new x0(eVar, 6));
                        return;
                    }
                    return;
                }
                mf.c cVarB = eVar.f28294a.b(2, th2, eVar.f28295b.c(), eVar.f28296c.c(), v.f21756a, s.x0(eVar.f28297d.f28321h));
                if (cVarB != null) {
                    h.b(new ma(3, eVar, cVarB));
                }
            } catch (IllegalStateException unused) {
            }
        }
    }

    @Override // xh.c
    public final void setEnabled(boolean z10) {
        this.f37221a = z10;
    }
}
