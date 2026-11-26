package pg;

import ag.g0;
import ag.h0;
import ag.z;
import ah.e2;
import ah.p2;
import android.media.MediaPlayer;
import android.media.PlaybackParams;
import android.media.SyncParams;
import android.media.TimedText;
import android.net.Uri;
import android.os.Build;
import android.os.Handler;
import android.os.PersistableBundle;
import android.util.Base64;
import android.view.SurfaceView;
import android.widget.FrameLayout;
import com.google.android.exoplayer.text.SubtitleLayout;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.io.UnsupportedEncodingException;
import java.lang.ref.WeakReference;
import java.net.URLDecoder;
import java.nio.charset.Charset;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import kg.g3;
import og.a0;
import og.i0;
import pg.w.a;
import studio.scillarium.ottnavigator.ui.views.SafeVideoView;

/* JADX INFO: loaded from: classes4.dex */
public final class w extends i0 {

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public MediaPlayer f31076r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public final SafeVideoView f31077s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public String f31078t;
    public Object u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f31079v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f31080w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public boolean f31081x;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                w.this.f29996a.f29189a.z();
            } catch (Exception e10) {
                g0.b(e10, null);
            }
        }
    }

    public w(nh.u uVar) {
        SurfaceView surfaceView;
        FrameLayout frameLayout = ((nh.u.b) uVar.f29212z.getValue()).f29214b;
        cc.n nVar = uVar.f29212z;
        nh.u.b bVar = (nh.u.b) nVar.getValue();
        SafeVideoView safeVideoView = bVar.f29219g;
        if (safeVideoView == null) {
            safeVideoView = new SafeVideoView(bVar.f29213a, null, 6);
            FrameLayout frameLayout2 = bVar.f29214b;
            FrameLayout.LayoutParams layoutParams = new FrameLayout.LayoutParams(-1, -1);
            layoutParams.gravity = 17;
            cc.r rVar = cc.r.f5602a;
            frameLayout2.addView(safeVideoView, layoutParams);
            bVar.f29219g = safeVideoView;
        }
        super(uVar, frameLayout, safeVideoView);
        nh.u.b bVar2 = (nh.u.b) nVar.getValue();
        WeakReference<SurfaceView> weakReference = bVar2.f29215c;
        if (weakReference != null && (surfaceView = weakReference.get()) != null) {
            bVar2.f29214b.removeView(surfaceView);
        }
        bVar2.f29215c = null;
        bVar2.c();
        bVar2.f29217e.setVisibility(8);
        SafeVideoView safeVideoView2 = bVar2.f29219g;
        if (safeVideoView2 != null) {
            safeVideoView2.setVisibility(0);
        }
        SubtitleLayout subtitleLayout = bVar2.f29220h;
        if (subtitleLayout != null) {
            subtitleLayout.setVisibility(8);
        }
        this.f31077s = safeVideoView;
        this.u = dc.v.f21756a;
    }

    @Override // og.i0
    public final void A(long j) {
        MediaPlayer mediaPlayer = this.f31076r;
        if (mediaPlayer != null) {
            mediaPlayer.seekTo((int) (j - this.f29996a.f29194f));
        }
    }

    @Override // og.i0
    public final void B(String str) throws UnsupportedEncodingException {
        y(str);
    }

    @Override // og.i0
    public final void E(int i10, int i11) {
        MediaPlayer mediaPlayer = this.f31076r;
        if (mediaPlayer != null) {
            mediaPlayer.selectTrack(i11);
        }
    }

    @Override // og.i0
    public final void G(double d10) {
        MediaPlayer mediaPlayer;
        if (Build.VERSION.SDK_INT < 23 || (mediaPlayer = this.f31076r) == null) {
            return;
        }
        PlaybackParams playbackParams = mediaPlayer.getPlaybackParams();
        playbackParams.setSpeed((float) d10);
        mediaPlayer.setPlaybackParams(playbackParams);
    }

    @Override // og.i0
    public final void H() {
        this.f31077s.stopPlayback();
    }

    @Override // og.i0
    public final qg.a I() {
        MediaPlayer.TrackInfo[] trackInfo;
        MediaPlayer mediaPlayer;
        int selectedTrack;
        cc.j jVar = new cc.j(Integer.valueOf(this.f30002g), Integer.valueOf(this.f30003h));
        Integer numValueOf = null;
        if (Build.VERSION.SDK_INT >= 23) {
            try {
                MediaPlayer mediaPlayer2 = this.f31076r;
                if (mediaPlayer2 != null && (trackInfo = mediaPlayer2.getTrackInfo()) != null && (mediaPlayer = this.f31076r) != null && (selectedTrack = mediaPlayer.getSelectedTrack(2)) >= 0 && selectedTrack < trackInfo.length && trackInfo[selectedTrack].getFormat() != null && trackInfo[selectedTrack].getFormat().containsKey("channel-count")) {
                    numValueOf = Integer.valueOf(trackInfo[selectedTrack].getFormat().getInteger("channel-count"));
                }
            } catch (Exception unused) {
            }
        }
        Integer num = numValueOf;
        double dG = g();
        nh.u uVar = this.f29996a;
        return new qg.a(jVar, null, Double.valueOf(dG), num, Integer.valueOf(uVar.f29208v), Integer.valueOf(uVar.f29209w), Integer.valueOf(uVar.u), 898);
    }

    @Override // og.i0
    public final void J() {
        boolean z10 = this.f31079v;
        boolean z11 = !z10;
        this.f31079v = z11;
        if (z10) {
            MediaPlayer mediaPlayer = this.f31076r;
            if (mediaPlayer != null) {
                mediaPlayer.setVolume(1.0f, 1.0f);
                return;
            }
            return;
        }
        if (!z11) {
            throw new cc.h();
        }
        MediaPlayer mediaPlayer2 = this.f31076r;
        if (mediaPlayer2 != null) {
            mediaPlayer2.setVolume(0.0f, 0.0f);
        }
    }

    @Override // og.i0
    public final boolean K(nh.u uVar) {
        z<String, String> zVar;
        if (this.f31081x) {
            return false;
        }
        a0 a0Var = a0.f29882a;
        og.m mVarA = a0.a(uVar.f29190b);
        String strD = null;
        this.f31078t = mVarA != null ? mVarA.j(uVar.f29190b) : null;
        cc.n nVar = ag.k.f605a;
        if (mVarA != null) {
            a0.a aVar = mVarA.f30064a;
            if (aVar == null) {
                aVar = null;
            }
            if (aVar != null && (zVar = aVar.f29897m) != null) {
                strD = zVar.d("http");
            }
        }
        this.u = ag.k.j(strD);
        return true;
    }

    @Override // og.i0
    public final void b() {
        this.f31081x = false;
    }

    @Override // og.i0
    public final void c() {
        this.f31076r = null;
    }

    @Override // og.i0
    public final int e() {
        return this.f31077s.getBufferPercentage();
    }

    @Override // og.i0
    public final long f() {
        try {
            MediaPlayer mediaPlayer = this.f31076r;
            if (mediaPlayer != null) {
                return mediaPlayer.getCurrentPosition();
            }
            return 0L;
        } catch (Exception unused) {
            return 0L;
        }
    }

    @Override // og.i0
    public final double g() {
        PersistableBundle metrics;
        SyncParams syncParams;
        Double dValueOf = null;
        if (Build.VERSION.SDK_INT >= 26) {
            try {
                MediaPlayer mediaPlayer = this.f31076r;
                Object obj = (mediaPlayer == null || (metrics = mediaPlayer.getMetrics()) == null) ? null : metrics.get("android.media.mediaplayer.frames");
                Integer num = obj instanceof Integer ? (Integer) obj : null;
                Double dValueOf2 = num != null ? Double.valueOf(num.intValue()) : null;
                if (dValueOf2 != null) {
                    return dValueOf2.doubleValue();
                }
            } catch (Exception unused) {
            }
        }
        if (Build.VERSION.SDK_INT < 23) {
            return 0.0d;
        }
        try {
            MediaPlayer mediaPlayer2 = this.f31076r;
            if (mediaPlayer2 != null && (syncParams = mediaPlayer2.getSyncParams()) != null) {
                dValueOf = Double.valueOf(syncParams.getFrameRate());
            }
            if (dValueOf != null) {
                return dValueOf.doubleValue();
            }
            return 0.0d;
        } catch (Exception unused2) {
            return 0.0d;
        }
    }

    @Override // og.i0
    public final double k() {
        PlaybackParams playbackParams;
        if (Build.VERSION.SDK_INT >= 23) {
            try {
                MediaPlayer mediaPlayer = this.f31076r;
                if (mediaPlayer != null && (playbackParams = mediaPlayer.getPlaybackParams()) != null) {
                    return playbackParams.getSpeed();
                }
            } catch (Exception unused) {
            }
        }
        return 1.0d;
    }

    @Override // og.i0
    public final List<qg.d> l(int i10) {
        MediaPlayer.TrackInfo[] trackInfo;
        int i11;
        try {
            MediaPlayer mediaPlayer = this.f31076r;
            trackInfo = mediaPlayer != null ? mediaPlayer.getTrackInfo() : null;
        } catch (Exception e10) {
            g0.b(e10, null);
        }
        if (trackInfo == null) {
            return dc.u.f21755a;
        }
        int i12 = -1;
        if (i10 == 1) {
            i11 = -1;
            i12 = 2;
        } else if (i10 == 2) {
            i11 = -1;
            i12 = 1;
        } else if (i10 != 3) {
            i11 = -1;
        } else {
            i11 = 4;
            i12 = 3;
        }
        ArrayList arrayList = new ArrayList();
        int length = trackInfo.length;
        for (int i13 = 0; i13 < length; i13++) {
            MediaPlayer.TrackInfo trackInfo2 = trackInfo[i13];
            if (trackInfo2.getTrackType() == i12 || trackInfo2.getTrackType() == i11) {
                String language = trackInfo2.getLanguage();
                Object format = trackInfo2.getFormat();
                if (format == null) {
                    format = "";
                }
                arrayList.add(new qg.d(i13, language + " " + format, 12, (String) null));
            }
        }
        return arrayList;
    }

    @Override // og.i0
    public final i0.c m() {
        if (this.f31077s.isPlaying()) {
            return i0.c.f30026c;
        }
        return this.f31080w ? i0.c.f30025b : i0.c.f30024a;
    }

    @Override // og.i0
    public final boolean q() {
        return !this.f31077s.isPlaying();
    }

    @Override // og.i0
    public final boolean r() {
        return this.f31076r != null;
    }

    @Override // og.i0
    public final void s() {
        e2.f761a.getClass();
        e2.f764d.getClass();
        float fG = p2.g() / 100.0f;
        MediaPlayer mediaPlayer = this.f31076r;
        if (mediaPlayer != null) {
            mediaPlayer.setVolume(fG, fG);
        }
    }

    @Override // og.i0
    public final void t() {
        this.f31077s.stopPlayback();
    }

    @Override // og.i0
    public final void w(boolean z10) {
        if (z10 || !this.f31077s.isPlaying()) {
            super.w(z10);
        }
    }

    @Override // og.i0
    public final boolean y(String str) throws UnsupportedEncodingException {
        String strE;
        cc.n nVar = g0.f588c;
        SafeVideoView safeVideoView = this.f31077s;
        safeVideoView.stopPlayback();
        this.f30007m = "unknown";
        HashMap map = new HashMap();
        map.putAll(this.u);
        a0 a0Var = a0.f29882a;
        nh.u uVar = this.f29996a;
        map.put("User-Agent", qg.e.a(a0.a(uVar.f29190b), null, null, uVar.f29190b, null));
        String str2 = this.f31078t;
        if (str2 != null) {
            map.put("Referer", str2);
        }
        String userInfo = Uri.parse(str).getUserInfo();
        if (userInfo != null && (strE = h0.E(userInfo)) != null) {
            String strDecode = URLDecoder.decode(strE, "UTF-8");
            Charset charset = xc.a.f36811b;
            map.put("Authorization", "Basic ".concat(new String(Base64.encode(strDecode.getBytes(charset), 0), charset)));
        }
        safeVideoView.setVideoURI(Uri.parse(str), map);
        safeVideoView.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: pg.r
            @Override // android.media.MediaPlayer.OnPreparedListener
            public final void onPrepared(MediaPlayer mediaPlayer) {
                final w wVar = this.f31071a;
                wVar.f31076r = mediaPlayer;
                wVar.f30002g = mediaPlayer.getVideoWidth();
                int videoHeight = mediaPlayer.getVideoHeight();
                wVar.f30003h = videoHeight;
                wVar.f30004i = wVar.f30002g;
                wVar.j = videoHeight;
                wVar.f30006l = 1;
                wVar.f30005k = 1;
                wVar.a();
                if (((int) g3.P3.t(true)) >= 0) {
                    mediaPlayer.setOnTimedTextListener(new MediaPlayer.OnTimedTextListener() { // from class: pg.v
                        @Override // android.media.MediaPlayer.OnTimedTextListener
                        public final void onTimedText(MediaPlayer mediaPlayer2, TimedText timedText) {
                            nh.u uVar2 = wVar.f29996a;
                            String strE2 = h0.E(timedText != null ? timedText.getText() : null);
                            if (strE2 == null) {
                                strE2 = "";
                            }
                            if (strE2.length() > 0) {
                                ((nh.u.b) uVar2.f29212z.getValue()).a().b(Collections.singletonList(new xg.e(strE2, null, 30)));
                            } else {
                                ((nh.u.b) uVar2.f29212z.getValue()).a().a();
                            }
                        }
                    });
                }
            }
        });
        safeVideoView.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: pg.s
            @Override // android.media.MediaPlayer.OnErrorListener
            public final boolean onError(MediaPlayer mediaPlayer, int i10, int i11) {
                String str3;
                w wVar = this.f31072a;
                String str4 = aw.f3do;
                if (i10 == 1) {
                    str3 = "unspecified";
                } else if (i10 != 100) {
                    str3 = i10 != 200 ? aw.f3do : "not valid progressive";
                } else {
                    wVar.f31081x = true;
                    str3 = "server died";
                }
                String str5 = i10 + " (" + str3 + ")";
                if (i11 == -2147483647) {
                    str4 = "system error";
                } else if (i11 == -1010) {
                    str4 = "not supported";
                } else if (i11 == -1007) {
                    str4 = "malformed stream";
                } else if (i11 == -1004) {
                    str4 = "network io error";
                } else if (i11 == -110) {
                    str4 = "timeout";
                }
                String str6 = i11 + " + (" + str4 + ")";
                cc.n nVar2 = g0.f588c;
                wVar.f29996a.f29189a.y(a9.a.e("media error ", str5, " ", str6), false);
                return true;
            }
        });
        safeVideoView.setOnInfoListener(new MediaPlayer.OnInfoListener() { // from class: pg.t
            @Override // android.media.MediaPlayer.OnInfoListener
            public final boolean onInfo(MediaPlayer mediaPlayer, int i10, int i11) {
                w wVar = this.f31073a;
                nh.u uVar2 = wVar.f29996a;
                if (i10 == 3) {
                    wVar.u(false);
                    cc.n nVar2 = g0.f588c;
                    Integer num = -1;
                    long jLongValue = num.longValue();
                    w.a aVar = wVar.new a();
                    if (jLongValue <= 0) {
                        ((Handler) g0.f588c.getValue()).post(aVar);
                        return true;
                    }
                    ((Handler) g0.f588c.getValue()).postDelayed(aVar, jLongValue);
                    return true;
                }
                if (i10 == 701) {
                    wVar.f31080w = true;
                    return true;
                }
                if (i10 == 702) {
                    wVar.f31080w = false;
                    return true;
                }
                if (i10 == 804) {
                    cc.n nVar3 = g0.f588c;
                    uVar2.f29189a.y("audio stop", false);
                    return true;
                }
                if (i10 != 805) {
                    return true;
                }
                cc.n nVar4 = g0.f588c;
                uVar2.f29189a.y("video stop", false);
                return true;
            }
        });
        safeVideoView.setOnCompletionListener(new MediaPlayer.OnCompletionListener() { // from class: pg.u
            @Override // android.media.MediaPlayer.OnCompletionListener
            public final void onCompletion(MediaPlayer mediaPlayer) {
                cc.n nVar2 = g0.f588c;
                this.f31074a.f29996a.f29189a.y(null, true);
            }
        });
        ((nh.u.b) uVar.f29212z.getValue()).a().a();
        safeVideoView.start();
        return true;
    }

    @Override // og.i0
    public final void z(boolean z10) {
        super.z(z10);
        SafeVideoView safeVideoView = this.f31077s;
        if (z10) {
            safeVideoView.pause();
        } else {
            safeVideoView.start();
        }
    }
}
