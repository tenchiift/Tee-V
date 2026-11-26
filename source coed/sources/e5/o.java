package e5;

import android.media.AudioTrack;
import android.os.SystemClock;
import d7.j0;
import java.lang.reflect.Method;

/* JADX INFO: loaded from: classes.dex */
public final class o {
    public long A;
    public long B;
    public long C;
    public boolean D;
    public long E;
    public long F;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final t.f f22232a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long[] f22233b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public AudioTrack f22234c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f22235d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f22236e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public n f22237f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f22238g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public boolean f22239h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public long f22240i;
    public float j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f22241k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public long f22242l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public long f22243m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public Method f22244n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public long f22245o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean f22246p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean f22247q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f22248r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f22249s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f22250t;
    public long u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f22251v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f22252w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f22253x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f22254y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f22255z;

    public o(t.f fVar) {
        this.f22232a = fVar;
        if (j0.f21513a >= 18) {
            try {
                this.f22244n = AudioTrack.class.getMethod("getLatency", null);
            } catch (NoSuchMethodException unused) {
            }
        }
        this.f22233b = new long[10];
    }

    public final long a() {
        AudioTrack audioTrack = this.f22234c;
        audioTrack.getClass();
        if (this.f22253x != -9223372036854775807L) {
            return Math.min(this.A, this.f22255z + ((((SystemClock.elapsedRealtime() * 1000) - this.f22253x) * ((long) this.f22238g)) / 1000000));
        }
        int playState = audioTrack.getPlayState();
        if (playState == 1) {
            return 0L;
        }
        long playbackHeadPosition = ((long) audioTrack.getPlaybackHeadPosition()) & 4294967295L;
        if (this.f22239h) {
            if (playState == 2 && playbackHeadPosition == 0) {
                this.u = this.f22249s;
            }
            playbackHeadPosition += this.u;
        }
        if (j0.f21513a <= 29) {
            if (playbackHeadPosition == 0 && this.f22249s > 0 && playState == 3) {
                if (this.f22254y == -9223372036854775807L) {
                    this.f22254y = SystemClock.elapsedRealtime();
                }
                return this.f22249s;
            }
            this.f22254y = -9223372036854775807L;
        }
        if (this.f22249s > playbackHeadPosition) {
            this.f22250t++;
        }
        this.f22249s = playbackHeadPosition;
        return playbackHeadPosition + (this.f22250t << 32);
    }

    public final boolean b(long j) {
        if (j > a()) {
            return true;
        }
        if (!this.f22239h) {
            return false;
        }
        AudioTrack audioTrack = this.f22234c;
        audioTrack.getClass();
        return audioTrack.getPlayState() == 2 && a() == 0;
    }

    public final void c(AudioTrack audioTrack, boolean z10, int i10, int i11, int i12) {
        this.f22234c = audioTrack;
        this.f22235d = i11;
        this.f22236e = i12;
        this.f22237f = new n(audioTrack);
        this.f22238g = audioTrack.getSampleRate();
        this.f22239h = z10 && j0.f21513a < 23 && (i10 == 5 || i10 == 6);
        boolean zD = j0.D(i10);
        this.f22247q = zD;
        this.f22240i = zD ? (((long) (i12 / i11)) * 1000000) / ((long) this.f22238g) : -9223372036854775807L;
        this.f22249s = 0L;
        this.f22250t = 0L;
        this.u = 0L;
        this.f22246p = false;
        this.f22253x = -9223372036854775807L;
        this.f22254y = -9223372036854775807L;
        this.f22248r = 0L;
        this.f22245o = 0L;
        this.j = 1.0f;
    }
}
