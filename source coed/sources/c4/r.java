package c4;

import android.media.AudioTrack;
import android.media.MediaCodec;
import android.media.MediaCrypto;
import android.media.MediaFormat;
import android.media.PlaybackParams;
import android.os.Handler;
import android.os.SystemClock;
import android.util.Log;
import android.view.Surface;
import com.unity3d.services.core.device.MimeTypes;
import java.lang.reflect.Method;
import java.nio.ByteBuffer;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class r extends w implements n {
    public final a T;
    public final d4.b U;
    public boolean V;
    public MediaFormat W;
    public int X;
    public int Y;
    public long Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public boolean f4848a0;

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public boolean f4849b0;

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public long f4850c0;

    public interface a extends w.b {
        void m(d4.b.f fVar);

        void o(int i10, long j, long j10);

        void r(d4.b.e eVar);
    }

    public r(d0 d0Var, Handler handler, a aVar, d4.a aVar2) {
        this(new d0[]{d0Var}, handler, aVar, aVar2);
    }

    public r(d0[] d0VarArr, Handler handler, a aVar, d4.a aVar2) {
        super(d0VarArr, true, handler, aVar);
        this.T = aVar;
        this.Y = 0;
        this.U = new d4.b(aVar2);
    }

    @Override // c4.w
    public final void B(a0 a0Var) throws h {
        super.B(a0Var);
        this.X = "audio/raw".equals(((com.google.android.exoplayer.MediaFormat) a0Var.f4745a).f9386b) ? ((com.google.android.exoplayer.MediaFormat) a0Var.f4745a).f9402s : 2;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:36:0x007e  */
    /* JADX WARN: Code duplicated, block: B:48:0x00a8  */
    @Override // c4.w
    public final void C(MediaCodec mediaCodec, MediaFormat mediaFormat) {
        int i10;
        MediaFormat mediaFormat2 = this.W;
        boolean z10 = mediaFormat2 != null;
        String string = z10 ? mediaFormat2.getString("mime") : "audio/raw";
        MediaFormat mediaFormat3 = z10 ? this.W : mediaFormat;
        int integer = mediaFormat3.getInteger("channel-count");
        int integer2 = mediaFormat3.getInteger("sample-rate");
        int i11 = this.X;
        d4.b bVar = this.U;
        bVar.getClass();
        int i12 = 252;
        switch (integer) {
            case 1:
                i10 = 4;
                break;
            case 2:
                i10 = 12;
                break;
            case 3:
                i10 = 28;
                break;
            case 4:
                i10 = 204;
                break;
            case 5:
                i10 = 220;
                break;
            case 6:
                i10 = 252;
                break;
            case 7:
                i10 = 1276;
                break;
            case 8:
                i10 = b.f4747a;
                break;
            default:
                throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(integer, "Unsupported channel count: "));
        }
        int i13 = b5.r.f4539a;
        if (i13 > 23 || !"foster".equals(b5.r.f4540b) || !"NVIDIA".equals(b5.r.f4541c)) {
            i12 = i10;
        } else if (integer != 3 && integer != 5) {
            if (integer != 7) {
                i12 = i10;
            } else {
                i12 = b.f4747a;
            }
        }
        boolean zEquals = "audio/raw".equals(string);
        boolean z11 = !zEquals;
        if (i13 <= 25 && "fugu".equals(b5.r.f4540b) && !zEquals && integer == 1) {
            i12 = 12;
        }
        if (!zEquals) {
            string.getClass();
            switch (string) {
                case "audio/vnd.dts":
                    i11 = 7;
                    break;
                case "audio/ac3":
                    i11 = 5;
                    break;
                case "audio/eac3":
                    i11 = 6;
                    break;
                case "audio/vnd.dts.hd":
                    i11 = 8;
                    break;
                default:
                    i11 = 0;
                    break;
            }
        } else if (i11 != 3 && i11 != 2 && i11 != Integer.MIN_VALUE && i11 != 1073741824) {
            throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i11, "Unsupported PCM encoding: "));
        }
        if (bVar.d() && bVar.f21395i == i11 && bVar.f21392f == integer2 && bVar.f21393g == i12) {
            return;
        }
        bVar.f();
        bVar.f21395i = i11;
        bVar.f21396k = z11;
        bVar.f21392f = integer2;
        bVar.f21393g = i12;
        if (zEquals) {
            i11 = 2;
        }
        bVar.j = i11;
        bVar.f21397l = integer * 2;
        if (zEquals) {
            int minBufferSize = AudioTrack.getMinBufferSize(integer2, i12, i11);
            a1.h.f(minBufferSize != -2);
            int i14 = minBufferSize * 4;
            int i15 = bVar.f21392f;
            int i16 = bVar.f21397l;
            int i17 = ((int) ((250000 * ((long) i15)) / 1000000)) * i16;
            int iMax = (int) Math.max(minBufferSize, ((((long) i15) * 750000) / 1000000) * ((long) i16));
            if (i14 < i17) {
                i14 = i17;
            } else if (i14 > iMax) {
                i14 = iMax;
            }
            bVar.f21398m = i14;
        } else if (i11 == 5 || i11 == 6) {
            bVar.f21398m = 20480;
        } else {
            bVar.f21398m = 49152;
        }
        bVar.f21399n = !zEquals ? -1L : ((((long) bVar.f21398m) / ((long) bVar.f21397l)) * 1000000) / ((long) bVar.f21392f);
    }

    @Override // c4.w
    public final void D() {
        d4.b bVar = this.U;
        if (bVar.d()) {
            d4.b.C0211b c0211b = bVar.f21390d;
            long j = bVar.f21396k ? bVar.f21407w : bVar.f21406v / ((long) bVar.f21397l);
            c0211b.f21420h = c0211b.a();
            c0211b.f21419g = SystemClock.elapsedRealtime() * 1000;
            c0211b.f21421i = j;
            c0211b.f21413a.stop();
        }
    }

    @Override // c4.w
    public final boolean F(long j, long j10, MediaCodec mediaCodec, ByteBuffer byteBuffer, MediaCodec.BufferInfo bufferInfo, int i10, boolean z10) throws h {
        if (this.V && (bufferInfo.flags & 2) != 0) {
            mediaCodec.releaseOutputBuffer(i10, false);
            return true;
        }
        c cVar = this.f4860h;
        d4.b bVar = this.U;
        if (z10) {
            mediaCodec.releaseOutputBuffer(i10, false);
            cVar.getClass();
            if (bVar.f21409y == 1) {
                bVar.f21409y = 2;
            }
            return true;
        }
        boolean zD = bVar.d();
        a aVar = this.T;
        Handler handler = this.f4867p;
        if (zD) {
            boolean z11 = this.f4849b0;
            boolean zB = bVar.b();
            this.f4849b0 = zB;
            if (z11 && !zB && this.f4793a == 3) {
                long jElapsedRealtime = SystemClock.elapsedRealtime() - this.f4850c0;
                long j11 = bVar.f21399n;
                long j12 = j11 != -1 ? j11 / 1000 : -1L;
                int i11 = bVar.f21398m;
                if (handler != null && aVar != null) {
                    handler.post(new q(this, i11, j12, jElapsedRealtime));
                }
            }
        } else {
            try {
                int i12 = this.Y;
                if (i12 != 0) {
                    bVar.c(i12);
                } else {
                    this.Y = bVar.c(0);
                }
                this.f4849b0 = false;
                if (this.f4793a == 3 && bVar.d()) {
                    bVar.A = System.nanoTime() / 1000;
                    bVar.f21391e.play();
                }
            } catch (d4.b.e e10) {
                if (handler != null && aVar != null) {
                    handler.post(new o(this, e10));
                }
                throw new h(e10);
            }
        }
        try {
            int iA = this.U.a(bufferInfo.presentationTimeUs, bufferInfo.offset, bufferInfo.size, byteBuffer);
            this.f4850c0 = SystemClock.elapsedRealtime();
            if ((iA & 1) != 0) {
                this.f4848a0 = true;
            }
            if ((iA & 2) == 0) {
                return false;
            }
            mediaCodec.releaseOutputBuffer(i10, false);
            cVar.getClass();
            return true;
        } catch (d4.b.f e11) {
            if (handler != null && aVar != null) {
                handler.post(new p(this, e11));
            }
            throw new h(e11);
        }
    }

    @Override // c4.h0
    public final n f() {
        return this;
    }

    @Override // c4.n
    public final long getPositionUs() {
        long j;
        long jMax;
        r rVar;
        boolean z10;
        long j10;
        long j11;
        long jA;
        long j12;
        String str;
        long j13;
        boolean zH = h();
        d4.b bVar = this.U;
        d4.b.C0211b c0211b = bVar.f21390d;
        if (!bVar.d() || bVar.f21409y == 0) {
            j = Long.MIN_VALUE;
            jMax = Long.MIN_VALUE;
        } else {
            if (bVar.f21391e.getPlayState() == 3) {
                long[] jArr = bVar.f21389c;
                j = Long.MIN_VALUE;
                long jA2 = (c0211b.a() * 1000000) / ((long) c0211b.f21415c);
                if (jA2 == 0) {
                    z10 = zH;
                    j10 = 1000000;
                    j11 = 1000;
                } else {
                    j10 = 1000000;
                    long jNanoTime = System.nanoTime() / 1000;
                    j11 = 1000;
                    if (jNanoTime - bVar.f21403r >= 30000) {
                        int i10 = bVar.f21400o;
                        jArr[i10] = jA2 - jNanoTime;
                        bVar.f21400o = (i10 + 1) % 10;
                        int i11 = bVar.f21401p;
                        if (i11 < 10) {
                            bVar.f21401p = i11 + 1;
                        }
                        bVar.f21403r = jNanoTime;
                        bVar.f21402q = 0L;
                        int i12 = 0;
                        while (true) {
                            int i13 = bVar.f21401p;
                            if (i12 >= i13) {
                                break;
                            }
                            bVar.f21402q = (jArr[i12] / ((long) i13)) + bVar.f21402q;
                            i12++;
                        }
                    }
                    if (!bVar.e() && jNanoTime - bVar.f21405t >= 500000) {
                        boolean zG = c0211b.g();
                        bVar.f21404s = zG;
                        if (zG) {
                            j13 = 5000000;
                            long jD = c0211b.d() / 1000;
                            long jC = c0211b.c();
                            str = "AudioTrack";
                            if (jD < bVar.A) {
                                bVar.f21404s = false;
                            } else if (Math.abs(jD - jNanoTime) > 5000000) {
                                StringBuilder sbD = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (system clock mismatch): ", jC, ", ");
                                sbD.append(jD);
                                sbD.append(", ");
                                sbD.append(jNanoTime);
                                sbD.append(", ");
                                sbD.append(jA2);
                                Log.w(str, sbD.toString());
                                bVar.f21404s = false;
                            } else {
                                z10 = zH;
                                if (Math.abs(((jC * 1000000) / ((long) bVar.f21392f)) - jA2) > 5000000) {
                                    StringBuilder sbD2 = com.applovin.impl.mediation.ads.d.d("Spurious audio timestamp (frame position mismatch): ", jC, ", ");
                                    sbD2.append(jD);
                                    sbD2.append(", ");
                                    sbD2.append(jNanoTime);
                                    sbD2.append(", ");
                                    sbD2.append(jA2);
                                    Log.w(str, sbD2.toString());
                                    bVar.f21404s = false;
                                }
                            }
                            z10 = zH;
                        } else {
                            z10 = zH;
                            str = "AudioTrack";
                            j13 = 5000000;
                        }
                        Method method = bVar.u;
                        if (method != null && !bVar.f21396k) {
                            try {
                                long jIntValue = (((long) ((Integer) method.invoke(bVar.f21391e, null)).intValue()) * 1000) - bVar.f21399n;
                                bVar.B = jIntValue;
                                long jMax2 = Math.max(jIntValue, 0L);
                                bVar.B = jMax2;
                                if (jMax2 > j13) {
                                    Log.w(str, "Ignoring impossibly large audio latency: " + bVar.B);
                                    bVar.B = 0L;
                                }
                            } catch (Exception unused) {
                                bVar.u = null;
                            }
                        }
                        bVar.f21405t = jNanoTime;
                    } else {
                        z10 = zH;
                    }
                }
            } else {
                z10 = zH;
                j10 = 1000000;
                j11 = 1000;
                j = Long.MIN_VALUE;
            }
            long jNanoTime2 = System.nanoTime() / j11;
            if (bVar.f21404s) {
                jMax = (((c0211b.c() + ((((long) (c0211b.b() * (jNanoTime2 - (c0211b.d() / j11)))) * ((long) bVar.f21392f)) / j10)) * j10) / ((long) bVar.f21392f)) + bVar.f21410z;
            } else {
                if (bVar.f21401p == 0) {
                    jA = (c0211b.a() * j10) / ((long) c0211b.f21415c);
                    j12 = bVar.f21410z;
                } else {
                    jA = jNanoTime2 + bVar.f21402q;
                    j12 = bVar.f21410z;
                }
                jMax = jA + j12;
                if (!z10) {
                    jMax -= bVar.B;
                }
            }
        }
        if (jMax != j) {
            rVar = this;
            if (!rVar.f4848a0) {
                jMax = Math.max(rVar.Z, jMax);
            }
            rVar.Z = jMax;
            rVar.f4848a0 = false;
        } else {
            rVar = this;
        }
        return rVar.Z;
    }

    @Override // c4.w, c4.h0
    public final boolean h() {
        return this.P && !this.U.b();
    }

    @Override // c4.h0, c4.i
    public final void handleMessage(int i10, Object obj) throws h {
        int iIntValue;
        d4.b bVar = this.U;
        if (i10 != 1) {
            if (i10 == 2) {
                bVar.f21390d.f((PlaybackParams) obj);
                return;
            } else {
                if (i10 == 3 && bVar.f21394h != (iIntValue = ((Integer) obj).intValue())) {
                    bVar.f21394h = iIntValue;
                    bVar.f();
                    this.Y = 0;
                    return;
                }
                return;
            }
        }
        float fFloatValue = ((Float) obj).floatValue();
        if (bVar.C != fFloatValue) {
            bVar.C = fFloatValue;
            if (bVar.d()) {
                if (b5.r.f4539a >= 21) {
                    bVar.f21391e.setVolume(bVar.C);
                    return;
                }
                AudioTrack audioTrack = bVar.f21391e;
                float f10 = bVar.C;
                audioTrack.setStereoVolume(f10, f10);
            }
        }
    }

    @Override // c4.w, c4.h0
    public final boolean i() {
        return this.U.b() || super.i();
    }

    @Override // c4.w, c4.e0, c4.h0
    public final void k() throws h {
        this.Y = 0;
        try {
            this.U.f();
        } finally {
            super.k();
        }
    }

    @Override // c4.h0
    public final void n() {
        d4.b bVar = this.U;
        if (bVar.d()) {
            bVar.A = System.nanoTime() / 1000;
            bVar.f21391e.play();
        }
    }

    @Override // c4.h0
    public final void o() {
        d4.b bVar = this.U;
        if (bVar.d()) {
            bVar.f21402q = 0L;
            bVar.f21401p = 0;
            bVar.f21400o = 0;
            bVar.f21403r = 0L;
            bVar.f21404s = false;
            bVar.f21405t = 0L;
            d4.b.C0211b c0211b = bVar.f21390d;
            if (c0211b.f21419g != -1) {
                return;
            }
            c0211b.f21413a.pause();
        }
    }

    @Override // c4.w, c4.e0
    public final void s(long j) throws h {
        super.s(j);
        this.U.f();
        this.Z = j;
        this.f4848a0 = true;
    }

    @Override // c4.w
    public final void u(MediaCodec mediaCodec, boolean z10, MediaFormat mediaFormat, MediaCrypto mediaCrypto) {
        String string = mediaFormat.getString("mime");
        if (!this.V) {
            mediaCodec.configure(mediaFormat, (Surface) null, mediaCrypto, 0);
            this.W = null;
        } else {
            mediaFormat.setString("mime", "audio/raw");
            mediaCodec.configure(mediaFormat, (Surface) null, mediaCrypto, 0);
            mediaFormat.setString("mime", string);
            this.W = mediaFormat;
        }
    }

    @Override // c4.w
    public final e w(s.a aVar, String str, boolean z10) throws x.b {
        int i10;
        d4.a aVar2 = this.U.f21387a;
        if (aVar2 != null) {
            str.getClass();
            switch (str) {
                case "audio/vnd.dts":
                    i10 = 7;
                    break;
                case "audio/ac3":
                    i10 = 5;
                    break;
                case "audio/eac3":
                    i10 = 6;
                    break;
                case "audio/vnd.dts.hd":
                    i10 = 8;
                    break;
                default:
                    i10 = 0;
                    break;
            }
            if (Arrays.binarySearch(aVar2.f21385a, i10) >= 0) {
                aVar.getClass();
                e eVar = x.f4881a;
                if (eVar != null) {
                    this.V = true;
                    return eVar;
                }
            }
        }
        this.V = false;
        aVar.getClass();
        return x.a(str, z10);
    }

    /* JADX WARN: Code duplicated, block: B:37:0x006e  */
    @Override // c4.w
    public final boolean y(s.a aVar, com.google.android.exoplayer.MediaFormat mediaFormat) throws x.b {
        int i10;
        String str = mediaFormat.f9386b;
        if (b5.i.d(str).equals(MimeTypes.BASE_TYPE_AUDIO)) {
            if (!"audio/x-unknown".equals(str)) {
                d4.a aVar2 = this.U.f21387a;
                if (aVar2 != null) {
                    switch (str) {
                        case "audio/vnd.dts":
                            i10 = 7;
                            break;
                        case "audio/ac3":
                            i10 = 5;
                            break;
                        case "audio/eac3":
                            i10 = 6;
                            break;
                        case "audio/vnd.dts.hd":
                            i10 = 8;
                            break;
                        default:
                            i10 = 0;
                            break;
                    }
                    if (Arrays.binarySearch(aVar2.f21385a, i10) >= 0) {
                        aVar.getClass();
                        if (x.f4881a == null) {
                            aVar.getClass();
                            if (x.a(str, false) != null) {
                            }
                        }
                    } else {
                        aVar.getClass();
                        if (x.a(str, false) != null) {
                        }
                    }
                } else {
                    aVar.getClass();
                    if (x.a(str, false) != null) {
                    }
                }
            }
            return true;
        }
        return false;
    }
}
