package tg;

import ag.g0;
import android.net.Uri;
import android.widget.VideoView;
import androidx.appcompat.widget.a0;
import androidx.appcompat.widget.y;
import cc.n;
import cc.o;
import org.videolan.libvlc.LibVLC;
import org.videolan.libvlc.Media;
import org.videolan.libvlc.MediaPlayer;
import org.videolan.libvlc.interfaces.IMedia;
import org.videolan.libvlc.interfaces.IVLCVout;

/* JADX INFO: loaded from: classes4.dex */
public final class f extends h {
    public static final /* synthetic */ int j = 0;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public LibVLC f34457h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public MediaPlayer f34458i;

    @Override // tg.h
    public final void a() {
        n nVar = hg.b.f24012a;
        hg.b.d(this.f34461a, 0, qg.b.c(), new jg.f(this, 7));
    }

    @Override // tg.h
    public final void b() {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.release();
        }
        this.f34458i = null;
    }

    @Override // tg.h
    public final Integer c() {
        MediaPlayer.TrackDescription[] audioTracks;
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer == null || (audioTracks = mediaPlayer.getAudioTracks()) == null) {
            return null;
        }
        return Integer.valueOf(audioTracks.length);
    }

    @Override // tg.h
    public final void d() {
        IVLCVout vLCVout;
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
        }
        MediaPlayer mediaPlayer2 = this.f34458i;
        if (mediaPlayer2 == null || (vLCVout = mediaPlayer2.getVLCVout()) == null) {
            return;
        }
        vLCVout.detachViews();
    }

    @Override // tg.h
    public final void e() {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.pause();
        }
    }

    @Override // tg.h
    public final void f() {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.play();
        }
    }

    @Override // tg.h
    public final o<Integer, Integer, Double> g() {
        IMedia.VideoTrack currentVideoTrack;
        int i10;
        MediaPlayer mediaPlayer = this.f34458i;
        Double dValueOf = null;
        if (mediaPlayer == null || (currentVideoTrack = mediaPlayer.getCurrentVideoTrack()) == null) {
            return null;
        }
        int i11 = currentVideoTrack.frameRateDen;
        if (i11 > 0 && (i10 = currentVideoTrack.frameRateNum) > 0) {
            dValueOf = Double.valueOf(((double) i10) / ((double) i11));
        }
        return new o(Integer.valueOf(currentVideoTrack.width), Integer.valueOf(currentVideoTrack.height), dValueOf);
    }

    @Override // tg.h
    public final void i(String str, ng.e eVar) {
        MediaPlayer mediaPlayer;
        if (this.f34457h == null) {
            return;
        }
        n nVar = g0.f588c;
        VideoView videoView = this.f34464d;
        if (videoView != null) {
            videoView.setVisibility(8);
        }
        MediaPlayer mediaPlayer2 = this.f34458i;
        IVLCVout vLCVout = mediaPlayer2 != null ? mediaPlayer2.getVLCVout() : null;
        if (vLCVout != null && !vLCVout.areViewsAttached()) {
            vLCVout.setVideoView(this.f34463c);
            vLCVout.attachViews(new a0());
        }
        MediaPlayer mediaPlayer3 = this.f34458i;
        if (mediaPlayer3 != null) {
            mediaPlayer3.stop();
        }
        String strA = qg.e.a(og.a0.a(eVar), null, null, eVar, y.e("VLC/", hg.b.e()));
        Media media = new Media(this.f34457h, Uri.parse(str));
        media.addOption(":http-user-agent=" + strA);
        MediaPlayer mediaPlayer4 = this.f34458i;
        if (mediaPlayer4 != null) {
            mediaPlayer4.setMedia(media);
        }
        MediaPlayer mediaPlayer5 = this.f34458i;
        if (mediaPlayer5 != null) {
            mediaPlayer5.play();
        }
        if (!this.f34465e || (mediaPlayer = this.f34458i) == null) {
            return;
        }
        mediaPlayer.setVolume(0);
    }

    @Override // tg.h
    public final void j() {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.stop();
        }
    }

    @Override // tg.h
    public final void l() {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer == null || mediaPlayer.getVolume() != 0) {
            MediaPlayer mediaPlayer2 = this.f34458i;
            if (mediaPlayer2 != null) {
                mediaPlayer2.setVolume(0);
                return;
            }
            return;
        }
        MediaPlayer mediaPlayer3 = this.f34458i;
        if (mediaPlayer3 != null) {
            mediaPlayer3.setVolume(100);
        }
    }

    @Override // tg.h
    public final void m(float f10) {
        MediaPlayer mediaPlayer = this.f34458i;
        if (mediaPlayer != null) {
            mediaPlayer.setVolume((int) (f10 * 100));
        }
    }
}
