package pg;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.p2;
import android.os.Handler;
import android.support.v4.media.session.MediaSessionCompat;
import android.util.SparseArray;
import android.widget.FrameLayout;
import androidx.appcompat.widget.y;
import c5.c1;
import c5.d1;
import c5.f1;
import c5.g1;
import c5.n1;
import c5.o0;
import c5.q1;
import c5.t0;
import c5.u0;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.google.android.exoplayer2.source.TrackGroupArray;
import com.google.android.exoplayer2.source.dash.DashMediaSource;
import com.google.android.exoplayer2.source.hls.HlsMediaSource;
import com.google.android.exoplayer2.trackselection.DefaultTrackSelector;
import com.google.android.exoplayer2.ui.SubtitleView;
import com.google.android.exoplayer2.video.ColorInfo;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.di.ServiceProvider;
import d7.j0;
import g6.f0;
import g6.x;
import java.net.ConnectException;
import java.security.cert.CertPathValidatorException;
import java.util.ArrayList;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.Set;
import javax.net.ssl.SSLHandshakeException;
import kg.g3;
import kg.k1;
import og.b0;
import og.i0;
import org.xmlpull.v1.XmlPullParserException;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;
import studio.scillarium.ottnavigator.ui.views.ChannelInfoQuickSwitchView;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class m extends i0 {
    public com.google.android.exoplayer2.ui.d A;
    public Long B;
    public a C;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public n1 f31041r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public pg.d f31042s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public pg.c f31043t;
    public TrackGroupArray u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f31044v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public Boolean f31045w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public final SubtitleView f31046x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public MediaSessionCompat f31047y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public j5.a f31048z;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f31049a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final LinkedHashSet f31050b;

        public a(String str, int i10) {
            str = (i10 & 1) != 0 ? null : str;
            LinkedHashSet linkedHashSet = new LinkedHashSet();
            this.f31049a = str;
            this.f31050b = linkedHashSet;
        }
    }

    public static final class b extends e.b {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ n1 f31052b;

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ n1 f31053a;

            public a(n1 n1Var) {
                this.f31053a = n1Var;
            }

            @Override // java.lang.Runnable
            public final void run() {
                n1 n1Var = this.f31053a;
                try {
                    n1Var.z(n1Var.h(), -9223372036854775807L);
                    n1Var.j();
                    n1Var.m(true);
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        /* JADX INFO: renamed from: pg.m$b$b, reason: collision with other inner class name */
        public static final class RunnableC0305b implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ m f31054a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ n1 f31055b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ ng.e f31056c;

            public RunnableC0305b(m mVar, n1 n1Var, ng.e eVar) {
                this.f31054a = mVar;
                this.f31055b = n1Var;
                this.f31056c = eVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    m mVar = this.f31054a;
                    n1 n1Var = mVar.f31041r;
                    if (n1Var != null && n1Var == this.f31055b && mVar.f29996a.f29190b.equals(this.f31056c) && this.f31054a.f29996a.g() && this.f31054a.f29996a.f29189a.G == null) {
                        ChannelInfoQuickSwitchView channelInfoQuickSwitchView = this.f31054a.f29996a.f29189a.u;
                        if (channelInfoQuickSwitchView == null) {
                            channelInfoQuickSwitchView = null;
                        }
                        if (!channelInfoQuickSwitchView.d() && n1Var.k() == 4 && n1Var.B()) {
                            cc.n nVar = g0.f588c;
                            n1Var.z(n1Var.h(), -9223372036854775807L);
                            n1Var.j();
                        }
                    }
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public b(n1 n1Var) {
            this.f31052b = n1Var;
        }

        @Override // pg.e.b, c5.g1.b
        public final void C(TrackGroupArray trackGroupArray, b7.g gVar) {
            String string;
            String string2;
            m mVar = m.this;
            pg.d dVar = mVar.f31042s;
            if (dVar == null || trackGroupArray == mVar.u) {
                return;
            }
            com.google.android.exoplayer2.trackselection.c.a aVar = dVar.f10094c;
            if (aVar != null) {
                boolean z10 = aVar.a(2) == 1;
                boolean z11 = aVar.a(1) == 1;
                if (z10 || z11) {
                    boolean z12 = m1.f35931a;
                    PlayerActivity playerActivity = mVar.f29996a.f29189a;
                    if (z10) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.video_unsupported);
                    } else {
                        string = null;
                    }
                    if (z11) {
                        studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                        string2 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.audio_unsupported);
                    } else {
                        string2 = null;
                    }
                    studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                    m1.B(playerActivity, dc.s.h0(dc.k.v(new String[]{string, string2, studio.scillarium.ottnavigator.b.a.a().getString(R.string.try_other_codecs)}), "; ", null, null, null, 62), null);
                }
            }
            mVar.u = trackGroupArray;
        }

        @Override // pg.e.b, c5.g1.b
        public final void S(int i10, boolean z10) {
            cc.n nVar = g0.f588c;
            boolean z11 = false;
            if (i10 == 3) {
                m.this.u(false);
                return;
            }
            if (i10 != 4) {
                return;
            }
            n1 n1Var = m.this.f31041r;
            q1 q1VarT = n1Var != null ? n1Var.t() : null;
            if (q1VarT != null && !q1VarT.p() && q1VarT.h() > 1) {
                z11 = true;
            }
            if (!m.this.f29996a.g() || !z11) {
                if (m.this.f29996a.g()) {
                    m.this.f29996a.f29189a.y("ended", true);
                    return;
                } else {
                    m.this.f29996a.f29189a.y("ended", true);
                    return;
                }
            }
            ChannelInfoQuickSwitchView channelInfoQuickSwitchView = m.this.f29996a.f29189a.u;
            if ((channelInfoQuickSwitchView != null ? channelInfoQuickSwitchView : null).d() || m.this.f29996a.f29189a.G != null) {
                return;
            }
            m mVar = m.this;
            ng.e eVar = mVar.f29996a.f29190b;
            n1 n1Var2 = mVar.f31041r;
            Integer num = 500;
            long jLongValue = num.longValue();
            RunnableC0305b runnableC0305b = new RunnableC0305b(m.this, n1Var2, eVar);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(runnableC0305b);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(runnableC0305b, jLongValue);
            }
        }

        @Override // pg.e.b
        public final void a(Exception exc, Throwable th2) {
            String strE;
            String str;
            cc.n nVar = new cc.n(new k1(2, th2, exc));
            m mVar = m.this;
            PlayerActivity playerActivity = mVar.f29996a.f29189a;
            cc.n nVar2 = g0.f588c;
            for (Throwable cause = exc; cause != null; cause = cause.getCause()) {
                if (cause instanceof g6.b) {
                    if (!mVar.f29996a.g()) {
                        mVar.f29996a.f29189a.y("behind live window", true);
                        return;
                    }
                    cc.n nVar3 = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    a aVar = new a(this.f31052b);
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(aVar);
                        return;
                    } else {
                        ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                        return;
                    }
                }
            }
            boolean z10 = exc instanceof c7.u.c;
            c7.u.c cVar = z10 ? (c7.u.c) exc : null;
            int i10 = cVar != null ? cVar.f5496b : 0;
            if (th2 instanceof ConnectException) {
                PlayerActivity playerActivity2 = mVar.f29996a.f29189a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                playerActivity2.y(studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_connect), false);
                return;
            }
            if (z10 && (i10 == 404 || i10 == 405 || i10 == 410 || i10 == 500 || i10 == 502 || i10 == 503)) {
                PlayerActivity playerActivity3 = mVar.f29996a.f29189a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                playerActivity3.y(i10 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_resource), false);
                return;
            }
            if (z10 && i10 >= 400) {
                PlayerActivity playerActivity4 = mVar.f29996a.f29189a;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                playerActivity4.y(i10 + " " + studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_forbidden), false);
                return;
            }
            if ((exc instanceof c1) && exc.getMessage() != null) {
                String message = exc.getMessage();
                if (message == null || !xc.n.y(message, "application/vnd.ms-sstr+xml", false)) {
                    String message2 = exc.getMessage();
                    if (message2 == null || !xc.n.y(message2, "application/x-rtsp", false)) {
                        String message3 = exc.getMessage();
                        if (message3 == null || !xc.n.y(message3, "application/x-mpegURL", false)) {
                            String message4 = exc.getMessage();
                            str = (message4 == null || !xc.n.y(message4, "application/dash+xml", false)) ? null : "mpd";
                        } else {
                            str = "hls";
                        }
                    } else {
                        str = "rtsp";
                    }
                } else {
                    str = "ss";
                }
                if (str != null) {
                    cc.n nVar4 = g0.f588c;
                    studio.scillarium.ottnavigator.b bVar4 = studio.scillarium.ottnavigator.b.f33462g;
                    mVar.M(str, studio.scillarium.ottnavigator.b.a.a().getString(R.string.retry) + ": " + exc.getMessage());
                    return;
                }
                String str2 = mVar.f30007m;
                if (str2 == null ? false : str2.equals("hls")) {
                    String message5 = exc.getMessage();
                    if ((message5 != null && xc.n.y(message5, "#EXTM3U", false)) && !mVar.C.f31050b.contains(new qg.c("ts"))) {
                        a aVar2 = mVar.C;
                        String str3 = aVar2.f31049a;
                        if (str3 != null) {
                            aVar2.f31050b.add(new qg.c(str3));
                        }
                        mVar.M("ts", null);
                        return;
                    }
                }
                String str4 = mVar.f30007m;
                if (str4 == null ? false : str4.equals("ts")) {
                    String message6 = exc.getMessage();
                    if ((message6 != null && xc.n.y(message6, "None of the available extractors", false)) && !mVar.C.f31050b.contains(new qg.c("hls"))) {
                        a aVar3 = mVar.C;
                        String str5 = aVar3.f31049a;
                        if (str5 != null) {
                            aVar3.f31050b.add(new qg.c(str5));
                        }
                        mVar.M("hls", null);
                        return;
                    }
                }
                if (th2 instanceof XmlPullParserException) {
                    XmlPullParserException xmlPullParserException = (XmlPullParserException) th2;
                    String message7 = xmlPullParserException.getMessage();
                    if (message7 != null && xc.n.y(message7, "Unexpected token", false)) {
                        String message8 = xmlPullParserException.getMessage();
                        if (message8 != null && xc.n.y(message8, "#EXTM3U", false)) {
                            a aVar4 = mVar.C;
                            String str6 = aVar4.f31049a;
                            if (str6 != null) {
                                aVar4.f31050b.add(new qg.c(str6));
                            }
                            mVar.M("hls", null);
                            return;
                        }
                    }
                }
            } else {
                if (th2 instanceof x5.f.a) {
                    x5.f.a aVar5 = (x5.f.a) th2;
                    String str7 = aVar5.f36770a;
                    x5.e eVar = aVar5.f36772c;
                    if (eVar == null && (aVar5.getCause() instanceof x5.i.b)) {
                        strE = "no device decoders";
                    } else if (eVar == null && aVar5.f36771b) {
                        strE = y.e("no secure decoder for ", str7);
                    } else {
                        strE = eVar == null ? y.e("no decoder for ", str7) : y.e("decoder failed init ", eVar.f36719a);
                    }
                    mVar.f29996a.f29189a.y(strE, false);
                    return;
                }
                if ((th2 instanceof SSLHandshakeException) || (th2 instanceof CertPathValidatorException)) {
                    PlayerActivity playerActivity5 = mVar.f29996a.f29189a;
                    studio.scillarium.ottnavigator.b bVar5 = studio.scillarium.ottnavigator.b.f33462g;
                    playerActivity5.y(androidx.appcompat.app.s.f(studio.scillarium.ottnavigator.b.a.a().getString(R.string.ssl_certificate_issue_detected), ". ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.contact_your_provider), ". ", ((Throwable) nVar.getValue()).getMessage()), false);
                    return;
                }
            }
            if (!(exc instanceof f0) && !z10) {
                if ((exc instanceof o0) && ((o0) exc).f5195a == 1) {
                    mVar.f29996a.f29189a.finish();
                    return;
                }
                b0.b(exc);
            }
            mVar.f29996a.f29189a.y(th2 == null ? exc.getMessage() : th2.getMessage(), false);
        }
    }

    public static final class c implements g1.d {

        public static final class a implements Runnable {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ m f31058a;

            public a(m mVar) {
                this.f31058a = mVar;
            }

            @Override // java.lang.Runnable
            public final void run() {
                try {
                    this.f31058a.f29996a.f29189a.z();
                } catch (Exception e10) {
                    g0.b(e10, null);
                }
            }
        }

        public c() {
        }

        @Override // e7.j
        public final /* synthetic */ void A(int i10, int i11) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void C(TrackGroupArray trackGroupArray, b7.g gVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void E(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void F(g5.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void H(d1 d1Var) {
        }

        @Override // e7.j
        public final void I(e7.q qVar) {
            cc.n nVar = g0.f588c;
            int i10 = qVar.f22433a;
            int i11 = qVar.f22434b;
            if (i10 <= 0 || i11 <= 0) {
                return;
            }
            m mVar = m.this;
            mVar.f30002g = i10;
            mVar.f30003h = i11;
            for (int i12 = 1; i12 < 50; i12++) {
                float f10 = qVar.f22436d;
                int i13 = (int) (((double) (i12 * f10)) + 0.5d);
                if (Math.abs(((double) f10) - (((double) i13) / ((double) i12))) < 0.01d) {
                    mVar.f30005k = i13;
                    mVar.f30006l = i12;
                    break;
                }
            }
            mVar.f30004i = qVar.f22433a;
            mVar.j = i11;
            mVar.a();
        }

        @Override // c5.g1.b
        public final /* synthetic */ void J(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void L(int i10, boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void M(float f10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void P(int i10, g1.e eVar, g1.e eVar2) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void R(t0 t0Var, int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void S(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void V(d1 d1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void Z(boolean z10) {
        }

        @Override // e5.f
        public final /* synthetic */ void a(boolean z10) {
        }

        @Override // e7.j
        public final /* synthetic */ void b(int i10, float f10, int i11, int i12) {
        }

        @Override // e7.j
        public final void c() {
            cc.n nVar = g0.f588c;
            Integer num = -1;
            long jLongValue = num.longValue();
            a aVar = new a(m.this);
            if (jLongValue <= 0) {
                ((Handler) g0.f588c.getValue()).post(aVar);
            } else {
                ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
            }
        }

        @Override // r6.j
        public final void e(List<r6.a> list) {
            if (((int) g3.P3.t(true)) >= 0) {
                m.this.f31046x.setCues(list);
            }
        }

        @Override // c5.g1.b
        public final /* synthetic */ void f() {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void g(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void h(boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void i(g1 g1Var, g1.c cVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void j(List list) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void k(u0 u0Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void m(f1 f1Var) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void n(int i10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void p(boolean z10) {
        }

        @Override // y5.c
        public final /* synthetic */ void r(Metadata metadata) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void t(int i10) {
        }

        @Override // g5.b
        public final /* synthetic */ void u(int i10, boolean z10) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void w(g1.a aVar) {
        }

        @Override // c5.g1.b
        public final /* synthetic */ void x(q1 q1Var, int i10) {
        }
    }

    public static final class d implements Runnable {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final /* synthetic */ String f31060b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final /* synthetic */ String f31061c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final /* synthetic */ n1 f31062d;

        public d(String str, String str2, n1 n1Var) {
            this.f31060b = str;
            this.f31061c = str2;
            this.f31062d = n1Var;
        }

        @Override // java.lang.Runnable
        public final void run() {
            String str = this.f31061c;
            m mVar = m.this;
            n1 n1Var = this.f31062d;
            try {
                cc.n nVar = g0.f588c;
                cc.n nVar2 = p.f31064a;
                nh.u uVar = mVar.f29996a;
                g6.a aVarA = p.a(uVar.f29189a, this.f31060b, str, uVar.f29190b, null, null, null, mVar, 112);
                n1Var.m(false);
                mVar.C.f31049a = str;
                if (mVar.f29996a.e()) {
                    n1Var.b0(aVarA);
                } else {
                    n1Var.a0(aVarA);
                }
                n1Var.j();
                n1Var.m(true);
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    /* JADX WARN: Illegal instructions before constructor call */
    public m(nh.u uVar) {
        FrameLayout frameLayout = ((nh.u.b) uVar.f29212z.getValue()).f29214b;
        cc.n nVar = uVar.f29212z;
        super(uVar, frameLayout, ((nh.u.b) nVar.getValue()).b());
        nh.u.b bVar = (nh.u.b) nVar.getValue();
        SubtitleView subtitleView = bVar.f29217e;
        bVar.c();
        SafeVideoView safeVideoView = bVar.f29219g;
        if (safeVideoView != null) {
            safeVideoView.setVisibility(8);
        }
        subtitleView.setCues(null);
        subtitleView.setVisibility(0);
        SubtitleLayout subtitleLayout = bVar.f29220h;
        if (subtitleLayout != null) {
            subtitleLayout.setVisibility(8);
        }
        this.f31046x = ((nh.u.b) nVar.getValue()).f29217e;
        this.C = new a(null, 3);
    }

    @Override // og.i0
    public final void A(long j) {
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            n1Var.s(j);
        }
    }

    @Override // og.i0
    public final void B(String str) {
        this.B = null;
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            n1Var.D(false);
        }
        cc.n nVar = p.f31064a;
        nh.u uVar = this.f29996a;
        g6.a aVarA = p.a(uVar.f29189a, str, aw.f3do, uVar.f29190b, null, null, null, this, 112);
        n1 n1Var2 = this.f31041r;
        if (n1Var2 != null) {
            n1Var2.m(false);
        }
        L(aVarA);
        if (uVar.e()) {
            n1 n1Var3 = this.f31041r;
            if (n1Var3 != null) {
                n1Var3.b0(aVarA);
            }
        } else {
            n1 n1Var4 = this.f31041r;
            if (n1Var4 != null) {
                n1Var4.a0(aVarA);
            }
        }
        n1 n1Var5 = this.f31041r;
        if (n1Var5 != null) {
            n1Var5.j();
        }
        n1 n1Var6 = this.f31041r;
        if (n1Var6 != null) {
            n1Var6.m(true);
        }
    }

    @Override // og.i0
    public final void E(int i10, int i11) {
        pg.d dVar;
        com.google.android.exoplayer2.trackselection.c.a aVar;
        n1 n1Var = this.f31041r;
        pg.d dVar2 = this.f31042s;
        e.c cVar = null;
        if (dVar2 != null && (aVar = dVar2.f10094c) != null) {
            int i12 = aVar.f10095a;
            for (int i13 = 0; i13 < i12; i13++) {
                TrackGroupArray trackGroupArray = aVar.f10097c[i13];
                if (trackGroupArray.f9692a != 0 && n1Var != null && n1Var.V(i13) == i10) {
                    cVar = new e.c(trackGroupArray);
                    break;
                }
            }
        }
        if (cVar == null) {
            return;
        }
        TrackGroupArray trackGroupArray2 = cVar.f31015a;
        int i14 = trackGroupArray2.f9692a;
        for (int i15 = 0; i15 < i14; i15++) {
            int i16 = trackGroupArray2.f9693b[i15].f9688a;
            if (i16 != 0) {
                for (int i17 = 0; i17 < i16; i17++) {
                    if ((i15 * 100) + i17 == i11 && (dVar = this.f31042s) != null) {
                        DefaultTrackSelector.Parameters parameters = dVar.f9994e.get();
                        parameters.getClass();
                        DefaultTrackSelector.c cVar2 = new DefaultTrackSelector.c(parameters);
                        SparseArray<Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride>> sparseArray = cVar2.H;
                        Map<TrackGroupArray, DefaultTrackSelector.SelectionOverride> map = sparseArray.get(i10);
                        if (map != null && !map.isEmpty()) {
                            sparseArray.remove(i10);
                        }
                        cVar2.d(i10, trackGroupArray2, new DefaultTrackSelector.SelectionOverride(i15, i17));
                        dVar.j(new DefaultTrackSelector.Parameters(cVar2));
                    }
                }
            }
        }
    }

    @Override // og.i0
    public final void F(long j) {
        pg.c cVar = this.f31043t;
        if (cVar != null) {
            cVar.f30999b = uc.j.r(j, -5000L, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT);
        }
    }

    @Override // og.i0
    public final void G(double d10) {
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            n1Var.setPlaybackParameters(new f1((float) d10));
        }
    }

    @Override // og.i0
    public final void H() {
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            n1Var.D(false);
        }
    }

    /* JADX WARN: Code duplicated, block: B:26:0x004d  */
    /* JADX WARN: Code duplicated, block: B:39:0x0086  */
    /* JADX WARN: Code duplicated, block: B:47:0x0095  */
    /* JADX WARN: Code duplicated, block: B:52:0x00a2  */
    /* JADX WARN: Code duplicated, block: B:59:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:60:0x00b9  */
    /* JADX WARN: Code duplicated, block: B:63:0x00bd  */
    /* JADX WARN: Code duplicated, block: B:67:0x00c8  */
    /* JADX WARN: Code duplicated, block: B:69:0x00cb  */
    /* JADX WARN: Code duplicated, block: B:72:0x00d5  */
    /* JADX WARN: Code duplicated, block: B:74:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:80:0x00ea  */
    @Override // og.i0
    public final qg.a I() {
        Integer numValueOf;
        Double dValueOf;
        Double d10;
        Integer numValueOf2;
        String str;
        String str2;
        Integer numValueOf3;
        String str3;
        String str4;
        ColorInfo colorInfo;
        Format format;
        n1 n1Var = this.f31041r;
        Format format2 = n1Var != null ? n1Var.f5164s : null;
        Format format3 = n1Var != null ? n1Var.f5165t : null;
        cc.j jVar = format2 == null ? null : new cc.j(Integer.valueOf(format2.f9430q), Integer.valueOf(format2.f9431r));
        n1 n1Var2 = this.f31041r;
        Integer numValueOf4 = (n1Var2 == null || (format = n1Var2.f5165t) == null) ? null : Integer.valueOf(format.f9437y);
        if (format2 != null) {
            numValueOf = Integer.valueOf(format2.f9422h);
            if (numValueOf.intValue() <= 0) {
                numValueOf = null;
            }
            if (numValueOf == null) {
                cc.n nVar = p.f31064a;
                numValueOf = p.f31067d;
            }
        } else {
            cc.n nVar2 = p.f31064a;
            numValueOf = p.f31067d;
        }
        Integer num = numValueOf;
        if (format2 == null) {
            cc.n nVar3 = p.f31064a;
            dValueOf = Double.valueOf(p.f31066c);
            if (dValueOf.doubleValue() < 24.0d) {
                d10 = null;
            }
            nh.u uVar = this.f29996a;
            int i10 = uVar.f29209w;
            int i11 = uVar.f29208v;
            int i12 = uVar.u;
            if (format2 != null || (colorInfo = format2.f9436x) == null) {
                numValueOf2 = null;
            } else {
                numValueOf2 = Integer.valueOf(colorInfo.f10261c);
            }
            if (numValueOf2 != null && numValueOf2.intValue() == 3) {
                str2 = "SDR";
            } else {
                if (numValueOf2 != null || numValueOf2.intValue() != 6) {
                    if (numValueOf2 != null && numValueOf2.intValue() == 7) {
                        str2 = "HGL";
                    } else {
                        str = null;
                    }
                    if (format3 != null) {
                        numValueOf3 = Integer.valueOf(format3.A);
                    } else {
                        numValueOf3 = null;
                    }
                    if (numValueOf3 == null && numValueOf3.intValue() == 3) {
                        str4 = "pcm8";
                    } else {
                        if (numValueOf3 != null || numValueOf3.intValue() != 2) {
                            if (numValueOf3 != null && numValueOf3.intValue() == 4) {
                                str4 = "pcmf";
                            } else {
                                str3 = null;
                            }
                            i0.b bVar = this.f29996a.f29211y;
                            return new qg.a(jVar, num, d10, numValueOf4, Integer.valueOf(i11), Integer.valueOf(i10), Integer.valueOf(i12), str, str3, bVar != null ? Long.valueOf(bVar.f30023a) : null);
                        }
                        str4 = "pcm16";
                    }
                    str3 = str4;
                    i0.b bVar2 = this.f29996a.f29211y;
                    return new qg.a(jVar, num, d10, numValueOf4, Integer.valueOf(i11), Integer.valueOf(i10), Integer.valueOf(i12), str, str3, bVar2 != null ? Long.valueOf(bVar2.f30023a) : null);
                }
                str2 = "HDR";
            }
            str = str2;
            if (format3 != null) {
                numValueOf3 = Integer.valueOf(format3.A);
            } else {
                numValueOf3 = null;
            }
            if (numValueOf3 == null) {
                str4 = "pcm8";
                str3 = str4;
            } else if (numValueOf3 != null) {
                if (numValueOf3 != null) {
                    str4 = "pcmf";
                    str3 = str4;
                }
                str3 = null;
            } else {
                str4 = "pcm16";
                str3 = str4;
            }
            i0.b bVar3 = this.f29996a.f29211y;
            return new qg.a(jVar, num, d10, numValueOf4, Integer.valueOf(i11), Integer.valueOf(i10), Integer.valueOf(i12), str, str3, bVar3 != null ? Long.valueOf(bVar3.f30023a) : null);
        }
        dValueOf = Double.valueOf(format2.f9432s);
        d10 = dValueOf;
        nh.u uVar2 = this.f29996a;
        int i13 = uVar2.f29209w;
        int i14 = uVar2.f29208v;
        int i15 = uVar2.u;
        if (format2 != null) {
            numValueOf2 = null;
        } else {
            numValueOf2 = null;
        }
        if (numValueOf2 != null) {
            str2 = "SDR";
            str = str2;
        } else if (numValueOf2 != null) {
            if (numValueOf2 != null) {
                str2 = "HGL";
                str = str2;
            }
            str = null;
        } else {
            str2 = "HDR";
            str = str2;
        }
        if (format3 != null) {
            numValueOf3 = Integer.valueOf(format3.A);
        } else {
            numValueOf3 = null;
        }
        if (numValueOf3 == null) {
            str4 = "pcm8";
            str3 = str4;
        } else if (numValueOf3 != null) {
            if (numValueOf3 != null) {
                str4 = "pcmf";
                str3 = str4;
            }
            str3 = null;
        } else {
            str4 = "pcm16";
            str3 = str4;
        }
        i0.b bVar4 = this.f29996a.f29211y;
        return new qg.a(jVar, num, d10, numValueOf4, Integer.valueOf(i14), Integer.valueOf(i13), Integer.valueOf(i15), str, str3, bVar4 != null ? Long.valueOf(bVar4.f30023a) : null);
    }

    @Override // og.i0
    public final void J() {
        n1 n1Var = this.f31041r;
        if (n1Var == null) {
            return;
        }
        if (n1Var.D <= 0.0f) {
            n1Var.g0(1.0f);
        } else {
            n1Var.g0(0.0f);
        }
    }

    /* JADX WARN: Type inference failed for: r0v2, types: [java.lang.Object, java.util.Map] */
    @Override // og.i0
    public final boolean K(nh.u uVar) {
        Boolean boolValueOf;
        ah.m1 m1VarQ = uVar.f29190b.q();
        if (kotlin.jvm.internal.l.a(m1VarQ.f902k, Boolean.TRUE) == this.f31044v) {
            Integer num = (Integer) m1VarQ.u.get("tun");
            int iIntValue = num != null ? num.intValue() : 0;
            Integer numValueOf = Integer.valueOf(iIntValue);
            if (iIntValue == 0) {
                numValueOf = null;
            }
            if (numValueOf != null) {
                boolValueOf = Boolean.valueOf(numValueOf.intValue() == 1);
            } else {
                boolValueOf = null;
            }
            if (kotlin.jvm.internal.l.a(boolValueOf, this.f31045w) && uVar.f29190b.a("at") == null && uVar.f29190b.a("vt") == null) {
                this.B = null;
                cc.n nVar = p.f31064a;
                p.f31066c = 0.0d;
                return true;
            }
        }
        return false;
    }

    public final void L(g6.a aVar) {
        String str;
        if (aVar instanceof HlsMediaSource) {
            str = "hls";
        } else if (aVar instanceof x) {
            str = "ts";
        } else {
            str = aVar instanceof DashMediaSource ? "mpd" : null;
        }
        this.C = new a(str, 2);
    }

    public final void M(String str, String str2) {
        n1 n1Var = this.f31041r;
        if (n1Var == null) {
            return;
        }
        if (str2 != null && !g3.X1.l(true)) {
            boolean z10 = m1.f35931a;
            m1.B(this.f29996a.f29189a, str2, null);
        }
        n1Var.D(false);
        e2.f(e2.f761a, new ag.i(this, str, n1Var, 6));
    }

    /* JADX WARN: Type inference failed for: r2v1, types: [java.lang.Object, java.util.Map] */
    @Override // og.i0
    public final void b() {
        Boolean boolValueOf;
        int iIntValue;
        if (this.f31041r != null) {
            return;
        }
        sg.a.a(this.f29996a.f29189a, this.f31046x);
        ah.m1 m1VarQ = this.f29996a.f29190b.q();
        this.f31044v = kotlin.jvm.internal.l.a(m1VarQ.f902k, Boolean.TRUE);
        Integer num = (Integer) m1VarQ.u.get("tun");
        int iIntValue2 = num != null ? num.intValue() : 0;
        Integer numValueOf = Integer.valueOf(iIntValue2);
        if (iIntValue2 == 0) {
            numValueOf = null;
        }
        if (numValueOf != null) {
            boolValueOf = Boolean.valueOf(numValueOf.intValue() == 1);
        } else {
            boolValueOf = null;
        }
        this.f31045w = boolValueOf;
        cc.n nVar = p.f31064a;
        p.f31066c = 0.0d;
        boolean z10 = m1VarQ.f895c != null || this.f31044v;
        nh.u uVar = this.f29996a;
        e.a aVarA = e.a(uVar.f29189a, uVar.f29190b, false, null, z10, 28);
        n1 n1Var = aVarA.f31012a;
        this.f31041r = n1Var;
        this.f31042s = aVarA.f31013b;
        this.f31043t = aVarA.f31014c;
        n1Var.f5150d.T(new b(n1Var));
        n1Var.d(new c());
        n1Var.e0(this.f29999d);
        if (g3.f26779y1.l(true)) {
            nh.u uVar2 = this.f29996a;
            PlayerActivity playerActivity = uVar2.f29189a;
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            MediaSessionCompat mediaSessionCompat = new MediaSessionCompat(playerActivity, studio.scillarium.ottnavigator.b.a.a().f(), null, null);
            j5.a aVar = new j5.a(mediaSessionCompat);
            if (aVar.f25548k != 5) {
                aVar.f25548k = 5L;
                aVar.c();
            }
            c5.u uVar3 = new c5.u(this);
            if (aVar.f25547i != uVar3) {
                aVar.f25547i = uVar3;
                aVar.b();
            }
            this.f31047y = mediaSessionCompat;
            this.f31048z = aVar;
            if (g3.f26785z1.l(true)) {
                PlayerActivity playerActivity2 = uVar2.f29189a;
                String strF = studio.scillarium.ottnavigator.b.a.a().f();
                n nVar2 = new n(this);
                d7.v.a(playerActivity2, strF);
                com.google.android.exoplayer2.ui.d dVar = new com.google.android.exoplayer2.ui.d(playerActivity2, strF, nVar2);
                c5.h hVar = new c5.h(0);
                if (dVar.f10213q != hVar) {
                    dVar.f10213q = hVar;
                    dVar.b();
                }
                int i10 = uVar2.f29189a.getApplicationContext().getApplicationInfo().logo;
                Integer numValueOf2 = i10 != 0 ? Integer.valueOf(i10) : null;
                if (numValueOf2 != null && dVar.B != (iIntValue = numValueOf2.intValue())) {
                    dVar.B = iIntValue;
                    dVar.b();
                }
                if (dVar.u) {
                    dVar.u = false;
                    dVar.b();
                }
                if (dVar.f10217v) {
                    dVar.f10217v = false;
                    dVar.b();
                }
                MediaSessionCompat.Token token = mediaSessionCompat.f1180a.f1198b;
                if (!j0.a(dVar.f10216t, token)) {
                    dVar.f10216t = token;
                    dVar.b();
                }
                dVar.c(n1Var);
                this.A = dVar;
            }
        }
    }

    @Override // og.i0
    public final void c() {
        if (this.f31041r != null) {
            com.google.android.exoplayer2.ui.d dVar = this.A;
            if (dVar != null) {
                dVar.c(null);
            }
            MediaSessionCompat mediaSessionCompat = this.f31047y;
            if (mediaSessionCompat != null) {
                mediaSessionCompat.d(false);
            }
            j5.a aVar = this.f31048z;
            if (aVar != null) {
                aVar.d(null);
            }
            MediaSessionCompat mediaSessionCompat2 = this.f31047y;
            if (mediaSessionCompat2 != null) {
                mediaSessionCompat2.c();
            }
            this.f31042s = null;
            n1 n1Var = this.f31041r;
            if (n1Var != null) {
                n1Var.D(false);
            }
            n1 n1Var2 = this.f31041r;
            if (n1Var2 != null) {
                n1Var2.X();
            }
            this.f31041r = null;
        }
    }

    @Override // og.i0
    public final long d() {
        pg.c cVar = this.f31043t;
        if (cVar != null) {
            return cVar.f30999b;
        }
        return 0L;
    }

    @Override // og.i0
    public final int e() {
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            long jK = n1Var.K();
            long duration = n1Var.getDuration();
            if (jK != -9223372036854775807L && duration != -9223372036854775807L) {
                if (duration == 0) {
                    return 100;
                }
                return j0.k((int) ((jK * 100) / duration), 0, 100);
            }
        }
        return 0;
    }

    @Override // og.i0
    public final long f() {
        n1 n1Var = this.f31041r;
        long currentPosition = n1Var != null ? n1Var.getCurrentPosition() : 0L;
        if (this.B == null && j()) {
            this.B = Long.valueOf(currentPosition);
        }
        Long l10 = this.B;
        long jLongValue = l10 != null ? l10.longValue() : 0L;
        n1 n1Var2 = this.f31041r;
        q1 q1VarT = n1Var2 != null ? n1Var2.t() : null;
        if (q1VarT != null && !q1VarT.p() && q1VarT.h() == 1) {
            q1.b bVar = new q1.b();
            n1 n1Var3 = this.f31041r;
            long jC = c5.f.c(q1VarT.f(n1Var3 != null ? n1Var3.F() : 0, bVar, false).f5218e);
            if (jC != 0) {
                cc.n nVar = g0.f588c;
                return (currentPosition - jC) - jLongValue;
            }
        }
        return currentPosition - jLongValue;
    }

    @Override // og.i0
    public final double g() {
        Format format;
        n1 n1Var = this.f31041r;
        if (n1Var != null && (format = n1Var.f5164s) != null) {
            Float fValueOf = Float.valueOf(format.f9432s);
            if (fValueOf.floatValue() <= 1.0f) {
                fValueOf = null;
            }
            if (fValueOf != null) {
                return fValueOf.floatValue();
            }
        }
        cc.n nVar = p.f31064a;
        return p.f31066c;
    }

    @Override // og.i0
    public final long h() {
        n1 n1Var = this.f31041r;
        if (n1Var == null) {
            return 0L;
        }
        return n1Var.getCurrentPosition();
    }

    @Override // og.i0
    public final i0.b i() {
        n1 n1Var = this.f31041r;
        if (n1Var == null) {
            return null;
        }
        q1 q1VarT = n1Var.t();
        if (q1VarT.p()) {
            return null;
        }
        q1.c cVar = new q1.c();
        q1VarT.n(n1Var.h(), cVar);
        if (!cVar.f5230h) {
            return null;
        }
        long jC = c5.f.c(cVar.f5235n);
        if (jC > 0 && jC >= 300000) {
            return new i0.b(jC);
        }
        return null;
    }

    @Override // og.i0
    public final double k() {
        f1 playbackParameters;
        n1 n1Var = this.f31041r;
        if (n1Var == null || (playbackParameters = n1Var.getPlaybackParameters()) == null) {
            return 1.0d;
        }
        return playbackParameters.f4993a;
    }

    @Override // og.i0
    public final List<qg.d> l(int i10) {
        return e.b(this.f31041r, this.f31042s, i10);
    }

    @Override // og.i0
    public final i0.c m() {
        n1 n1Var = this.f31041r;
        Integer numValueOf = n1Var != null ? Integer.valueOf(n1Var.k()) : null;
        if (numValueOf != null && numValueOf.intValue() == 3) {
            return i0.c.f30026c;
        }
        if (numValueOf != null && numValueOf.intValue() == 2) {
            return i0.c.f30025b;
        }
        if (numValueOf != null && numValueOf.intValue() == 4) {
            return i0.c.f30027d;
        }
        i0.c cVar = i0.c.f30024a;
        if (numValueOf == null) {
            return cVar;
        }
        numValueOf.intValue();
        return cVar;
    }

    @Override // og.i0
    public final boolean n() {
        return this.f31043t != null;
    }

    @Override // og.i0
    public final boolean p() {
        return (this.f31043t == null && (kotlin.jvm.internal.l.a(this.f31045w, Boolean.TRUE) || ((int) g3.f26727p0.t(true)) == 1)) ? false : true;
    }

    @Override // og.i0
    public final boolean q() {
        n1 n1Var = this.f31041r;
        return (n1Var == null || n1Var.B()) ? false : true;
    }

    @Override // og.i0
    public final boolean r() {
        return this.f31041r != null;
    }

    @Override // og.i0
    public final void s() {
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            e2.f761a.getClass();
            e2.f764d.getClass();
            n1Var.g0(p2.g() / 100.0f);
        }
    }

    @Override // og.i0
    public final void t() {
    }

    @Override // og.i0
    public final void v() {
        DefaultTrackSelector.Parameters parameters;
        pg.d dVar = this.f31042s;
        if (dVar == null || (parameters = dVar.f9994e.get()) == null) {
            return;
        }
        DefaultTrackSelector.c cVar = new DefaultTrackSelector.c(parameters);
        cVar.C = true;
        DefaultTrackSelector.Parameters parameters2 = new DefaultTrackSelector.Parameters(cVar);
        pg.d dVar2 = this.f31042s;
        if (dVar2 != null) {
            dVar2.j(parameters2);
        }
    }

    @Override // og.i0
    public final void w(boolean z10) {
        n1 n1Var;
        if (z10 || (n1Var = this.f31041r) == null || !n1Var.isPlaying()) {
            super.w(z10);
            n1 n1Var2 = this.f31041r;
            if (n1Var2 != null) {
                n1Var2.m(true);
            }
            j5.a aVar = this.f31048z;
            if (aVar != null) {
                aVar.d(this.f31041r);
            }
            MediaSessionCompat mediaSessionCompat = this.f31047y;
            if (mediaSessionCompat != null) {
                mediaSessionCompat.d(true);
            }
        }
    }

    @Override // og.i0
    public final boolean y(String str) {
        n1 n1Var;
        this.B = null;
        cc.n nVar = p.f31064a;
        nh.u uVar = this.f29996a;
        g6.a aVarA = p.a(uVar.f29189a, str, aw.f3do, uVar.f29190b, null, null, null, this, 112);
        n1 n1Var2 = this.f31041r;
        if (n1Var2 != null) {
            n1Var2.D(false);
        }
        n1 n1Var3 = this.f31041r;
        if (n1Var3 != null) {
            n1Var3.m(false);
        }
        L(aVarA);
        if (this.f29996a.e()) {
            n1 n1Var4 = this.f31041r;
            if (n1Var4 != null) {
                n1Var4.b0(aVarA);
            }
        } else {
            n1 n1Var5 = this.f31041r;
            if (n1Var5 != null) {
                n1Var5.a0(aVarA);
            }
        }
        pg.d dVar = this.f31042s;
        pg.d dVar2 = androidx.mediarouter.media.x.e(dVar) ? dVar : null;
        if (dVar2 != null) {
            String strA = this.f29996a.f29190b.a("bl-vt");
            if (strA != null) {
                cc.j jVarX = h0.x(strA);
                Set<Integer> set = (Set) jVarX.f5588a;
                Set set2 = (Set) jVarX.f5589b;
                if (!set2.isEmpty()) {
                    ArrayList arrayList = new ArrayList(dc.m.O(set2));
                    Iterator it = set2.iterator();
                    while (it.hasNext()) {
                        arrayList.add(((String) it.next()).toLowerCase(Locale.ROOT));
                    }
                    dVar2.f31009k = dc.s.A0(arrayList);
                }
                if (!set.isEmpty()) {
                    dVar2.f31010l = set;
                }
            }
            String strA2 = this.f29996a.f29190b.a("bl-at");
            if (strA2 != null) {
                Set<Integer> setW = h0.w(strA2);
                if (!setW.isEmpty()) {
                    dVar2.f31011m = setW;
                }
            }
        }
        n1 n1Var6 = this.f31041r;
        if (n1Var6 != null) {
            n1Var6.j();
        }
        if (g3.f26746s1.l(true) && (n1Var = this.f31041r) != null) {
            e2.f761a.getClass();
            e2.f764d.getClass();
            n1Var.g0(p2.g() / 100.0f);
        }
        n1 n1Var7 = this.f31041r;
        if (n1Var7 != null) {
            n1Var7.m(true);
        }
        return true;
    }

    @Override // og.i0
    public final void z(boolean z10) {
        super.z(z10);
        n1 n1Var = this.f31041r;
        if (n1Var != null) {
            n1Var.m(!z10);
        }
    }
}
