package fh;

import android.net.Uri;
import com.applovin.impl.v8;
import com.applovin.sdk.AppLovinEventParameters;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import vg.e1;
import vh.j1;

/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX WARN: Unknown enum class pattern. Please report as an issue! */
/* JADX INFO: loaded from: classes4.dex */
public abstract class a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final c f22888b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final cc.n f22889c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e f22890d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final f f22891e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final h f22892f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final g f22893g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final i f22894h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final j f22895i;
    public static final C0228a j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final k f22896k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ a[] f22897l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<String> f22898a;

    /* JADX INFO: renamed from: fh.a$a, reason: collision with other inner class name */
    public static final class C0228a extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            return a9.a.d(str, dVar.f22899a);
        }
    }

    public static final class b extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            ag.c0 c0VarA = ag.c0.a.a(6, str, null);
            c0VarA.a(i0.f22974g.k(), "archive");
            c0VarA.a(i0.f22975h.k(), "archive_end");
            return c0VarA.f570a.toString();
        }
    }

    public static final class c {
        public static a a(String str) {
            if (str == null) {
                return null;
            }
            for (a aVar : (a[]) a.f22889c.getValue()) {
                if (aVar.f22898a.contains(str)) {
                    return aVar;
                }
            }
            return null;
        }
    }

    public static final class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f22899a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final og.a0.a f22900b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f22901c;

        public d(String str, og.a0.a aVar, int i10) {
            this.f22899a = str;
            this.f22900b = aVar;
            this.f22901c = i10;
        }
    }

    public static final class e extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            return str;
        }
    }

    public static final class f extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            String strH0 = xc.n.h0(xc.n.e0('/', str, str), '?');
            if (strH0.length() != 0) {
                strH0 = strH0.toLowerCase(Locale.getDefault());
            }
            if (xc.l.q(strH0, ".mpd", false)) {
                return a.f22893g.a(str, dVar);
            }
            return xc.l.q(strH0, ".ts", false) ? a.f22894h.a(str, dVar) : a.f22892f.a(str, dVar);
        }
    }

    public static final class g extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            Uri.Builder builder = ag.c0.a.a(6, str, null).f570a;
            String encodedPath = ag.c0.a.a(6, str, null).f571b.getEncodedPath();
            String strJ0 = encodedPath != null ? xc.n.j0('/', encodedPath, encodedPath) : null;
            builder.encodedPath(strJ0 + "archive-" + i0.f22974g.k() + aw.ky + i0.j.k() + ".mpd");
            return builder.toString();
        }
    }

    public static final class h extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            if (xc.n.y(str, "/index.m3u8", true)) {
                return xc.l.t(str, "/index.m3u8", androidx.mediarouter.media.x.d("/archive-", i0.f22974g.k(), aw.ky, i0.j.k(), ".m3u8"), true);
            }
            if (xc.n.y(str, "/video.m3u8", true)) {
                return xc.l.t(str, "/video.m3u8", androidx.mediarouter.media.x.d("/video-", i0.f22974g.k(), aw.ky, i0.j.k(), ".m3u8"), true);
            }
            Uri.Builder builder = ag.c0.a.a(6, str, null).f570a;
            String encodedPath = ag.c0.a.a(6, str, null).f571b.getEncodedPath();
            String strJ0 = encodedPath != null ? xc.n.j0('/', encodedPath, encodedPath) : null;
            builder.encodedPath(strJ0 + "/timeshift_abs-" + i0.f22974g.k() + ".m3u8");
            return builder.toString();
        }
    }

    public static final class i extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            Uri.Builder builder = ag.c0.a.a(6, str, null).f570a;
            String encodedPath = ag.c0.a.a(6, str, null).f571b.getEncodedPath();
            String strJ0 = encodedPath != null ? xc.n.j0('/', encodedPath, encodedPath) : null;
            builder.encodedPath(strJ0 + "/timeshift_abs-" + i0.f22974g.k() + ".ts");
            return builder.toString();
        }
    }

    public static final class j extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            ag.c0 c0VarA = ag.c0.a.a(6, str, null);
            c0VarA.a(i0.f22974g.k(), "utc");
            c0VarA.a(i0.f22976i.k(), "lutc");
            return c0VarA.f570a.toString();
        }
    }

    public static final class k extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            ag.c0 c0VarA = ag.c0.a.a(6, str, null);
            c0VarA.a(i0.f22974g.k(), "timeshift");
            c0VarA.a(i0.f22976i.k(), "timenow");
            return c0VarA.f570a.toString();
        }
    }

    public static final class l extends a {
        @Override // fh.a
        public final String a(String str, d dVar) {
            String encodedPath = ag.c0.a.a(6, str, null).f571b.getEncodedPath();
            if (encodedPath == null) {
                encodedPath = "";
            }
            String strE0 = xc.n.e0('/', encodedPath, encodedPath);
            String strJ0 = xc.n.j0('.', strE0, strE0);
            ag.c0 c0VarA = ag.c0.a.a(6, v8.d(xc.n.i0(str, "://"), "://", xc.n.i0(xc.n.d0(str, "://"), "/"), "/"), null);
            ag.c0.c(c0VarA, "streaming");
            ag.c0.c(c0VarA, "timeshift.php");
            og.a0.a aVar = dVar.f22900b;
            c0VarA.a(aVar.f29891f, AppLovinEventParameters.USER_ACCOUNT_IDENTIFIER);
            c0VarA.a(aVar.f29892g, "password");
            c0VarA.a(strJ0, "stream");
            long j = ((long) dVar.f22901c) * 1000;
            og.m mVar = aVar.j;
            if (mVar == null) {
                mVar = null;
            }
            e1 e1Var = mVar instanceof e1 ? (e1) mVar : null;
            c0VarA.a(j1.a(j, e1Var != null ? e1Var.f35603g : null), "start");
            c0VarA.a(i0.f22977k.k(), fv.f15045o);
            return c0VarA.f570a.toString();
        }
    }

    static {
        e eVar = new e("Default", 0, Collections.singletonList("default"));
        f22890d = eVar;
        f fVar = new f("Flussonic", 1, Collections.singletonList("flussonic"));
        f22891e = fVar;
        h hVar = new h("FlussonicHls", 2, Collections.singletonList("flussonic-hls"));
        f22892f = hVar;
        g gVar = new g("FlussonicDash", 3, Collections.singletonList("flussonic-dash"));
        f22893g = gVar;
        i iVar = new i("FlussonicTs", 4, Arrays.asList("flussonic-ts", "fs"));
        f22894h = iVar;
        j jVar = new j("Shift", 5, Collections.singletonList("shift"));
        f22895i = jVar;
        b bVar = new b("Archive", 6, Collections.singletonList("archive"));
        l lVar = new l("XC", 7, Collections.singletonList("xc"));
        C0228a c0228a = new C0228a("Append", 8, Collections.singletonList("append"));
        j = c0228a;
        k kVar = new k("Timeshift", 9, Collections.singletonList("timeshift"));
        f22896k = kVar;
        f22897l = new a[]{eVar, fVar, hVar, gVar, iVar, jVar, bVar, lVar, c0228a, kVar};
        f22888b = new c();
        f22889c = new cc.n(new ah.w(1));
    }

    public a() {
        throw null;
    }

    public a(String str, int i10, List list) {
        super(str, i10);
        this.f22898a = list;
    }

    public static a valueOf(String str) {
        return (a) Enum.valueOf(a.class, str);
    }

    public static a[] values() {
        return (a[]) f22897l.clone();
    }

    public abstract String a(String str, d dVar);
}
