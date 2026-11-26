package qf;

import ag.h0;
import android.content.Context;
import android.net.Uri;
import android.os.Build;
import cc.r;
import cd.f;
import com.huawei.openalliance.ad.constant.av;
import dc.b0;
import dc.s;
import dc.u;
import java.io.File;
import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.ArrayList;
import java.util.Collection;
import java.util.Collections;
import java.util.Date;
import java.util.Iterator;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.concurrent.atomic.AtomicReference;
import kotlin.jvm.internal.l;
import kotlin.jvm.internal.m;
import tf.d;
import xc.o;
import ze.g;
import ze.h;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f31781a;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public volatile boolean f31784d;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public h f31786f;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public h f31788h;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public volatile qf.a f31790k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public volatile qf.a f31791l;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Object f31782b = new Object();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final d f31783c = new d(new a());

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final long f31785e = System.currentTimeMillis();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public long f31787g = Long.MIN_VALUE;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f31789i = Long.MIN_VALUE;
    public List<qf.a> j = u.f21755a;

    public static final class a extends m implements pc.a<File> {
        public a() {
            super(0);
        }

        @Override // pc.a
        public final Object invoke() throws IOException {
            String str;
            Context context = b.this.f31781a;
            String strA = jf.a.a();
            if (strA.equals(context.getPackageName())) {
                str = "tracer";
            } else {
                str = "tracer-" + Uri.encode(strA.replace(':', '-'));
            }
            File file = new File(context.getCacheDir(), str);
            gf.a.b(file);
            return nc.d.B(file, "session.data");
        }
    }

    public b(Context context) {
        this.f31781a = context;
    }

    public static void d(b bVar, boolean z10, int i10) {
        g gVar;
        qf.a.EnumC0319a enumC0319a = qf.a.EnumC0319a.f31777b;
        qf.a aVar = null;
        if ((i10 & 1) != 0) {
            qf.a aVar2 = bVar.f31790k;
            if (aVar2 == null) {
                aVar2 = null;
            }
            enumC0319a = aVar2.f31773f;
        }
        if ((i10 & 2) != 0) {
            qf.a aVar3 = bVar.f31790k;
            if (aVar3 == null) {
                aVar3 = null;
            }
            z10 = aVar3.f31775h;
        }
        if ((i10 & 4) != 0) {
            qf.a aVar4 = bVar.f31790k;
            if (aVar4 == null) {
                aVar4 = null;
            }
            gVar = aVar4.f31774g;
        } else {
            gVar = null;
        }
        synchronized (bVar.f31782b) {
            bVar.b();
            qf.a aVar5 = bVar.f31790k;
            if (aVar5 == null) {
                aVar5 = null;
            }
            bVar.f31790k = qf.a.a(aVar5, enumC0319a, gVar, z10, 31);
            List listX = s.X(1, bVar.j);
            qf.a aVar6 = bVar.f31790k;
            if (aVar6 != null) {
                aVar = aVar6;
            }
            ArrayList arrayListM0 = s.m0(listX, aVar);
            bVar.j = arrayListM0;
            f.b(bVar.f31783c, arrayListM0);
            bVar.f31783c.b();
            r rVar = r.f5602a;
        }
    }

    public final void a() {
        synchronized (this.f31782b) {
            b();
            this.f31789i = this.f31785e;
            this.j = Collections.singletonList(s.i0(this.j));
            this.f31783c.a(Long.valueOf(this.f31789i), "session_state_upload_ts");
            f.b(this.f31783c, this.j);
            this.f31783c.b();
            r rVar = r.f5602a;
        }
    }

    public final void b() {
        h hVarM;
        if (this.f31784d) {
            return;
        }
        synchronized (this.f31782b) {
            try {
                if (!this.f31784d) {
                    Long l10 = (Long) ((Map) ((AtomicReference) this.f31783c.f34437b.getValue()).get()).get("session_start_ts");
                    this.f31787g = l10 != null ? l10.longValue() : Long.MIN_VALUE;
                    String str = (String) ((Map) ((AtomicReference) this.f31783c.f34437b.getValue()).get()).get("session_system_state");
                    h hVar = null;
                    if (str == null) {
                        hVarM = null;
                    } else {
                        try {
                            hVarM = f.m(str);
                        } catch (Exception unused) {
                            hVarM = null;
                        }
                    }
                    this.f31788h = hVarM;
                    h hVarC = ah.a.c(this.f31781a);
                    h hVar2 = this.f31788h;
                    Map<String, String> map = hVar2 != null ? hVar2.f37616m : null;
                    if (map != null) {
                        hVarC = h.a(hVarC, false, b0.i(map, hVarC.f37616m), 12287);
                    }
                    this.f31786f = hVarC;
                    Long l11 = (Long) ((Map) ((AtomicReference) this.f31783c.f34437b.getValue()).get()).get("session_state_upload_ts");
                    this.f31789i = l11 != null ? l11.longValue() : Long.MIN_VALUE;
                    d dVar = this.f31783c;
                    Collection collectionP = u.f21755a;
                    String str2 = (String) ((Map) ((AtomicReference) dVar.f34437b.getValue()).get()).get("session_states");
                    if (str2 != null) {
                        try {
                            collectionP = h0.p(str2);
                        } catch (Exception unused2) {
                        }
                    }
                    Collection collection = collectionP;
                    h hVar3 = this.f31786f;
                    if (hVar3 == null) {
                        hVar3 = null;
                    }
                    List<qf.a> listT0 = s.t0(50, s.m0(collection, new qf.a(hVar3.f37606b, hVar3.f37605a, hVar3.f37608d, hVar3.f37610f, hVar3.f37616m.get("processName"), qf.a.EnumC0319a.f31776a, null, hVar3.f37614k)));
                    this.j = listT0;
                    int size = listT0.size();
                    this.f31790k = (qf.a) s.i0(this.j);
                    this.f31791l = size > 1 ? this.j.get(size - 2) : null;
                    this.f31783c.a(Long.valueOf(this.f31785e), "session_start_ts");
                    d dVar2 = this.f31783c;
                    h hVar4 = this.f31786f;
                    if (hVar4 != null) {
                        hVar = hVar4;
                    }
                    dVar2.a(f.t(hVar).toString(), "session_system_state");
                    f.b(this.f31783c, this.j);
                    this.f31783c.b();
                    this.f31784d = true;
                }
                r rVar = r.f5602a;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }

    public final h c() {
        String string;
        Map mapSingletonMap;
        b();
        h hVar = this.f31786f;
        if (hVar == null) {
            hVar = null;
        }
        hVar.getClass();
        Date date = new Date();
        if (Build.VERSION.SDK_INT >= 24) {
            string = new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssXXX", Locale.US).format(date);
        } else {
            StringBuilder sb2 = new StringBuilder(new SimpleDateFormat("yyyy-MM-dd'T'HH:mm:ssZ", Locale.US).format(date));
            sb2.insert(sb2.length() - 2, ':');
            string = sb2.toString();
        }
        Map<String, String> map = hVar.f37616m;
        if (map.isEmpty()) {
            mapSingletonMap = Collections.singletonMap("date", string);
        } else {
            LinkedHashMap linkedHashMap = new LinkedHashMap(map);
            linkedHashMap.put("date", string);
            mapSingletonMap = linkedHashMap;
        }
        return h.a(hVar, false, mapSingletonMap, 12287);
    }

    public final void e(boolean z10) {
        synchronized (this.f31782b) {
            b();
            h hVar = this.f31786f;
            if ((hVar == null ? null : hVar).f37614k == z10) {
                return;
            }
            if (hVar == null) {
                hVar = null;
            }
            h hVarA = h.a(hVar, z10, null, 15359);
            this.f31786f = hVarA;
            this.f31783c.a(f.t(hVarA).toString(), "session_system_state");
            d(this, z10, 5);
            r rVar = r.f5602a;
        }
    }

    public final void f(qf.a.EnumC0319a enumC0319a) {
        b();
        qf.a aVar = this.f31791l;
        if (aVar != null) {
            synchronized (this.f31782b) {
                b();
                qf.a aVarA = qf.a.a(aVar, enumC0319a, null, false, 223);
                this.f31791l = aVarA;
                if (this.j.size() <= 1) {
                    return;
                }
                ArrayList arrayListM0 = s.m0(s.m0(s.X(2, this.j), aVarA), s.i0(this.j));
                this.j = arrayListM0;
                f.b(this.f31783c, arrayListM0);
                this.f31783c.b();
                r rVar = r.f5602a;
            }
        }
    }

    public final void g(String str) {
        boolean z10;
        Map mapSingletonMap = Collections.singletonMap(av.f13213q, str);
        synchronized (this.f31782b) {
            try {
                b();
                h hVar = this.f31786f;
                h hVar2 = null;
                if (hVar == null) {
                    hVar = null;
                }
                LinkedHashMap linkedHashMap = new LinkedHashMap(hVar.f37616m);
                Iterator it = mapSingletonMap.entrySet().iterator();
                loop0: while (true) {
                    z10 = false;
                    while (true) {
                        if (!it.hasNext()) {
                            break loop0;
                        }
                        Map.Entry entry = (Map.Entry) it.next();
                        String str2 = (String) entry.getKey();
                        String str3 = (String) entry.getValue();
                        String strR0 = o.r0(32, str2);
                        String strR1 = str3 != null ? o.r0(64, str3) : null;
                        if (l.a(linkedHashMap.get(strR0), strR1)) {
                            break;
                        }
                        if (strR1 != null) {
                            linkedHashMap.put(strR0, strR1);
                        } else {
                            linkedHashMap.remove(strR0);
                        }
                        z10 = true;
                    }
                }
                if (z10) {
                    h hVar3 = this.f31786f;
                    if (hVar3 != null) {
                        hVar2 = hVar3;
                    }
                    h hVarA = h.a(hVar2, false, linkedHashMap, 12287);
                    this.f31786f = hVarA;
                    this.f31783c.a(f.t(hVarA).toString(), "session_system_state");
                    this.f31783c.b();
                    r rVar = r.f5602a;
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
