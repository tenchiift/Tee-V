package rg;

import a5.o;
import ag.g0;
import ag.h0;
import ah.c5;
import ah.e2;
import ah.p2;
import android.content.Context;
import android.content.res.Resources;
import android.os.Handler;
import android.util.TypedValue;
import android.view.SurfaceHolder;
import android.widget.FrameLayout;
import androidx.appcompat.widget.y;
import androidx.appcompat.widget.z;
import b5.i;
import c4.b0;
import c4.l;
import c4.m;
import c4.w;
import c4.x;
import cc.j;
import cc.n;
import cc.r;
import com.applovin.impl.v8;
import com.google.android.exoplayer.MediaFormat;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.unity3d.services.core.device.MimeTypes;
import dc.k;
import dc.s;
import java.net.ConnectException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.CopyOnWriteArrayList;
import kg.d3;
import kg.f3;
import kg.g3;
import kg.x2;
import nh.u;
import og.i0;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class g extends i0 implements SurfaceHolder.Callback {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public rg.a f32187r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public rg.a.b f32188s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public SubtitleLayout f32189t;

    public static final class a implements rg.a.b {
        public a() {
        }

        @Override // rg.a.b
        public final void a(rg.a aVar) {
            rg.a.b bVar = g.this.f32188s;
            if (bVar != null) {
                bVar.a(aVar);
            }
        }

        @Override // rg.a.b
        public final void cancel() {
            rg.a.b bVar = g.this.f32188s;
            if (bVar != null) {
                bVar.cancel();
            }
        }
    }

    public static final class b implements rg.a.InterfaceC0332a {
        public b() {
        }

        @Override // rg.a.InterfaceC0332a
        public final void a(int i10) {
            n nVar = g0.f588c;
            g gVar = g.this;
            if (i10 == 4) {
                gVar.u(false);
            } else {
                if (i10 != 5) {
                    return;
                }
                gVar.f29996a.f29189a.y("ended", true);
            }
        }

        @Override // rg.a.InterfaceC0332a
        public final void b(int i10, float f10, int i11) {
            n nVar = g0.f588c;
            if (i10 <= 0 || i11 <= 0) {
                return;
            }
            g gVar = g.this;
            gVar.f30002g = i10;
            gVar.f30003h = i11;
            for (int i12 = 1; i12 < 50; i12++) {
                int i13 = (int) (((double) (i12 * f10)) + 0.5d);
                if (Math.abs(((double) f10) - (((double) i13) / ((double) i12))) < 0.01d) {
                    gVar.f30005k = i13;
                    gVar.f30006l = i12;
                    break;
                }
            }
            gVar.f30004i = i10;
            gVar.j = i11;
            gVar.a();
        }

        @Override // rg.a.InterfaceC0332a
        public final void c(Exception exc) {
            String strE;
            g gVar = g.this;
            u uVar = gVar.f29996a;
            n nVar = g0.f588c;
            if (exc instanceof c4.a) {
                uVar.f29189a.y("behind live window", true);
                return;
            }
            o oVar = exc instanceof o ? (o) exc : null;
            int i10 = oVar != null ? oVar.f392a : 0;
            Throwable cause = exc.getCause();
            if (exc instanceof ConnectException) {
                PlayerActivity playerActivity = uVar.f29189a;
                studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_connect);
                int i11 = PlayerActivity.O;
                playerActivity.y(string, false);
                return;
            }
            boolean z10 = exc instanceof o;
            if (z10 && (i10 == 404 || i10 == 405 || i10 == 410 || i10 == 500 || i10 == 502 || i10 == 503)) {
                PlayerActivity playerActivity2 = uVar.f29189a;
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                String strE2 = z.e(i10, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_no_resource));
                int i12 = PlayerActivity.O;
                playerActivity2.y(strE2, false);
                return;
            }
            if (z10 && i10 >= 400) {
                PlayerActivity playerActivity3 = uVar.f29189a;
                studio.scillarium.ottnavigator.b bVar3 = studio.scillarium.ottnavigator.b.f33462g;
                String strE3 = z.e(i10, " ", studio.scillarium.ottnavigator.b.a.a().getString(R.string.error_stream_not_reachable_forbidden));
                int i13 = PlayerActivity.O;
                playerActivity3.y(strE3, false);
                return;
            }
            if ((exc instanceof b0) && exc.getMessage() != null) {
                String message = exc.getMessage();
                if (message != null && xc.n.y(message, "#EXTM3U", false)) {
                    e2.f(e2.f761a, new ag.a(7, gVar, "ts"));
                    r rVar = r.f5602a;
                    return;
                }
                String message2 = exc.getMessage();
                if (message2 != null && xc.n.y(message2, "application/x-mpegURL", false)) {
                    e2.f(e2.f761a, new ag.a(7, gVar, "hls"));
                    r rVar2 = r.f5602a;
                    return;
                }
            } else {
                if ((exc instanceof c4.h) && (cause instanceof w.a)) {
                    w.a aVar = (w.a) cause;
                    String str = aVar.f4877a;
                    String str2 = aVar.f4879c;
                    if (str2 == null && (cause instanceof x.b)) {
                        strE = "no device decoders";
                    } else if (str2 == null && aVar.f4878b) {
                        strE = y.e("no secure decoder for ", str);
                    } else {
                        strE = str2 == null ? y.e("no decoder for ", str) : a9.a.e("decoder failed init ", str2, ": ", aVar.f4880d);
                    }
                    PlayerActivity playerActivity4 = uVar.f29189a;
                    int i14 = PlayerActivity.O;
                    playerActivity4.y(strE, false);
                    return;
                }
                if (exc instanceof h4.b) {
                    PlayerActivity playerActivity5 = uVar.f29189a;
                    int i15 = PlayerActivity.O;
                    playerActivity5.y("DRM error", false);
                    return;
                }
            }
            og.b0.b(exc);
            PlayerActivity playerActivity6 = uVar.f29189a;
            String message3 = exc.getMessage();
            int i16 = PlayerActivity.O;
            playerActivity6.y(message3, false);
        }
    }

    public static final class c {
        public c() {
        }

        public final void a(List<? extends u4.b> list) {
            SubtitleLayout subtitleLayout = g.this.f32189t;
            if (subtitleLayout != null) {
                subtitleLayout.setCues(list);
            }
        }
    }

    public static final class d implements Runnable {
        public d() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                g.this.f29996a.f29189a.z();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    @Override // og.i0
    public final void A(long j) {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            m mVar = aVar.f32142c.f4811b;
            mVar.f4836t = j;
            mVar.f4822e.incrementAndGet();
            Handler handler = mVar.f4818a;
            int i10 = b5.r.f4539a;
            handler.obtainMessage(6, (int) (j >>> 32), (int) j).sendToTarget();
        }
    }

    @Override // og.i0
    public final void B(String str) {
        u uVar = this.f29996a;
        this.f32188s = rg.b.d(uVar.f29189a, str, null, uVar.f29190b, this, 116);
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.x();
        }
        rg.a aVar2 = this.f32187r;
        if (aVar2 != null) {
            aVar2.B(true);
        }
    }

    @Override // og.i0
    public final void E(int i10, int i11) {
        rg.a aVar;
        if (i10 == 1) {
            rg.a aVar2 = this.f32187r;
            if (aVar2 != null) {
                aVar2.C(1, i11);
                return;
            }
            return;
        }
        if (i10 != 2) {
            if (i10 == 3 && (aVar = this.f32187r) != null) {
                aVar.C(2, i11);
                return;
            }
            return;
        }
        rg.a aVar3 = this.f32187r;
        if (aVar3 != null) {
            aVar3.C(0, i11);
        }
    }

    @Override // og.i0
    public final void H() {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.f32142c.f4811b.f4818a.sendEmptyMessage(4);
        }
    }

    @Override // og.i0
    public final qg.a I() {
        Integer numValueOf;
        Integer numValueOf2;
        e4.o oVar;
        e4.o oVar2;
        e4.o oVar3;
        j jVar = new j(Integer.valueOf(this.f30002g), Integer.valueOf(this.f30003h));
        rg.a aVar = this.f32187r;
        Integer numValueOf3 = null;
        Integer numValueOf4 = (aVar == null || (oVar3 = aVar.f32151m) == null) ? null : Integer.valueOf(oVar3.f22104c);
        rg.a aVar2 = this.f32187r;
        Double dValueOf = (aVar2 == null || (oVar2 = aVar2.f32151m) == null) ? null : Double.valueOf(oVar2.f22107f);
        rg.a aVar3 = this.f32187r;
        Integer numValueOf5 = (aVar3 == null || (oVar = aVar3.f32152n) == null) ? null : Integer.valueOf(oVar.f22108g);
        rg.a aVar4 = this.f32187r;
        if (aVar4 != null) {
            MediaFormat[] mediaFormatArr = aVar4.f32142c.f4813d[0];
            numValueOf = Integer.valueOf(mediaFormatArr != null ? mediaFormatArr.length : 0);
        } else {
            numValueOf = null;
        }
        rg.a aVar5 = this.f32187r;
        if (aVar5 != null) {
            MediaFormat[] mediaFormatArr2 = aVar5.f32142c.f4813d[1];
            numValueOf2 = Integer.valueOf(mediaFormatArr2 != null ? mediaFormatArr2.length : 0);
        } else {
            numValueOf2 = null;
        }
        rg.a aVar6 = this.f32187r;
        if (aVar6 != null) {
            MediaFormat[] mediaFormatArr3 = aVar6.f32142c.f4813d[2];
            numValueOf3 = Integer.valueOf(mediaFormatArr3 != null ? mediaFormatArr3.length : 0);
        }
        return new qg.a(jVar, numValueOf4, dValueOf, numValueOf5, numValueOf2, numValueOf, numValueOf3, 896);
    }

    @Override // og.i0
    public final void J() {
        rg.a aVar = this.f32187r;
        if (aVar == null) {
            return;
        }
        if (aVar.f32143d <= 0.0f) {
            aVar.A(1.0f);
        } else {
            aVar.A(0.0f);
        }
    }

    @Override // og.i0
    public final boolean K(u uVar) {
        return false;
    }

    @Override // og.i0
    public final void b() {
        if (this.f32189t == null) {
            u uVar = this.f29996a;
            PlayerActivity playerActivity = uVar.f29189a;
            n nVar = uVar.f29212z;
            SubtitleLayout subtitleLayout = new SubtitleLayout(playerActivity);
            FrameLayout frameLayout = ((u.b) nVar.getValue()).f29214b;
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            layoutParams.gravity = 17;
            r rVar = r.f5602a;
            frameLayout.addView(subtitleLayout, layoutParams);
            ((u.b) nVar.getValue()).f29220h = subtitleLayout;
            PlayerActivity playerActivity2 = uVar.f29189a;
            subtitleLayout.setApplyEmbeddedStyles(false);
            float fD = (f3.f26603b0.d() / 100.0f) * 18.0f;
            Context context = subtitleLayout.getContext();
            float fApplyDimension = TypedValue.applyDimension(2, fD, (context == null ? Resources.getSystem() : context.getResources()).getDisplayMetrics());
            if (subtitleLayout.f9410c != 2 || subtitleLayout.f9411d != fApplyDimension) {
                subtitleLayout.f9410c = 2;
                subtitleLayout.f9411d = fApplyDimension;
                subtitleLayout.invalidate();
            }
            CopyOnWriteArrayList<String> copyOnWriteArrayList = x2.f26973a;
            n nVar2 = d3.f26534e;
            d3.a.C0266a c0266aA = d3.a.a(f3.Y.c());
            int iC = x2.c(c0266aA != null ? c0266aA.f26544d : 16777215, 100);
            cg.z zVar = f3.Z;
            d3.a.C0266a c0266aA2 = d3.a.a(zVar.c());
            int i10 = c0266aA2 != null ? c0266aA2.f26544d : 0;
            cg.z zVar2 = f3.f26601a0;
            int iC2 = x2.c(i10, zVar2.d());
            d3.a.C0266a c0266aA3 = d3.a.a(zVar.c());
            subtitleLayout.setStyle(new u4.a(iC, iC2, 1, x2.c(c0266aA3 != null ? c0266aA3.f26544d : 0, (zVar2.d() + 100) / 2), k0.h.b(R.font.clear, playerActivity2)));
            this.f32189t = subtitleLayout;
        }
        SubtitleLayout subtitleLayout2 = this.f32189t;
        if (subtitleLayout2 != null) {
            subtitleLayout2.setCues(dc.u.f21755a);
        }
        rg.a aVar = new rg.a(new a(), new c5(this, 11));
        this.f32187r = aVar;
        aVar.f32145f.add(new b());
        rg.a aVar2 = this.f32187r;
        if (aVar2 != null) {
            aVar2.f32153o = new c();
        }
        this.f29999d.addCallback(this);
    }

    @Override // og.i0
    public final void c() {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.j = null;
            aVar.y(true);
        }
        this.f29999d.removeCallback(this);
        rg.a aVar2 = this.f32187r;
        if (aVar2 != null) {
            aVar2.f32142c.f4811b.f4818a.sendEmptyMessage(4);
        }
        rg.a aVar3 = this.f32187r;
        if (aVar3 != null) {
            aVar3.z();
        }
        this.f32187r = null;
        this.f32188s = null;
    }

    @Override // og.i0
    public final int e() {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            l lVar = aVar.f32142c;
            m mVar = lVar.f4811b;
            long j = mVar.f4839x == -1 ? -1L : mVar.f4839x / 1000;
            m mVar2 = lVar.f4811b;
            long j10 = mVar2.f4837v == -1 ? -1L : mVar2.f4837v / 1000;
            if (j != -1 && j10 != -1) {
                return (int) (j10 != 0 ? (j * 100) / j10 : 100L);
            }
        }
        return 0;
    }

    @Override // og.i0
    public final long f() {
        rg.a aVar = this.f32187r;
        if (aVar == null) {
            return 0L;
        }
        m mVar = aVar.f32142c.f4811b;
        return mVar.f4822e.get() > 0 ? mVar.f4836t : mVar.f4838w / 1000;
    }

    @Override // og.i0
    public final double g() {
        e4.o oVar;
        rg.a aVar = this.f32187r;
        if (aVar == null || (oVar = aVar.f32151m) == null) {
            return 0.0d;
        }
        return oVar.f22107f;
    }

    /* JADX WARN: Code duplicated, block: B:6:0x000e  */
    @Override // og.i0
    public final List<qg.d> l(int i10) {
        List<MediaFormat> listT;
        String strH0;
        int i11;
        String strC;
        rg.a aVar;
        if (i10 == 1) {
            rg.a aVar2 = this.f32187r;
            if (aVar2 != null) {
                listT = aVar2.t(1);
            } else {
                listT = null;
            }
        } else if (i10 == 2) {
            rg.a aVar3 = this.f32187r;
            if (aVar3 != null) {
                listT = aVar3.t(0);
            } else {
                listT = null;
            }
        } else if (i10 == 3 && (aVar = this.f32187r) != null) {
            listT = aVar.t(2);
        } else {
            listT = null;
        }
        if (listT != null) {
            if (listT.isEmpty()) {
                listT = null;
            }
            if (listT != null) {
                List<MediaFormat> list = listT;
                ArrayList arrayList = new ArrayList(dc.m.O(list));
                int i12 = 0;
                for (Object obj : list) {
                    int i13 = i12 + 1;
                    if (i12 < 0) {
                        dc.l.N();
                        throw null;
                    }
                    MediaFormat mediaFormat = (MediaFormat) obj;
                    boolean z10 = mediaFormat.f9391g;
                    int i14 = mediaFormat.f9401r;
                    int i15 = mediaFormat.f9400q;
                    int i16 = mediaFormat.f9393i;
                    int i17 = mediaFormat.f9392h;
                    String str = mediaFormat.f9386b;
                    if (z10) {
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        strH0 = studio.scillarium.ottnavigator.b.a.a().getString(R.string.auto_detected);
                    } else if (i.d(str).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                        strH0 = s.h0(k.v(new String[]{(i17 == -1 || i16 == -1) ? null : i17 + "x" + i16, rg.b.a(mediaFormat), rg.b.c(mediaFormat)}), null, null, null, null, 63);
                    } else if (i.d(str).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                        String strB = rg.b.b(mediaFormat);
                        if (i15 == -1) {
                            strC = null;
                        } else if (i15 == 1) {
                            strC = "mono";
                        } else if (i15 == 2) {
                            strC = "stereo";
                        } else {
                            if (6 <= i15) {
                                i11 = 8;
                                if (i15 < 8) {
                                    strC = "5.1";
                                }
                            } else {
                                i11 = 8;
                            }
                            strC = i15 == i11 ? "7.1" : v8.c(i15, "ch");
                        }
                        strH0 = s.h0(k.v(new String[]{strB, h0.E(s.h0(k.v(new String[]{strC, i14 == -1 ? null : String.format(Locale.US, "%.1fKHz", Arrays.copyOf(new Object[]{Float.valueOf(i14 / 1000.0f)}, 1))}), null, null, null, null, 63)), rg.b.a(mediaFormat), rg.b.c(mediaFormat)}), null, null, null, null, 63);
                    } else {
                        strH0 = s.h0(k.v(new String[]{rg.b.b(mediaFormat), rg.b.a(mediaFormat), rg.b.c(mediaFormat)}), null, null, null, null, 63);
                    }
                    String strE = h0.E(strH0);
                    if (strE == null) {
                        strE = "unknown";
                    }
                    qg.d dVar = new qg.d(i12, strE, 8, rg.b.b(mediaFormat));
                    if (i10 == 1) {
                        dVar.f31821f = new j(Integer.valueOf(i15), Integer.valueOf(i14));
                    } else if (i10 == 2) {
                        dVar.f31820e = new cc.o(Integer.valueOf(i17), Integer.valueOf(i16), Float.valueOf(0.0f));
                    }
                    arrayList.add(dVar);
                    i12 = i13;
                }
                List<qg.d> listX0 = s.x0(arrayList);
                if (i10 != 3) {
                    return listX0;
                }
                studio.scillarium.ottnavigator.b bVar2 = studio.scillarium.ottnavigator.b.f33462g;
                return s.l0(listX0, Collections.singletonList(new qg.d(-1, studio.scillarium.ottnavigator.b.a.a().getString(R.string.btn_provider_deactivate), 12, (String) null)));
            }
        }
        return dc.u.f21755a;
    }

    /* JADX WARN: Code duplicated, block: B:11:0x0014  */
    @Override // og.i0
    public final i0.c m() {
        Integer numValueOf;
        int i10;
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            int i11 = aVar.f32146g;
            if (i11 == 2) {
                i10 = 2;
            } else {
                i10 = aVar.f32142c.f4816g;
                if (i11 == 3 && i10 == 1) {
                    i10 = 2;
                }
            }
            numValueOf = Integer.valueOf(i10);
        } else {
            numValueOf = null;
        }
        if (numValueOf != null && numValueOf.intValue() == 4) {
            return i0.c.f30026c;
        }
        if (numValueOf == null || numValueOf.intValue() != 2) {
            if (numValueOf != null && numValueOf.intValue() == 3) {
                return i0.c.f30025b;
            }
            if (numValueOf != null && numValueOf.intValue() == 5) {
                return i0.c.f30027d;
            }
        }
        return i0.c.f30024a;
    }

    @Override // og.i0
    public final boolean q() {
        rg.a aVar = this.f32187r;
        return (aVar == null || aVar.f32142c.f4815f) ? false : true;
    }

    @Override // og.i0
    public final boolean r() {
        return this.f32187r != null;
    }

    @Override // og.i0
    public final void s() {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            e2.f761a.getClass();
            e2.f764d.getClass();
            aVar.A(p2.g() / 100.0f);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceChanged(SurfaceHolder surfaceHolder, int i10, int i11, int i12) {
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceCreated(SurfaceHolder surfaceHolder) {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.j = surfaceHolder.getSurface();
            aVar.y(false);
        }
    }

    @Override // android.view.SurfaceHolder.Callback
    public final void surfaceDestroyed(SurfaceHolder surfaceHolder) {
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.j = null;
            aVar.y(true);
        }
    }

    @Override // og.i0
    public final void t() {
    }

    @Override // og.i0
    public final void w(boolean z10) {
        super.w(z10);
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.B(true);
        }
    }

    @Override // og.i0
    public final boolean y(String str) {
        rg.a aVar;
        rg.a aVar2 = this.f32187r;
        if (aVar2 != null) {
            aVar2.f32142c.f4811b.f4818a.sendEmptyMessage(4);
        }
        u uVar = this.f29996a;
        this.f32188s = rg.b.d(uVar.f29189a, str, null, uVar.f29190b, this, 116);
        rg.a aVar3 = this.f32187r;
        if (aVar3 != null) {
            aVar3.x();
        }
        if (g3.f26746s1.l(true) && (aVar = this.f32187r) != null) {
            e2.f761a.getClass();
            e2.f764d.getClass();
            aVar.A(p2.g() / 100.0f);
        }
        rg.a aVar4 = this.f32187r;
        if (aVar4 != null) {
            aVar4.j = this.f29999d.getSurface();
            aVar4.y(false);
        }
        rg.a aVar5 = this.f32187r;
        if (aVar5 != null) {
            aVar5.B(true);
        }
        return true;
    }

    @Override // og.i0
    public final void z(boolean z10) {
        super.z(z10);
        rg.a aVar = this.f32187r;
        if (aVar != null) {
            aVar.B(!z10);
        }
    }
}
