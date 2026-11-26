package com.google.android.exoplayer2.source.rtsp;

import android.net.Uri;
import android.os.Handler;
import android.util.SparseArray;
import c5.c1;
import com.applovin.impl.sdk.b0;
import com.huawei.openalliance.ad.ppskit.ne;
import d7.j0;
import java.io.Closeable;
import java.io.IOException;
import java.net.Socket;
import java.util.ArrayDeque;
import java.util.HashMap;
import java.util.Locale;
import java.util.Map;
import java.util.regex.Pattern;
import javax.net.SocketFactory;
import q9.l0;
import q9.m0;
import q9.p;
import q9.s;
import q9.t;
import q9.v;
import q9.w;

/* JADX INFO: loaded from: classes.dex */
public final class d implements Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final f.a f9853a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f.a f9854b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final Uri f9855c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final h.a f9856d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f9857e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final ArrayDeque<f.b> f9858f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final SparseArray<n6.i> f9859g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final c f9860h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public g f9861i;
    public String j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public a f9862k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public com.google.android.exoplayer2.source.rtsp.c f9863l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public boolean f9864m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public boolean f9865n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f9866o;

    public final class a implements Runnable, Closeable {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f9867a = j0.n(null);

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f9868b;

        public a() {
        }

        @Override // java.io.Closeable, java.lang.AutoCloseable
        public final void close() {
            this.f9868b = false;
            this.f9867a.removeCallbacks(this);
        }

        @Override // java.lang.Runnable
        public final void run() {
            d dVar = d.this;
            c cVar = dVar.f9860h;
            Uri uri = dVar.f9855c;
            String str = dVar.j;
            cVar.getClass();
            cVar.c(cVar.a(4, str, m0.f31547g, uri));
            this.f9867a.postDelayed(this, 30000L);
        }
    }

    public final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Handler f9870a = j0.n(null);

        public b() {
        }
    }

    public final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f9872a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public n6.i f9873b;

        public c() {
        }

        public final n6.i a(int i10, String str, Map<String, String> map, Uri uri) {
            e.a aVar = new e.a();
            int i11 = this.f9872a;
            this.f9872a = i11 + 1;
            aVar.a("CSeq", String.valueOf(i11));
            d dVar = d.this;
            h.a aVar2 = dVar.f9856d;
            aVar.a("User-Agent", dVar.f9857e);
            if (str != null) {
                aVar.a("Session", str);
            }
            if (dVar.f9863l != null) {
                d7.a.e(aVar2);
                try {
                    aVar.a("Authorization", dVar.f9863l.a(aVar2, uri, i10));
                } catch (c1 e10) {
                    d.a(dVar, new RtspMediaSource.a(e10));
                }
            }
            for (Map.Entry<String, String> entry : map.entrySet()) {
                aVar.a(entry.getKey(), entry.getValue());
            }
            return new n6.i(uri, i10, new e(aVar));
        }

        public final void b() {
            d7.a.e(this.f9873b);
            s<String, String> sVar = this.f9873b.f28874c.f9875a;
            HashMap map = new HashMap();
            t<String, ? extends p<String>> tVar = sVar.f31595d;
            v<String> vVarP = tVar.f31589b;
            if (vVarP == null) {
                vVarP = tVar.p();
                tVar.f31589b = vVarP;
            }
            for (String str : vVarP) {
                if (!str.equals("CSeq") && !str.equals("User-Agent") && !str.equals("Session") && !str.equals("Authorization")) {
                    map.put(str, (String) w.b(sVar.b(str)));
                }
            }
            n6.i iVar = this.f9873b;
            c(a(iVar.f28873b, d.this.j, map, iVar.f28872a));
        }

        public final void c(n6.i iVar) {
            String strB = iVar.f28874c.b("CSeq");
            strB.getClass();
            int i10 = Integer.parseInt(strB);
            d dVar = d.this;
            SparseArray<n6.i> sparseArray = dVar.f9859g;
            d7.a.d(sparseArray.get(i10) == null);
            sparseArray.append(i10, iVar);
            g gVar = dVar.f9861i;
            l0 l0VarC = h.c(iVar);
            d7.a.e(gVar.f9913d);
            g.e eVar = gVar.f9913d;
            eVar.getClass();
            eVar.f9925c.post(new b0(eVar, new o7.t(h.f9933h).b(l0VarC).getBytes(g.f9909g), l0VarC));
            this.f9873b = iVar;
        }
    }

    public d(f.a aVar, f.a aVar2, String str, Uri uri) {
        Uri uriBuild;
        this.f9853a = aVar;
        this.f9854b = aVar2;
        Pattern pattern = h.f9926a;
        if (uri.getUserInfo() == null) {
            uriBuild = uri;
        } else {
            String authority = uri.getAuthority();
            authority.getClass();
            d7.a.b(authority.contains("@"));
            int i10 = j0.f21513a;
            uriBuild = uri.buildUpon().encodedAuthority(authority.split("@", -1)[1]).build();
        }
        this.f9855c = uriBuild;
        String userInfo = uri.getUserInfo();
        h.a aVar3 = null;
        if (userInfo != null && userInfo.contains(":")) {
            int i11 = j0.f21513a;
            String[] strArrSplit = userInfo.split(":", 2);
            aVar3 = new h.a(strArrSplit[0], strArrSplit[1]);
        }
        this.f9856d = aVar3;
        this.f9857e = str;
        this.f9858f = new ArrayDeque<>();
        this.f9859g = new SparseArray<>();
        this.f9860h = new c();
        this.f9866o = -9223372036854775807L;
        this.f9861i = new g(new b());
    }

    public static void a(d dVar, RtspMediaSource.a aVar) {
        if (dVar.f9864m) {
            f.this.f9887l = aVar;
            return;
        }
        f.a aVar2 = dVar.f9853a;
        String message = aVar.getMessage();
        int i10 = p9.f.f30916a;
        if (message == null) {
            message = "";
        }
        aVar2.f(message, aVar);
    }

    public static Socket d(Uri uri) throws IOException {
        d7.a.b(uri.getHost() != null);
        int port = uri.getPort() > 0 ? uri.getPort() : 554;
        SocketFactory socketFactory = SocketFactory.getDefault();
        String host = uri.getHost();
        host.getClass();
        return socketFactory.createSocket(host, port);
    }

    public final void b() {
        f.b bVarPollFirst = this.f9858f.pollFirst();
        if (bVarPollFirst == null) {
            f.this.f9880d.h(0L);
            return;
        }
        Uri uri = bVarPollFirst.f9898b.f9841b.f28871b;
        d7.a.e(bVarPollFirst.f9899c);
        String str = bVarPollFirst.f9899c;
        String str2 = this.j;
        c cVar = this.f9860h;
        cVar.getClass();
        a4.b.f("Transport", str);
        cVar.c(cVar.a(10, str2, m0.r(1, new Object[]{"Transport", str}), uri));
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        a aVar = this.f9862k;
        if (aVar != null) {
            aVar.close();
            this.f9862k = null;
            String str = this.j;
            str.getClass();
            c cVar = this.f9860h;
            cVar.getClass();
            cVar.c(cVar.a(12, str, m0.f31547g, this.f9855c));
        }
        this.f9861i.close();
    }

    public final void h(long j) {
        String str = this.j;
        str.getClass();
        c cVar = this.f9860h;
        cVar.getClass();
        n6.j jVar = n6.j.f28875c;
        Object[] objArr = {Double.valueOf(j / 1000.0d)};
        int i10 = j0.f21513a;
        cVar.c(cVar.a(6, str, m0.r(1, new Object[]{ne.f17051e, String.format(Locale.US, "npt=%.3f-", objArr)}), this.f9855c));
    }
}
