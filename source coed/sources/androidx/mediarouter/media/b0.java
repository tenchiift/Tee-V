package androidx.mediarouter.media;

import android.os.Build;
import android.os.SystemClock;
import com.applovin.impl.m2;
import com.applovin.impl.n4;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class b0 implements Runnable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f3394a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final /* synthetic */ Object f3395b;

    public /* synthetic */ b0(Object obj, int i10) {
        this.f3394a = i10;
        this.f3395b = obj;
    }

    @Override // java.lang.Runnable
    public final void run() {
        switch (this.f3394a) {
            case 0:
                ((w.e) this.f3395b).b();
                return;
            case 1:
                m2.a((com.applovin.impl.sdk.l) this.f3395b);
                return;
            case 2:
                ((n4) this.f3395b).o();
                return;
            case 3:
                ((com.applovin.impl.sdk.m) this.f3395b).V();
                return;
            case 4:
                d1.a aVar = d1.a.this;
                long jUptimeMillis = SystemClock.uptimeMillis();
                ArrayList<d1.a.b> arrayList = aVar.f21250b;
                long jUptimeMillis2 = SystemClock.uptimeMillis();
                for (int i10 = 0; i10 < arrayList.size(); i10++) {
                    d1.a.b bVar = arrayList.get(i10);
                    if (bVar != null) {
                        v.g<d1.a.b, Long> gVar = aVar.f21249a;
                        Long l10 = (Long) gVar.get(bVar);
                        if (l10 == null) {
                            bVar.a(jUptimeMillis);
                        } else if (l10.longValue() < jUptimeMillis2) {
                            gVar.remove(bVar);
                            bVar.a(jUptimeMillis);
                        }
                    }
                }
                if (aVar.f21254f) {
                    for (int size = arrayList.size() - 1; size >= 0; size--) {
                        if (arrayList.get(size) == null) {
                            arrayList.remove(size);
                        }
                    }
                    if (arrayList.size() == 0 && Build.VERSION.SDK_INT >= 33) {
                        aVar.f21256h.a();
                    }
                    aVar.f21254f = false;
                }
                if (arrayList.size() > 0) {
                    aVar.f21253e.f21260a.postFrameCallback(new d1.c(aVar.f21252d));
                    return;
                }
                return;
            case 5:
                com.google.android.exoplayer2.source.rtsp.f.a((com.google.android.exoplayer2.source.rtsp.f) this.f3395b);
                return;
            default:
                wb.m mVar = (wb.m) this.f3395b;
                synchronized (mVar) {
                    try {
                        synchronized (mVar.f36204g) {
                            mVar.f36205h = true;
                            mVar.f36204g.notify();
                            break;
                        }
                        System.nanoTime();
                        if (!wb.o.i(mVar) && mVar.f36219x == 0) {
                            wb.o.h(mVar);
                        }
                        if (mVar.f36206i == null) {
                            mVar.f36206i = new wb.l(wb.m.B);
                        }
                        if (mVar.f36202e == 0) {
                            mVar.f36202e = 12;
                        }
                        if (mVar.f36209m) {
                            wb.o.o(mVar);
                            d7.j.i(mVar, "rewrite data");
                        }
                    } catch (Throwable th2) {
                        throw th2;
                    }
                }
                return;
        }
    }
}
