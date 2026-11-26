package zg;

import ag.g0;
import ag.h0;
import ah.e2;
import ah.p2;
import android.net.Uri;
import android.os.Handler;
import android.view.SurfaceView;
import android.widget.FrameLayout;
import androidx.appcompat.widget.y;
import cc.j;
import cc.n;
import cc.r;
import com.ctc.wstx.cfg.XmlConsts;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.huawei.hms.ads.nativead.DetailedCreativeType;
import dc.s;
import hh.p;
import java.lang.ref.WeakReference;
import java.util.ArrayList;
import java.util.List;
import java.util.concurrent.atomic.AtomicInteger;
import kg.g3;
import nh.u;
import og.a0;
import og.b0;
import og.i0;
import og.m;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.Media;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.AbstractVLCEvent;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IVLCVout;
import qg.d;
import qg.e;
import studio.scillarium.ottnavigator.PlayerActivity;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class c extends i0 implements MediaPlayer.EventListener, IVLCVout.Callback, IVLCVout.OnNewVideoLayoutListener {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public final SurfaceView f37667r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public LibVLC f37668s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public volatile MediaPlayer f37669t;
    public volatile i0.c u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public volatile int f37670v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public volatile boolean f37671w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public volatile String f37672x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f37673y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public final AtomicInteger f37674z;

    /* JADX WARN: Illegal instructions before constructor call */
    public c(u uVar, pc.a<r> aVar) {
        SurfaceView surfaceView;
        SurfaceView surfaceView2;
        SurfaceView surfaceView3;
        FrameLayout frameLayout = ((u.b) uVar.f29212z.getValue()).f29214b;
        u.b bVar = (u.b) uVar.f29212z.getValue();
        WeakReference<SurfaceView> weakReference = bVar.f29216d;
        if (weakReference == null || (surfaceView = weakReference.get()) == null) {
            surfaceView = new SurfaceView(bVar.f29213a);
            FrameLayout frameLayout2 = bVar.f29214b;
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            layoutParams.gravity = 17;
            r rVar = r.f5602a;
            frameLayout2.addView(surfaceView, layoutParams);
            bVar.f29216d = new WeakReference<>(surfaceView);
        }
        super(uVar, frameLayout, surfaceView);
        u.b bVar2 = (u.b) uVar.f29212z.getValue();
        WeakReference<SurfaceView> weakReference2 = bVar2.f29215c;
        if (weakReference2 != null && (surfaceView3 = weakReference2.get()) != null) {
            bVar2.f29214b.removeView(surfaceView3);
        }
        bVar2.f29215c = null;
        int i10 = 8;
        bVar2.f29217e.setVisibility(8);
        SafeVideoView safeVideoView = bVar2.f29219g;
        if (safeVideoView != null) {
            safeVideoView.setVisibility(8);
        }
        SubtitleLayout subtitleLayout = bVar2.f29220h;
        if (subtitleLayout != null) {
            subtitleLayout.setVisibility(8);
        }
        n nVar = hg.b.f24012a;
        hg.b.d(uVar.f29189a, (int) g3.f26733q0.t(true), qg.b.c(), new p(i10, this, aVar));
        u.b bVar3 = (u.b) uVar.f29212z.getValue();
        WeakReference<SurfaceView> weakReference3 = bVar3.f29218f;
        if (weakReference3 == null || (surfaceView2 = weakReference3.get()) == null) {
            surfaceView2 = new SurfaceView(bVar3.f29213a);
            FrameLayout frameLayout3 = bVar3.f29214b;
            FrameLayout.LayoutParams layoutParams2 = new FrameLayout.LayoutParams(-1, -1);
            layoutParams2.gravity = 17;
            r rVar2 = r.f5602a;
            frameLayout3.addView(surfaceView2, layoutParams2);
            bVar3.f29218f = new WeakReference<>(surfaceView2);
        }
        this.f37667r = surfaceView2;
        this.u = i0.c.f30024a;
        this.f37674z = new AtomicInteger(0);
    }

    @Override // og.i0
    public final void A(long j) {
        MediaPlayer mediaPlayer;
        if (this.f37668s == null || (mediaPlayer = this.f37669t) == null) {
            return;
        }
        mediaPlayer.setTime(j - this.f29996a.f29194f);
    }

    @Override // og.i0
    public final void B(String str) {
        if (this.f37668s == null) {
            return;
        }
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
        }
        Media media = new Media(this.f37668s, Uri.parse(str));
        String str2 = this.f37672x;
        if (str2 != null) {
            media.addOption(":http-user-agent=".concat(str2));
        }
        MediaPlayer mediaPlayer2 = this.f37669t;
        if (mediaPlayer2 != null) {
            mediaPlayer2.setMedia(media);
        }
        MediaPlayer mediaPlayer3 = this.f37669t;
        if (mediaPlayer3 != null) {
            mediaPlayer3.play();
        }
    }

    @Override // og.i0
    public final void E(int i10, int i11) {
        MediaPlayer mediaPlayer;
        if (i10 == 1) {
            MediaPlayer mediaPlayer2 = this.f37669t;
            if (mediaPlayer2 != null) {
                mediaPlayer2.setAudioTrack(i11);
                return;
            }
            return;
        }
        if (i10 != 2) {
            if (i10 == 3 && (mediaPlayer = this.f37669t) != null) {
                mediaPlayer.setSpuTrack(i11);
                return;
            }
            return;
        }
        MediaPlayer mediaPlayer3 = this.f37669t;
        if (mediaPlayer3 != null) {
            mediaPlayer3.setVideoTrack(i11);
        }
    }

    @Override // og.i0
    public final void F(long j) {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            mediaPlayer.setAudioDelay(j * 1000);
        }
    }

    @Override // og.i0
    public final void G(double d10) {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            mediaPlayer.setRate((float) d10);
        }
    }

    @Override // og.i0
    public final void H() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
        }
    }

    @Override // og.i0
    public final qg.a I() {
        MediaPlayer mediaPlayer = this.f37669t;
        IMedia.VideoTrack currentVideoTrack = mediaPlayer != null ? mediaPlayer.getCurrentVideoTrack() : null;
        j jVar = new j(Integer.valueOf(this.f30004i), Integer.valueOf(this.j));
        Integer numValueOf = currentVideoTrack != null ? Integer.valueOf(currentVideoTrack.bitrate) : null;
        double dG = g();
        u uVar = this.f29996a;
        return new qg.a(jVar, numValueOf, Double.valueOf(dG), null, Integer.valueOf(uVar.f29208v), Integer.valueOf(uVar.f29209w), Integer.valueOf(uVar.u), DetailedCreativeType.THREE_IMG);
    }

    @Override // og.i0
    public final void J() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer == null) {
            return;
        }
        if (mediaPlayer.getVolume() == 0) {
            mediaPlayer.setVolume(100);
        } else {
            mediaPlayer.setVolume(0);
        }
    }

    @Override // og.i0
    public final boolean K(u uVar) {
        a0 a0Var = a0.f29882a;
        this.f37672x = e.a(a0.a(uVar.f29190b), null, null, uVar.f29190b, y.e("VLC/", hg.b.e()));
        m mVarA = a0.a(uVar.f29190b);
        if (h0.E(mVarA != null ? mVarA.j(uVar.f29190b) : null) == null) {
            return true;
        }
        boolean z10 = m1.f35931a;
        m1.B(uVar.f29189a, "codec does not support http referrer", null);
        return true;
    }

    @Override // og.i0
    public final void b() {
        if (this.f37669t != null || this.f37668s == null) {
            return;
        }
        this.f37669t = new MediaPlayer(this.f37668s);
    }

    @Override // og.i0
    public final void c() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            IVLCVout vLCVout = mediaPlayer.getVLCVout();
            vLCVout.detachViews();
            vLCVout.removeCallback(this);
            this.f37669t = null;
            mediaPlayer.stop();
            n nVar = hg.b.f24012a;
            mediaPlayer.release();
            r rVar = r.f5602a;
        }
    }

    @Override // og.i0
    public final long d() {
        MediaPlayer mediaPlayer = this.f37669t;
        return (mediaPlayer != null ? mediaPlayer.getAudioDelay() : 0L) / 1000;
    }

    @Override // og.i0
    public final int e() {
        return this.f37670v;
    }

    @Override // og.i0
    public final long f() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            return mediaPlayer.getTime();
        }
        return 0L;
    }

    @Override // og.i0
    public final double g() {
        int i10;
        int i11;
        MediaPlayer mediaPlayer = this.f37669t;
        IMedia.VideoTrack currentVideoTrack = mediaPlayer != null ? mediaPlayer.getCurrentVideoTrack() : null;
        if (currentVideoTrack == null || (i10 = currentVideoTrack.frameRateDen) <= 0 || (i11 = currentVideoTrack.frameRateNum) <= 0) {
            return -1.0d;
        }
        return ((double) i11) / ((double) i10);
    }

    @Override // og.i0
    public final double k() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            return mediaPlayer.getRate();
        }
        return 1.0d;
    }

    @Override // og.i0
    public final List<d> l(int i10) {
        MediaPlayer.TrackDescription[] audioTracks;
        MediaPlayer.TrackDescription[] videoTracks;
        MediaPlayer mediaPlayer;
        MediaPlayer.TrackDescription[] spuTracks;
        int i11 = 0;
        List<d> listX0 = null;
        if (i10 == 1) {
            MediaPlayer mediaPlayer2 = this.f37669t;
            if (mediaPlayer2 != null && (audioTracks = mediaPlayer2.getAudioTracks()) != null) {
                ArrayList arrayList = new ArrayList(audioTracks.length);
                int length = audioTracks.length;
                while (i11 < length) {
                    MediaPlayer.TrackDescription trackDescription = audioTracks[i11];
                    arrayList.add(new d(trackDescription.f30740id, trackDescription.name, 12, (String) null));
                    i11++;
                }
                listX0 = s.x0(arrayList);
            }
        } else if (i10 == 2) {
            MediaPlayer mediaPlayer3 = this.f37669t;
            if (mediaPlayer3 != null && (videoTracks = mediaPlayer3.getVideoTracks()) != null) {
                ArrayList arrayList2 = new ArrayList(videoTracks.length);
                int length2 = videoTracks.length;
                while (i11 < length2) {
                    MediaPlayer.TrackDescription trackDescription2 = videoTracks[i11];
                    arrayList2.add(new d(trackDescription2.f30740id, trackDescription2.name, 12, (String) null));
                    i11++;
                }
                listX0 = s.x0(arrayList2);
            }
        } else if (i10 == 3 && (mediaPlayer = this.f37669t) != null && (spuTracks = mediaPlayer.getSpuTracks()) != null) {
            ArrayList arrayList3 = new ArrayList(spuTracks.length);
            int length3 = spuTracks.length;
            while (i11 < length3) {
                MediaPlayer.TrackDescription trackDescription3 = spuTracks[i11];
                arrayList3.add(new d(trackDescription3.f30740id, trackDescription3.name, 12, (String) null));
                i11++;
            }
            listX0 = s.x0(arrayList3);
        }
        return listX0 == null ? dc.u.f21755a : listX0;
    }

    @Override // og.i0
    public final i0.c m() {
        return this.u;
    }

    @Override // org.videolan.libvlc.interfaces.AbstractVLCEvent.Listener
    public final void onEvent(AbstractVLCEvent abstractVLCEvent) {
        MediaPlayer.Event event = (MediaPlayer.Event) abstractVLCEvent;
        i0.c cVar = i0.c.f30026c;
        switch (event.type) {
            case 256:
                n nVar = g0.f588c;
                break;
            case 257:
            case 263:
            case 264:
            case 271:
            case XmlConsts.XML_V_11 /* 272 */:
            case 275:
            default:
                n nVar2 = g0.f588c;
                break;
            case MediaPlayer.Event.Opening /* 258 */:
                n nVar3 = g0.f588c;
                break;
            case MediaPlayer.Event.Buffering /* 259 */:
                n nVar4 = g0.f588c;
                i0.c cVar2 = i0.c.f30025b;
                this.u = cVar2;
                this.f37670v = (int) event.getBuffering();
                if (this.f37670v < 100) {
                    cVar = cVar2;
                }
                this.u = cVar;
                break;
            case MediaPlayer.Event.Playing /* 260 */:
                n nVar5 = g0.f588c;
                this.u = cVar;
                this.f37671w = false;
                break;
            case MediaPlayer.Event.Paused /* 261 */:
                this.f37671w = true;
                break;
            case MediaPlayer.Event.Stopped /* 262 */:
                n nVar6 = g0.f588c;
                break;
            case MediaPlayer.Event.EndReached /* 265 */:
                n nVar7 = g0.f588c;
                this.u = i0.c.f30027d;
                this.f29996a.f29189a.y("ended", true);
                break;
            case MediaPlayer.Event.EncounteredError /* 266 */:
                n nVar8 = g0.f588c;
                MediaPlayer mediaPlayer = this.f37669t;
                if (mediaPlayer != null) {
                    mediaPlayer.stop();
                }
                PlayerActivity playerActivity = this.f29996a.f29189a;
                int i10 = PlayerActivity.O;
                playerActivity.y(null, false);
                break;
            case MediaPlayer.Event.TimeChanged /* 267 */:
                n nVar9 = g0.f588c;
                break;
            case MediaPlayer.Event.PositionChanged /* 268 */:
                n nVar10 = g0.f588c;
                break;
            case MediaPlayer.Event.SeekableChanged /* 269 */:
                event.getSeekable();
                break;
            case 270:
                this.f37673y = event.getPausable();
                break;
            case MediaPlayer.Event.LengthChanged /* 273 */:
                n nVar11 = g0.f588c;
                break;
            case MediaPlayer.Event.Vout /* 274 */:
                n nVar12 = g0.f588c;
                u(false);
                Integer num = -1;
                long jLongValue = num.longValue();
                b bVar = new b(this);
                if (jLongValue > 0) {
                    ((Handler) g0.f588c.getValue()).postDelayed(bVar, jLongValue);
                } else {
                    ((Handler) g0.f588c.getValue()).post(bVar);
                }
                break;
            case MediaPlayer.Event.ESAdded /* 276 */:
                n nVar13 = g0.f588c;
                event.getEsChangedType();
                break;
            case MediaPlayer.Event.ESDeleted /* 277 */:
                n nVar14 = g0.f588c;
                event.getEsChangedType();
                break;
            case MediaPlayer.Event.ESSelected /* 278 */:
                n nVar15 = g0.f588c;
                break;
        }
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.OnNewVideoLayoutListener
    public final void onNewVideoLayout(IVLCVout iVLCVout, int i10, int i11, int i12, int i13, int i14, int i15) {
        if (i10 == i11 && i10 == 0) {
            return;
        }
        this.f30002g = i10;
        this.f30003h = i11;
        this.f30004i = i12;
        this.j = i13;
        this.f30005k = i14;
        this.f30006l = i15;
        a();
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.Callback
    public final void onSurfacesCreated(IVLCVout iVLCVout) {
    }

    @Override // org.videolan.libvlc.interfaces.IVLCVout.Callback
    public final void onSurfacesDestroyed(IVLCVout iVLCVout) {
    }

    @Override // og.i0
    public final boolean q() {
        return this.f37671w;
    }

    @Override // og.i0
    public final boolean r() {
        return this.f37669t != null;
    }

    @Override // og.i0
    public final void s() {
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            e2.f761a.getClass();
            e2.f764d.getClass();
            mediaPlayer.setVolume(p2.g());
        }
    }

    @Override // og.i0
    public final void t() {
        n nVar = hg.b.f24012a;
        MediaPlayer mediaPlayer = this.f37669t;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
        }
        r rVar = r.f5602a;
    }

    @Override // og.i0
    public final void w(boolean z10) {
        MediaPlayer mediaPlayer;
        if (z10 || (mediaPlayer = this.f37669t) == null || !mediaPlayer.isPlaying()) {
            super.w(z10);
            MediaPlayer mediaPlayer2 = this.f37669t;
            if (mediaPlayer2 != null) {
                mediaPlayer2.play();
            }
        }
    }

    @Override // og.i0
    public final boolean y(final String str) {
        if (this.f37668s == null) {
            return false;
        }
        this.f30007m = "unknown";
        final MediaPlayer mediaPlayer = this.f37669t;
        this.f37669t = null;
        final int iIncrementAndGet = this.f37674z.incrementAndGet();
        final MediaPlayer mediaPlayer2 = new MediaPlayer(this.f37668s);
        try {
            mediaPlayer2.setEventListener((MediaPlayer.EventListener) this);
            IVLCVout vLCVout = mediaPlayer2.getVLCVout();
            if (!vLCVout.areViewsAttached()) {
                vLCVout.setVideoView(this.f29998c);
                this.f37667r.setZOrderMediaOverlay(true);
                this.f37667r.getHolder().setFormat(-2);
                if (((int) g3.P3.t(true)) >= 0) {
                    vLCVout.setSubtitlesView(this.f37667r);
                }
                vLCVout.setWindowSize(a4.b.l(this.f30000e), a4.b.l(this.f30001f));
                vLCVout.addCallback(this);
                vLCVout.attachViews(this);
            }
        } catch (Exception e10) {
            b0.b(e10);
        }
        this.f37673y = true;
        pc.a aVar = new pc.a() { // from class: zg.a
            @Override // pc.a
            public final Object invoke() {
                int iG;
                MediaPlayer mediaPlayer3 = mediaPlayer;
                int i10 = iIncrementAndGet;
                c cVar = this;
                MediaPlayer mediaPlayer4 = mediaPlayer2;
                String str2 = str;
                if (mediaPlayer3 != null) {
                    mediaPlayer3.stop();
                }
                if (mediaPlayer3 != null) {
                    mediaPlayer3.release();
                }
                if (i10 != cVar.f37674z.get()) {
                    mediaPlayer4.release();
                    return r.f5602a;
                }
                cVar.f37669t = mediaPlayer4;
                Media media = new Media(cVar.f37668s, Uri.parse(str2));
                String str3 = cVar.f37672x;
                if (str3 != null) {
                    media.addOption(":http-user-agent=".concat(str3));
                }
                mediaPlayer4.setMedia(media);
                mediaPlayer4.play();
                if (g3.f26746s1.l(true)) {
                    e2.f761a.getClass();
                    e2.f764d.getClass();
                    iG = p2.g();
                } else {
                    iG = 100;
                }
                mediaPlayer4.setVolume(iG);
                return r.f5602a;
            }
        };
        n nVar = hg.b.f24012a;
        aVar.invoke();
        return true;
    }

    @Override // og.i0
    public final void z(boolean z10) {
        super.z(z10);
        if (!z10) {
            MediaPlayer mediaPlayer = this.f37669t;
            if (mediaPlayer != null) {
                mediaPlayer.play();
            }
            this.f37671w = false;
            return;
        }
        if (this.f37673y) {
            MediaPlayer mediaPlayer2 = this.f37669t;
            if (mediaPlayer2 != null) {
                mediaPlayer2.pause();
            }
            this.f37671w = true;
        }
    }
}
