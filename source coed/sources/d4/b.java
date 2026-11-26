package d4;

import a1.h;
import android.media.AudioTimestamp;
import android.media.AudioTrack;
import android.media.PlaybackParams;
import android.os.ConditionVariable;
import android.os.SystemClock;
import android.util.Log;
import androidx.appcompat.widget.z;
import b5.r;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public long A;
    public long B;
    public float C;
    public byte[] D;
    public int E;
    public int F;
    public ByteBuffer G;
    public boolean H;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d4.a f21387a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ConditionVariable f21388b = new ConditionVariable(true);

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long[] f21389c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final C0211b f21390d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public AudioTrack f21391e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f21392f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public int f21393g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public int f21394h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f21395i;
    public int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f21396k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f21397l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f21398m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public long f21399n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public int f21400o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f21401p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f21402q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f21403r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f21404s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f21405t;
    public Method u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f21406v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f21407w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f21408x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public int f21409y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f21410z;

    public class a extends Thread {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ AudioTrack f21411a;

        public a(AudioTrack audioTrack) {
            this.f21411a = audioTrack;
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public final void run() {
            b bVar = b.this;
            AudioTrack audioTrack = this.f21411a;
            try {
                audioTrack.flush();
                audioTrack.release();
            } finally {
                bVar.f21388b.open();
            }
        }
    }

    /* JADX INFO: renamed from: d4.b$b, reason: collision with other inner class name */
    public static class C0211b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public AudioTrack f21413a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f21414b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f21415c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f21416d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public long f21417e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public long f21418f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public long f21419g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public long f21420h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public long f21421i;

        public final long a() {
            if (this.f21419g != -1) {
                return Math.min(this.f21421i, this.f21420h + ((((SystemClock.elapsedRealtime() * 1000) - this.f21419g) * ((long) this.f21415c)) / 1000000));
            }
            int playState = this.f21413a.getPlayState();
            if (playState == 1) {
                return 0L;
            }
            long playbackHeadPosition = ((long) this.f21413a.getPlaybackHeadPosition()) & 4294967295L;
            if (this.f21414b) {
                if (playState == 2 && playbackHeadPosition == 0) {
                    this.f21418f = this.f21416d;
                }
                playbackHeadPosition += this.f21418f;
            }
            if (this.f21416d > playbackHeadPosition) {
                this.f21417e++;
            }
            this.f21416d = playbackHeadPosition;
            return playbackHeadPosition + (this.f21417e << 32);
        }

        public float b() {
            return 1.0f;
        }

        public long c() {
            throw new UnsupportedOperationException();
        }

        public long d() {
            throw new UnsupportedOperationException();
        }

        public void e(AudioTrack audioTrack, boolean z10) {
            this.f21413a = audioTrack;
            this.f21414b = z10;
            this.f21419g = -1L;
            this.f21416d = 0L;
            this.f21417e = 0L;
            this.f21418f = 0L;
            if (audioTrack != null) {
                this.f21415c = audioTrack.getSampleRate();
            }
        }

        public void f(PlaybackParams playbackParams) {
            throw new UnsupportedOperationException();
        }

        public boolean g() {
            return false;
        }
    }

    public static class c extends C0211b {
        public final AudioTimestamp j = new AudioTimestamp();

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public long f21422k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public long f21423l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public long f21424m;

        @Override // d4.b.C0211b
        public final long c() {
            return this.f21424m;
        }

        @Override // d4.b.C0211b
        public final long d() {
            return this.j.nanoTime;
        }

        @Override // d4.b.C0211b
        public void e(AudioTrack audioTrack, boolean z10) {
            super.e(audioTrack, z10);
            this.f21422k = 0L;
            this.f21423l = 0L;
            this.f21424m = 0L;
        }

        @Override // d4.b.C0211b
        public final boolean g() {
            AudioTrack audioTrack = this.f21413a;
            AudioTimestamp audioTimestamp = this.j;
            boolean timestamp = audioTrack.getTimestamp(audioTimestamp);
            if (timestamp) {
                long j = audioTimestamp.framePosition;
                if (this.f21423l > j) {
                    this.f21422k++;
                }
                this.f21423l = j;
                this.f21424m = j + (this.f21422k << 32);
            }
            return timestamp;
        }
    }

    public static class d extends c {

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public PlaybackParams f21425n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public float f21426o;

        @Override // d4.b.C0211b
        public final float b() {
            return this.f21426o;
        }

        @Override // d4.b.c, d4.b.C0211b
        public final void e(AudioTrack audioTrack, boolean z10) {
            PlaybackParams playbackParams;
            super.e(audioTrack, z10);
            AudioTrack audioTrack2 = this.f21413a;
            if (audioTrack2 == null || (playbackParams = this.f21425n) == null) {
                return;
            }
            audioTrack2.setPlaybackParams(playbackParams);
        }

        @Override // d4.b.C0211b
        public final void f(PlaybackParams playbackParams) {
            PlaybackParams playbackParams2;
            if (playbackParams == null) {
                playbackParams = new PlaybackParams();
            }
            PlaybackParams playbackParamsAllowDefaults = playbackParams.allowDefaults();
            this.f21425n = playbackParamsAllowDefaults;
            this.f21426o = playbackParamsAllowDefaults.getSpeed();
            AudioTrack audioTrack = this.f21413a;
            if (audioTrack == null || (playbackParams2 = this.f21425n) == null) {
                return;
            }
            audioTrack.setPlaybackParams(playbackParams2);
        }
    }

    public static final class e extends Exception {
    }

    public static final class f extends Exception {
    }

    public b(d4.a aVar) {
        this.f21387a = aVar;
        if (r.f4539a >= 18) {
            try {
                this.u = AudioTrack.class.getMethod("getLatency", null);
            } catch (NoSuchMethodException unused) {
            }
        }
        int i10 = r.f4539a;
        if (i10 >= 23) {
            d dVar = new d();
            dVar.f21426o = 1.0f;
            this.f21390d = dVar;
        } else if (i10 >= 19) {
            this.f21390d = new c();
        } else {
            this.f21390d = new C0211b();
        }
        this.f21389c = new long[10];
        this.f21394h = 3;
        this.C = 1.0f;
        this.f21409y = 0;
    }

    /* JADX WARN: Code duplicated, block: B:101:0x01c9  */
    /* JADX WARN: Code duplicated, block: B:103:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:97:0x01c2  */
    public final int a(long j, int i10, int i11, ByteBuffer byteBuffer) throws f {
        ByteBuffer byteBufferAllocateDirect;
        int i12;
        int iWrite;
        int iLimit;
        int iPosition;
        int i13;
        byte[] bArr;
        int i14;
        int i15;
        boolean zE = e();
        C0211b c0211b = this.f21390d;
        if (zE && (this.f21391e.getPlayState() == 2 || (this.f21391e.getPlayState() == 1 && c0211b.a() != 0))) {
            return 0;
        }
        if (this.F != 0) {
            byteBufferAllocateDirect = byteBuffer;
            i12 = 0;
        } else {
            if (i11 == 0) {
                return 2;
            }
            int i16 = this.j;
            boolean z10 = i16 != this.f21395i;
            this.H = z10;
            if (z10) {
                h.f(i16 == 2);
                int i17 = this.f21395i;
                byteBufferAllocateDirect = this.G;
                if (i17 == Integer.MIN_VALUE) {
                    i15 = (i11 / 3) * 2;
                } else if (i17 == 3) {
                    i15 = i11 * 2;
                } else {
                    if (i17 != 1073741824) {
                        throw new IllegalStateException();
                    }
                    i15 = i11 / 2;
                }
                int i18 = i15;
                if (byteBufferAllocateDirect == null || byteBufferAllocateDirect.capacity() < i18) {
                    byteBufferAllocateDirect = ByteBuffer.allocateDirect(i18);
                }
                byteBufferAllocateDirect.position(0);
                byteBufferAllocateDirect.limit(i18);
                int i19 = i10 + i11;
                if (i17 == Integer.MIN_VALUE) {
                    for (int i20 = i10; i20 < i19; i20 += 3) {
                        byteBufferAllocateDirect.put(byteBuffer.get(i20 + 1));
                        byteBufferAllocateDirect.put(byteBuffer.get(i20 + 2));
                    }
                } else if (i17 == 3) {
                    for (int i21 = i10; i21 < i19; i21++) {
                        byteBufferAllocateDirect.put((byte) 0);
                        byteBufferAllocateDirect.put((byte) ((byteBuffer.get(i21) & 255) - 128));
                    }
                } else {
                    if (i17 != 1073741824) {
                        throw new IllegalStateException();
                    }
                    for (int i22 = i10; i22 < i19; i22 += 4) {
                        byteBufferAllocateDirect.put(byteBuffer.get(i22 + 2));
                        byteBufferAllocateDirect.put(byteBuffer.get(i22 + 3));
                    }
                }
                byteBufferAllocateDirect.position(0);
                this.G = byteBufferAllocateDirect;
                iPosition = byteBufferAllocateDirect.position();
                iLimit = this.G.limit();
            } else {
                iLimit = i11;
                byteBufferAllocateDirect = byteBuffer;
                iPosition = i10;
            }
            this.F = iLimit;
            byteBufferAllocateDirect.position(iPosition);
            if (this.f21396k && this.f21408x == 0) {
                int i23 = this.j;
                if (i23 == 7 || i23 == 8) {
                    int iPosition2 = byteBufferAllocateDirect.position();
                    i14 = ((((byteBufferAllocateDirect.get(iPosition2 + 5) & 252) >> 2) | ((byteBufferAllocateDirect.get(iPosition2 + 4) & 1) << 6)) + 1) * 32;
                } else if (i23 == 5) {
                    i14 = 1536;
                } else {
                    if (i23 != 6) {
                        throw new IllegalStateException(androidx.appcompat.view.menu.r.f(i23, "Unexpected audio encoding: "));
                    }
                    i14 = (((byteBufferAllocateDirect.get(byteBufferAllocateDirect.position() + 4) & 192) >> 6) != 3 ? b5.a.f4444a[(byteBufferAllocateDirect.get(byteBufferAllocateDirect.position() + 4) & 48) >> 4] : 6) * 256;
                }
                this.f21408x = i14;
            }
            int i24 = this.f21409y;
            if (i24 == 0) {
                this.f21410z = Math.max(0L, j);
                this.f21409y = 1;
            } else {
                long j10 = (((this.f21396k ? this.f21407w : this.f21406v / ((long) this.f21397l)) * 1000000) / ((long) this.f21392f)) + this.f21410z;
                if (i24 != 1 || Math.abs(j10 - j) <= 200000) {
                    i13 = 2;
                } else {
                    StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Discontinuity detected [expected ", j10, ", got ");
                    sbD.append(j);
                    sbD.append("]");
                    Log.e("AudioTrack", sbD.toString());
                    i13 = 2;
                    this.f21409y = 2;
                }
                if (this.f21409y == i13) {
                    this.f21410z = (j - j10) + this.f21410z;
                    this.f21409y = 1;
                    i12 = 1;
                }
                if (r.f4539a >= 21) {
                    bArr = this.D;
                    if (bArr != null || bArr.length < iLimit) {
                        this.D = new byte[iLimit];
                    }
                    byteBufferAllocateDirect.get(this.D, 0, iLimit);
                    this.E = 0;
                }
            }
            i12 = 0;
            if (r.f4539a >= 21) {
                bArr = this.D;
                if (bArr != null) {
                    this.D = new byte[iLimit];
                } else {
                    this.D = new byte[iLimit];
                }
                byteBufferAllocateDirect.get(this.D, 0, iLimit);
                this.E = 0;
            }
        }
        if (r.f4539a < 21) {
            int iA = this.f21398m - ((int) (this.f21406v - (c0211b.a() * ((long) this.f21397l))));
            if (iA > 0) {
                iWrite = this.f21391e.write(this.D, this.E, Math.min(this.F, iA));
                if (iWrite >= 0) {
                    this.E += iWrite;
                }
            } else {
                iWrite = 0;
            }
        } else {
            if (this.H) {
                byteBufferAllocateDirect = this.G;
            }
            iWrite = this.f21391e.write(byteBufferAllocateDirect, this.F, 1);
        }
        if (iWrite < 0) {
            throw new f(androidx.appcompat.view.menu.r.f(iWrite, "AudioTrack write failed: "));
        }
        int i25 = this.F - iWrite;
        this.F = i25;
        boolean z11 = this.f21396k;
        if (!z11) {
            this.f21406v += (long) iWrite;
        }
        if (i25 != 0) {
            return i12;
        }
        if (z11) {
            this.f21407w += (long) this.f21408x;
        }
        return i12 | 2;
    }

    public final boolean b() {
        if (!d()) {
            return false;
        }
        if ((this.f21396k ? this.f21407w : this.f21406v / ((long) this.f21397l)) <= this.f21390d.a()) {
            return e() && this.f21391e.getPlayState() == 2 && this.f21391e.getPlaybackHeadPosition() == 0;
        }
        return true;
    }

    public final int c(int i10) throws e {
        this.f21388b.block();
        if (i10 == 0) {
            this.f21391e = new AudioTrack(this.f21394h, this.f21392f, this.f21393g, this.j, this.f21398m, 1);
        } else {
            this.f21391e = new AudioTrack(this.f21394h, this.f21392f, this.f21393g, this.j, this.f21398m, 1, i10);
        }
        int state = this.f21391e.getState();
        if (state != 1) {
            try {
                this.f21391e.release();
            } catch (Exception unused) {
            } finally {
                this.f21391e = null;
            }
            int i11 = this.f21392f;
            int i12 = this.f21393g;
            int i13 = this.f21398m;
            StringBuilder sbF = z.f("AudioTrack init failed: ", state, ", Config(", i11, ", ");
            sbF.append(i12);
            sbF.append(", ");
            sbF.append(i13);
            sbF.append(")");
            throw new e(sbF.toString());
        }
        int audioSessionId = this.f21391e.getAudioSessionId();
        this.f21390d.e(this.f21391e, e());
        if (!d()) {
            return audioSessionId;
        }
        if (r.f4539a >= 21) {
            this.f21391e.setVolume(this.C);
            return audioSessionId;
        }
        AudioTrack audioTrack = this.f21391e;
        float f10 = this.C;
        audioTrack.setStereoVolume(f10, f10);
        return audioSessionId;
    }

    public final boolean d() {
        return this.f21391e != null;
    }

    public final boolean e() {
        if (r.f4539a >= 23) {
            return false;
        }
        int i10 = this.j;
        return i10 == 5 || i10 == 6;
    }

    public final void f() {
        if (d()) {
            this.f21406v = 0L;
            this.f21407w = 0L;
            this.f21408x = 0;
            this.F = 0;
            this.f21409y = 0;
            this.B = 0L;
            this.f21402q = 0L;
            this.f21401p = 0;
            this.f21400o = 0;
            this.f21403r = 0L;
            this.f21404s = false;
            this.f21405t = 0L;
            if (this.f21391e.getPlayState() == 3) {
                this.f21391e.pause();
            }
            AudioTrack audioTrack = this.f21391e;
            this.f21391e = null;
            this.f21390d.e(null, false);
            this.f21388b.close();
            new a(audioTrack).start();
        }
    }
}
