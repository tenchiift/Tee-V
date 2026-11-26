package tg;

import ag.g0;
import android.media.MediaPlayer;
import android.net.Uri;
import android.os.Build;
import android.os.PersistableBundle;
import android.view.SurfaceView;
import android.widget.VideoView;
import cc.n;
import cc.o;
import cc.r;
import java.util.HashMap;
import og.a0;
import og.m;

/* JADX INFO: loaded from: classes4.dex */
public final class e extends h {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public MediaPlayer f34455h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public boolean f34456i;

    @Override // tg.h
    public final void a() {
    }

    @Override // tg.h
    public final void b() {
    }

    @Override // tg.h
    public final Integer c() {
        MediaPlayer.TrackInfo[] trackInfo;
        MediaPlayer mediaPlayer = this.f34455h;
        if (mediaPlayer == null || (trackInfo = mediaPlayer.getTrackInfo()) == null) {
            return null;
        }
        int i10 = 0;
        for (MediaPlayer.TrackInfo trackInfo2 : trackInfo) {
            if (trackInfo2.getTrackType() == 2) {
                i10++;
            }
        }
        return Integer.valueOf(i10);
    }

    @Override // tg.h
    public final void d() {
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.stopPlayback();
        }
    }

    @Override // tg.h
    public final void e() {
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.pause();
        }
    }

    @Override // tg.h
    public final void f() {
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.start();
        }
    }

    @Override // tg.h
    public final o<Integer, Integer, Double> g() {
        MediaPlayer mediaPlayer;
        PersistableBundle metrics;
        try {
            MediaPlayer mediaPlayer2 = this.f34455h;
            if (mediaPlayer2 != null) {
                int videoWidth = mediaPlayer2.getVideoWidth();
                MediaPlayer mediaPlayer3 = this.f34455h;
                if (mediaPlayer3 != null) {
                    int videoHeight = mediaPlayer3.getVideoHeight();
                    Integer numValueOf = (Build.VERSION.SDK_INT < 26 || (mediaPlayer = this.f34455h) == null || (metrics = mediaPlayer.getMetrics()) == null) ? null : Integer.valueOf(metrics.getInt("android.media.mediaplayer.frames"));
                    return new o(Integer.valueOf(videoWidth), Integer.valueOf(videoHeight), (numValueOf == null || numValueOf.intValue() <= 20) ? null : Double.valueOf(numValueOf.intValue()));
                }
            }
        } catch (Exception unused) {
        }
        return null;
    }

    @Override // tg.h
    public final void i(String str, ng.e eVar) {
        String strJ;
        n nVar = g0.f588c;
        SurfaceView surfaceView = this.f34463c;
        if (surfaceView != null) {
            surfaceView.setVisibility(8);
        }
        try {
            VideoView videoView = this.f34464d;
            if (videoView != null) {
                videoView.stopPlayback();
            }
        } catch (Exception unused) {
        }
        m mVarA = a0.a(eVar);
        HashMap map = new HashMap();
        map.put("User-Agent", qg.e.a(mVarA, null, null, eVar, null));
        if (mVarA != null && (strJ = mVarA.j(eVar)) != null) {
            map.put("Referer", strJ);
        }
        VideoView videoView2 = this.f34464d;
        if (videoView2 != null) {
            videoView2.setVideoURI(Uri.parse(str), map);
        }
        VideoView videoView3 = this.f34464d;
        if (videoView3 != null) {
            videoView3.setOnPreparedListener(new MediaPlayer.OnPreparedListener() { // from class: tg.c
                @Override // android.media.MediaPlayer.OnPreparedListener
                public final void onPrepared(MediaPlayer mediaPlayer) {
                    e eVar2 = this.f34453a;
                    eVar2.f34455h = mediaPlayer;
                    if (eVar2.f34465e) {
                        mediaPlayer.setVolume(0.0f, 0.0f);
                        eVar2.f34456i = true;
                    }
                    pc.a<r> aVar = eVar2.f34462b;
                    if (aVar != null) {
                        aVar.invoke();
                    }
                }
            });
        }
        VideoView videoView4 = this.f34464d;
        if (videoView4 != null) {
            videoView4.setOnErrorListener(new MediaPlayer.OnErrorListener() { // from class: tg.d
                @Override // android.media.MediaPlayer.OnErrorListener
                public final boolean onError(MediaPlayer mediaPlayer, int i10, int i11) {
                    n nVar2 = g0.f588c;
                    this.f34454a.h(true);
                    return true;
                }
            });
        }
        VideoView videoView5 = this.f34464d;
        if (videoView5 != null) {
            videoView5.start();
        }
    }

    @Override // tg.h
    public final void j() {
        try {
            VideoView videoView = this.f34464d;
            if (videoView != null) {
                videoView.stopPlayback();
            }
        } catch (Exception unused) {
        }
    }

    @Override // tg.h
    public final boolean k() {
        return true;
    }

    @Override // tg.h
    public final void l() {
        boolean z10 = this.f34456i;
        boolean z11 = !z10;
        this.f34456i = z11;
        if (z10) {
            MediaPlayer mediaPlayer = this.f34455h;
            if (mediaPlayer != null) {
                mediaPlayer.setVolume(1.0f, 1.0f);
                return;
            }
            return;
        }
        if (!z11) {
            throw new cc.h();
        }
        MediaPlayer mediaPlayer2 = this.f34455h;
        if (mediaPlayer2 != null) {
            mediaPlayer2.setVolume(0.0f, 0.0f);
        }
    }

    @Override // tg.h
    public final void m(float f10) {
        this.f34456i = f10 < 0.01f;
        MediaPlayer mediaPlayer = this.f34455h;
        if (mediaPlayer != null) {
            mediaPlayer.setVolume(f10, f10);
        }
    }
}
