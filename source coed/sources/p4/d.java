package p4;

import a1.h;
import android.util.Pair;
import android.util.SparseArray;
import androidx.appcompat.app.s;
import androidx.appcompat.view.menu.r;
import b5.g;
import b5.i;
import b5.k;
import b5.m;
import c4.b0;
import com.google.android.exoplayer.ColorInfo;
import com.google.android.exoplayer.MediaFormat;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.device.MimeTypes;
import i4.e;
import i4.f;
import i4.j;
import i4.l;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.Locale;
import java.util.Stack;
import java.util.UUID;
import org.iq80.snappy.SnappyFramed;
import org.videolan.libvlc.media.MediaPlayer;

/* JADX INFO: loaded from: classes.dex */
public final class d implements e {

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final byte[] f30798b0 = {49, 10, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 32, 45, 45, 62, 32, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 10};

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final byte[] f30799c0 = {32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32, 32};

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final UUID f30800d0 = new UUID(72057594037932032L, -9223371306706625679L);
    public long A;
    public long B;
    public long C;
    public g D;
    public g E;
    public boolean F;
    public int G;
    public long H;
    public long I;
    public int J;
    public int K;
    public int[] L;
    public int M;
    public int N;
    public int O;
    public int P;
    public boolean Q;
    public boolean R;
    public boolean S;
    public boolean T;
    public byte U;
    public int V;
    public int W;
    public int X;
    public boolean Y;
    public boolean Z;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public f f30801a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final p4.a f30802b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final c f30803c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final SparseArray<b> f30804d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f30805e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final m f30806f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final m f30807g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final m f30808h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final m f30809i;
    public final m j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final m f30810k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final m f30811l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final m f30812m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final m f30813n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ByteBuffer f30814o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f30815p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f30816q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f30817r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f30818s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f30819t;
    public b u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f30820v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f30821w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public int f30822x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public long f30823y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public boolean f30824z;

    public final class a {
        public a() {
        }

        /* JADX WARN: Code duplicated, block: B:102:0x0224  */
        /* JADX WARN: Code duplicated, block: B:103:0x0226  */
        /* JADX WARN: Code duplicated, block: B:112:0x0238  */
        /* JADX WARN: Code duplicated, block: B:114:0x023b  */
        /* JADX WARN: Code duplicated, block: B:115:0x023e  */
        public final void a(int i10, int i11, i4.b bVar) throws InterruptedException, IOException {
            char c10;
            char c11;
            char c12;
            long j;
            int i12;
            int i13;
            int i14;
            int i15;
            byte b10;
            boolean z10;
            int i16;
            int i17;
            d dVar = d.this;
            c cVar = dVar.f30803c;
            m mVar = dVar.j;
            m mVar2 = dVar.f30808h;
            int i18 = 0;
            if (i10 != 161 && i10 != 163) {
                if (i10 == 16981) {
                    b bVar2 = dVar.u;
                    byte[] bArr = new byte[i11];
                    bVar2.f30831f = bArr;
                    bVar.e(bArr, 0, i11, false);
                    return;
                }
                if (i10 == 18402) {
                    b bVar3 = dVar.u;
                    byte[] bArr2 = new byte[i11];
                    bVar3.f30832g = bArr2;
                    bVar.e(bArr2, 0, i11, false);
                    return;
                }
                if (i10 == 21419) {
                    Arrays.fill(mVar.f4523a, (byte) 0);
                    bVar.e(mVar.f4523a, 4 - i11, i11, false);
                    mVar.w(0);
                    dVar.f30822x = (int) mVar.o();
                    return;
                }
                if (i10 == 25506) {
                    b bVar4 = dVar.u;
                    byte[] bArr3 = new byte[i11];
                    bVar4.f30833h = bArr3;
                    bVar.e(bArr3, 0, i11, false);
                    return;
                }
                if (i10 != 30322) {
                    throw new b0(r.f(i10, "Unexpected id: "));
                }
                b bVar5 = dVar.u;
                byte[] bArr4 = new byte[i11];
                bVar5.f30838n = bArr4;
                bVar.e(bArr4, 0, i11, false);
                return;
            }
            int i19 = 1;
            if (dVar.G == 0) {
                dVar.M = (int) cVar.b(bVar, false, true, 8);
                dVar.N = cVar.f30797c;
                dVar.I = -1L;
                dVar.G = 1;
                mVar2.t();
            }
            b bVar6 = dVar.f30804d.get(dVar.M);
            if (bVar6 == null) {
                bVar.f(i11 - dVar.N);
                dVar.G = 0;
                return;
            }
            if (dVar.G == 1) {
                dVar.c(bVar, 3);
                int i20 = (mVar2.f4523a[2] & 6) >> 1;
                byte b11 = 255;
                if (i20 == 0) {
                    dVar.K = 1;
                    int[] iArr = dVar.L;
                    if (iArr == null) {
                        iArr = new int[1];
                    } else if (iArr.length < 1) {
                        iArr = new int[Math.max(iArr.length * 2, 1)];
                    }
                    dVar.L = iArr;
                    iArr[0] = (i11 - dVar.N) - 3;
                } else {
                    if (i10 != 163) {
                        throw new b0("Lacing only supported in SimpleBlocks.");
                    }
                    dVar.c(bVar, 4);
                    int i21 = (mVar2.f4523a[3] & SnappyFramed.STREAM_IDENTIFIER_FLAG) + 1;
                    dVar.K = i21;
                    int[] iArr2 = dVar.L;
                    if (iArr2 == null) {
                        iArr2 = new int[i21];
                    } else if (iArr2.length < i21) {
                        iArr2 = new int[Math.max(iArr2.length * 2, i21)];
                    }
                    dVar.L = iArr2;
                    if (i20 == 2) {
                        int i22 = (i11 - dVar.N) - 4;
                        int i23 = dVar.K;
                        Arrays.fill(iArr2, 0, i23, i22 / i23);
                    } else {
                        if (i20 == 1) {
                            int i24 = 0;
                            int i25 = 0;
                            int i26 = 4;
                            while (true) {
                                i13 = dVar.K - 1;
                                if (i24 >= i13) {
                                    break;
                                }
                                dVar.L[i24] = 0;
                                while (true) {
                                    i14 = i26 + 1;
                                    dVar.c(bVar, i14);
                                    int i27 = mVar2.f4523a[i26] & 255;
                                    int[] iArr3 = dVar.L;
                                    i15 = iArr3[i24] + i27;
                                    iArr3[i24] = i15;
                                    if (i27 != 255) {
                                        break;
                                    } else {
                                        i26 = i14;
                                    }
                                }
                                i25 += i15;
                                i24++;
                                i26 = i14;
                            }
                            dVar.L[i13] = ((i11 - dVar.N) - i26) - i25;
                        } else {
                            if (i20 != 3) {
                                throw new b0(r.f(i20, "Unexpected lacing value: "));
                            }
                            int i28 = 0;
                            int i29 = 0;
                            int i30 = 4;
                            while (true) {
                                int i31 = dVar.K - i19;
                                if (i28 >= i31) {
                                    c10 = 1;
                                    c11 = 0;
                                    c12 = 2;
                                    dVar.L[i31] = ((i11 - dVar.N) - i30) - i29;
                                    break;
                                }
                                dVar.L[i28] = i18;
                                int i32 = i30 + 1;
                                dVar.c(bVar, i32);
                                if (mVar2.f4523a[i30] == 0) {
                                    throw new b0("No valid varint length mask found");
                                }
                                int i33 = 0;
                                while (true) {
                                    if (i33 >= 8) {
                                        j = 0;
                                        i12 = i32;
                                        break;
                                    }
                                    int i34 = 1 << (7 - i33);
                                    if ((mVar2.f4523a[i30] & i34) != 0) {
                                        i12 = i32 + i33;
                                        dVar.c(bVar, i12);
                                        j = (~i34) & mVar2.f4523a[i30] & b11;
                                        while (i32 < i12) {
                                            j = (j << 8) | ((long) (mVar2.f4523a[i32] & 255));
                                            i32++;
                                        }
                                        if (i28 <= 0) {
                                            break;
                                        }
                                        j -= (1 << ((i33 * 7) + 6)) - 1;
                                        break;
                                    }
                                    i33++;
                                    b11 = 255;
                                }
                                if (j < -2147483648L || j > 2147483647L) {
                                    throw new b0("EBML lacing sample size out of range.");
                                }
                                int i35 = (int) j;
                                int[] iArr4 = dVar.L;
                                if (i28 != 0) {
                                    i35 += iArr4[i28 - 1];
                                }
                                iArr4[i28] = i35;
                                i29 += i35;
                                i28++;
                                i30 = i12;
                                i18 = 0;
                                i19 = 1;
                                b11 = 255;
                            }
                        }
                        byte[] bArr5 = mVar2.f4523a;
                        dVar.H = dVar.h((bArr5[c10] & 255) | (bArr5[c11] << 8)) + dVar.C;
                        b10 = mVar2.f4523a[c12];
                        if ((b10 & 8) == 8) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                        if (bVar6.f30828c != 2 || (i10 == 163 && (b10 & 128) == 128)) {
                            i16 = 1;
                        } else {
                            i16 = 0;
                        }
                        if (z10) {
                            i17 = 134217728;
                        } else {
                            i17 = 0;
                        }
                        dVar.O = i16 | i17;
                        dVar.G = 2;
                        dVar.J = 0;
                    }
                }
                c10 = 1;
                c11 = 0;
                c12 = 2;
                byte[] bArr6 = mVar2.f4523a;
                dVar.H = dVar.h((bArr6[c10] & 255) | (bArr6[c11] << 8)) + dVar.C;
                b10 = mVar2.f4523a[c12];
                if ((b10 & 8) == 8) {
                    z10 = true;
                } else {
                    z10 = false;
                }
                if (bVar6.f30828c != 2) {
                    i16 = 1;
                } else {
                    i16 = 1;
                }
                if (z10) {
                    i17 = 134217728;
                } else {
                    i17 = 0;
                }
                dVar.O = i16 | i17;
                dVar.G = 2;
                dVar.J = 0;
            }
            if (i10 != 163) {
                dVar.i(bVar, bVar6, dVar.L[0]);
                return;
            }
            while (true) {
                int i36 = dVar.J;
                if (i36 >= dVar.K) {
                    dVar.G = 0;
                    return;
                } else {
                    dVar.i(bVar, bVar6, dVar.L[i36]);
                    dVar.a(bVar6, dVar.H + ((long) ((dVar.J * bVar6.f30829d) / 1000)));
                    dVar.J++;
                }
            }
        }

        public final void b(int i10, long j) throws b0 {
            if (i10 == 20529) {
                if (j != 0) {
                    throw new b0(s.e("ContentEncodingOrder ", j, " not supported"));
                }
                return;
            }
            if (i10 == 20530) {
                if (j != 1) {
                    throw new b0(s.e("ContentEncodingScope ", j, " not supported"));
                }
                return;
            }
            d dVar = d.this;
            switch (i10) {
                case 131:
                    dVar.u.f30828c = (int) j;
                    return;
                case 155:
                    dVar.I = dVar.h(j);
                    return;
                case 159:
                    dVar.u.F = (int) j;
                    return;
                case 176:
                    dVar.u.f30834i = (int) j;
                    return;
                case 179:
                    g gVar = dVar.D;
                    long jH = dVar.h(j);
                    int i11 = gVar.f4468a;
                    long[] jArr = gVar.f4469b;
                    if (i11 == jArr.length) {
                        gVar.f4469b = Arrays.copyOf(jArr, i11 * 2);
                    }
                    long[] jArr2 = gVar.f4469b;
                    int i12 = gVar.f4468a;
                    gVar.f4468a = i12 + 1;
                    jArr2[i12] = jH;
                    return;
                case 186:
                    dVar.u.j = (int) j;
                    return;
                case 215:
                    dVar.u.f30827b = (int) j;
                    return;
                case 231:
                    dVar.C = dVar.h(j);
                    return;
                case 241:
                    if (dVar.F) {
                        return;
                    }
                    g gVar2 = dVar.E;
                    int i13 = gVar2.f4468a;
                    long[] jArr3 = gVar2.f4469b;
                    if (i13 == jArr3.length) {
                        gVar2.f4469b = Arrays.copyOf(jArr3, i13 * 2);
                    }
                    long[] jArr4 = gVar2.f4469b;
                    int i14 = gVar2.f4468a;
                    gVar2.f4468a = i14 + 1;
                    jArr4[i14] = j;
                    dVar.F = true;
                    return;
                case 251:
                    dVar.Z = true;
                    return;
                case 16980:
                    if (j != 3) {
                        throw new b0(s.e("ContentCompAlgo ", j, " not supported"));
                    }
                    return;
                case 17029:
                    if (j < 1 || j > 2) {
                        throw new b0(s.e("DocTypeReadVersion ", j, " not supported"));
                    }
                    return;
                case 17143:
                    if (j != 1) {
                        throw new b0(s.e("EBMLReadVersion ", j, " not supported"));
                    }
                    return;
                case 18401:
                    if (j != 5) {
                        throw new b0(s.e("ContentEncAlgo ", j, " not supported"));
                    }
                    return;
                case 18408:
                    if (j != 1) {
                        throw new b0(s.e("AESSettingsCipherMode ", j, " not supported"));
                    }
                    return;
                case 21420:
                    dVar.f30823y = j + dVar.f30815p;
                    return;
                case 21432:
                    int i15 = (int) j;
                    if (i15 == 0) {
                        dVar.u.f30839o = 0;
                        return;
                    }
                    if (i15 == 1) {
                        dVar.u.f30839o = 2;
                        return;
                    } else if (i15 == 3) {
                        dVar.u.f30839o = 1;
                        return;
                    } else {
                        if (i15 != 15) {
                            return;
                        }
                        dVar.u.f30839o = 3;
                        return;
                    }
                case 21680:
                    dVar.u.f30835k = (int) j;
                    return;
                case 21682:
                    dVar.u.f30837m = (int) j;
                    return;
                case 21690:
                    dVar.u.f30836l = (int) j;
                    return;
                case 22186:
                    dVar.u.I = j;
                    return;
                case 22203:
                    dVar.u.J = j;
                    return;
                case 25188:
                    dVar.u.G = (int) j;
                    return;
                case 2352003:
                    dVar.u.f30829d = (int) j;
                    return;
                case 2807729:
                    dVar.f30817r = j;
                    return;
                default:
                    switch (i10) {
                        case 21945:
                            int i16 = (int) j;
                            if (i16 == 1) {
                                dVar.u.f30843s = 2;
                                return;
                            } else {
                                if (i16 != 2) {
                                    return;
                                }
                                dVar.u.f30843s = 1;
                                return;
                            }
                        case 21946:
                            int i17 = (int) j;
                            if (i17 != 1) {
                                if (i17 == 16) {
                                    dVar.u.f30842r = 6;
                                    return;
                                } else if (i17 == 18) {
                                    dVar.u.f30842r = 7;
                                    return;
                                } else if (i17 != 6 && i17 != 7) {
                                    return;
                                }
                            }
                            dVar.u.f30842r = 3;
                            return;
                        case 21947:
                            b bVar = dVar.u;
                            bVar.f30840p = true;
                            int i18 = (int) j;
                            if (i18 == 1) {
                                bVar.f30841q = 1;
                                return;
                            }
                            if (i18 == 9) {
                                bVar.f30841q = 6;
                                return;
                            } else {
                                if (i18 == 4 || i18 == 5 || i18 == 6 || i18 == 7) {
                                    bVar.f30841q = 2;
                                    return;
                                }
                                return;
                            }
                        case 21948:
                            dVar.u.f30844t = (int) j;
                            return;
                        case 21949:
                            dVar.u.u = (int) j;
                            return;
                        default:
                            return;
                    }
            }
        }
    }

    public static final class b {
        public i4.m L;
        public int M;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f30826a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f30827b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f30828c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f30829d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public boolean f30830e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public byte[] f30831f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public byte[] f30832g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public byte[] f30833h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f30834i = -1;
        public int j = -1;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public int f30835k = -1;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f30836l = -1;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f30837m = 0;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public byte[] f30838n = null;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f30839o = -1;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public boolean f30840p = false;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f30841q = -1;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f30842r = -1;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f30843s = -1;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public int f30844t = 1000;
        public int u = 200;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public float f30845v = -1.0f;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public float f30846w = -1.0f;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public float f30847x = -1.0f;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public float f30848y = -1.0f;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public float f30849z = -1.0f;
        public float A = -1.0f;
        public float B = -1.0f;
        public float C = -1.0f;
        public float D = -1.0f;
        public float E = -1.0f;
        public int F = 1;
        public int G = -1;
        public int H = aw.ck;
        public long I = 0;
        public long J = 0;
        public String K = "eng";
    }

    public d() {
        this(new p4.a(), 0);
    }

    public d(p4.a aVar, int i10) {
        this.f30815p = -1L;
        this.f30816q = -1L;
        this.f30817r = -1L;
        this.f30818s = -1L;
        this.f30819t = -1L;
        this.A = -1L;
        this.B = -1L;
        this.C = -1L;
        this.f30802b = aVar;
        aVar.f30786d = new a();
        this.f30805e = (i10 & 1) == 0;
        this.f30803c = new c();
        this.f30804d = new SparseArray<>();
        this.f30808h = new m(4);
        this.f30809i = new m(ByteBuffer.allocate(4).putInt(-1).array());
        this.j = new m(4);
        this.f30806f = new m(k.f4503a);
        this.f30807g = new m(4);
        this.f30810k = new m();
        this.f30811l = new m();
        this.f30812m = new m(8);
        this.f30813n = new m();
    }

    public final void a(b bVar, long j) {
        byte[] bytes;
        if ("S_TEXT/UTF8".equals(bVar.f30826a)) {
            m mVar = this.f30811l;
            byte[] bArr = mVar.f4523a;
            long j10 = this.I;
            if (j10 == -1) {
                bytes = f30799c0;
            } else {
                int i10 = (int) (j10 / 3600000000L);
                long j11 = j10 - (((long) i10) * 3600000000L);
                int i11 = (int) (j11 / 60000000);
                long j12 = j11 - ((long) (60000000 * i11));
                int i12 = (int) (j12 / 1000000);
                bytes = String.format(Locale.US, "%02d:%02d:%02d,%03d", Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf((int) ((j12 - ((long) (aw.fU * i12))) / 1000))).getBytes();
            }
            System.arraycopy(bytes, 0, bArr, 19, 12);
            bVar.L.i(mVar.f4525c, mVar);
            this.X += mVar.f4525c;
        }
        bVar.L.g(j, this.O, this.X, 0, bVar.f30832g);
        this.Y = true;
        this.P = 0;
        this.X = 0;
        this.W = 0;
        this.Q = false;
        this.R = false;
        this.T = false;
        this.V = 0;
        this.U = (byte) 0;
        this.S = false;
        this.f30810k.t();
    }

    @Override // i4.e
    public final void b() {
        this.C = -1L;
        this.G = 0;
        p4.a aVar = this.f30802b;
        aVar.f30787e = 0;
        aVar.f30784b.clear();
        c cVar = aVar.f30785c;
        cVar.f30796b = 0;
        cVar.f30797c = 0;
        c cVar2 = this.f30803c;
        cVar2.f30796b = 0;
        cVar2.f30797c = 0;
        this.P = 0;
        this.X = 0;
        this.W = 0;
        this.Q = false;
        this.R = false;
        this.T = false;
        this.V = 0;
        this.U = (byte) 0;
        this.S = false;
        this.f30810k.t();
    }

    public final void c(i4.b bVar, int i10) throws InterruptedException, IOException {
        m mVar = this.f30808h;
        if (mVar.f4525c >= i10) {
            return;
        }
        if (mVar.b() < i10) {
            byte[] bArr = mVar.f4523a;
            mVar.u(mVar.f4525c, Arrays.copyOf(bArr, Math.max(bArr.length * 2, i10)));
        }
        byte[] bArr2 = mVar.f4523a;
        int i11 = mVar.f4525c;
        bVar.e(bArr2, i11, i10 - i11, false);
        mVar.v(i10);
    }

    public final int d(i4.b bVar, i4.m mVar, int i10) throws InterruptedException, IOException {
        int iJ;
        m mVar2 = this.f30810k;
        int iA = mVar2.a();
        if (iA > 0) {
            iJ = Math.min(i10, iA);
            mVar.i(iJ, mVar2);
        } else {
            iJ = mVar.j(bVar, i10, false);
        }
        this.P += iJ;
        this.X += iJ;
        return iJ;
    }

    @Override // i4.e
    public final boolean e(i4.b bVar) throws InterruptedException, IOException {
        p4.b bVar2 = new p4.b();
        long j = bVar.f24214b;
        long j10 = 1024;
        if (j != -1 && j <= 1024) {
            j10 = j;
        }
        int i10 = (int) j10;
        m mVar = bVar2.f30792a;
        bVar.b(mVar.f4523a, 0, 4, false);
        bVar2.f30793b = 4;
        for (long jO = mVar.o(); jO != 440786851; jO = ((jO << 8) & (-256)) | ((long) (mVar.f4523a[0] & 255))) {
            int i11 = bVar2.f30793b + 1;
            bVar2.f30793b = i11;
            if (i11 == i10) {
                return false;
            }
            bVar.b(mVar.f4523a, 0, 1, false);
        }
        long jA = bVar2.a(bVar);
        long j11 = bVar2.f30793b;
        if (jA != Long.MIN_VALUE && (j == -1 || j11 + jA < j)) {
            while (true) {
                long j12 = bVar2.f30793b;
                long j13 = j11 + jA;
                if (j12 < j13) {
                    if (bVar2.a(bVar) == Long.MIN_VALUE) {
                        break;
                    }
                    long jA2 = bVar2.a(bVar);
                    if (jA2 < 0 || jA2 > 2147483647L) {
                        break;
                    }
                    if (jA2 != 0) {
                        bVar.a((int) jA2, false);
                        bVar2.f30793b = (int) (((long) bVar2.f30793b) + jA2);
                    }
                } else if (j12 == j13) {
                    return true;
                }
            }
        }
        return false;
    }

    @Override // i4.e
    public final void f(f fVar) {
        this.f30801a0 = fVar;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:146:0x0272  */
    /* JADX WARN: Code duplicated, block: B:395:0x0732  */
    /* JADX WARN: Code duplicated, block: B:396:0x074a  */
    /* JADX WARN: Code duplicated, block: B:398:0x0756  */
    /* JADX WARN: Code duplicated, block: B:400:0x075a  */
    /* JADX WARN: Code duplicated, block: B:402:0x075f  */
    /* JADX WARN: Code duplicated, block: B:405:0x0767  */
    /* JADX WARN: Code duplicated, block: B:407:0x076c  */
    /* JADX WARN: Code duplicated, block: B:410:0x0773  */
    /* JADX WARN: Code duplicated, block: B:413:0x0785  */
    /* JADX WARN: Code duplicated, block: B:416:0x078b  */
    /* JADX WARN: Code duplicated, block: B:418:0x0791  */
    /* JADX WARN: Code duplicated, block: B:438:0x0847  */
    /* JADX WARN: Code duplicated, block: B:440:0x0856  */
    /* JADX WARN: Code duplicated, block: B:442:0x0876  */
    /* JADX WARN: Code duplicated, block: B:444:0x087e  */
    /* JADX WARN: Code duplicated, block: B:445:0x0898  */
    /* JADX WARN: Code duplicated, block: B:447:0x08a0  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r0v2 */
    /* JADX WARN: Type inference failed for: r0v39, types: [boolean, int] */
    /* JADX WARN: Type inference failed for: r0v45 */
    /* JADX WARN: Type inference failed for: r0v5, types: [p4.d$a] */
    /* JADX WARN: Type inference failed for: r1v0 */
    /* JADX WARN: Type inference failed for: r1v1 */
    /* JADX WARN: Type inference failed for: r1v104 */
    /* JADX WARN: Type inference failed for: r1v105 */
    /* JADX WARN: Type inference failed for: r1v106 */
    /* JADX WARN: Type inference failed for: r1v107 */
    /* JADX WARN: Type inference failed for: r1v108 */
    /* JADX WARN: Type inference failed for: r1v109 */
    /* JADX WARN: Type inference failed for: r1v110 */
    /* JADX WARN: Type inference failed for: r1v17, types: [i4.b] */
    /* JADX WARN: Type inference failed for: r1v18, types: [i4.b] */
    /* JADX WARN: Type inference failed for: r1v2, types: [i4.b] */
    /* JADX WARN: Type inference failed for: r1v20 */
    /* JADX WARN: Type inference failed for: r1v22 */
    /* JADX WARN: Type inference failed for: r1v4 */
    /* JADX WARN: Type inference failed for: r1v5, types: [i4.b] */
    /* JADX WARN: Type inference failed for: r7v1, types: [p4.a] */
    /* JADX WARN: Type inference failed for: r8v0, types: [p4.c] */
    /* JADX WARN: Type inference fix 'apply assigned field type' failed
    java.lang.UnsupportedOperationException: ArgType.getObject(), call class: class jadx.core.dex.instructions.args.ArgType$UnknownArg
    	at jadx.core.dex.instructions.args.ArgType.getObject(ArgType.java:596)
    	at jadx.core.dex.attributes.nodes.ClassTypeVarsAttr.getTypeVarsMapFor(ClassTypeVarsAttr.java:35)
    	at jadx.core.dex.nodes.utils.TypeUtils.replaceClassGenerics(TypeUtils.java:177)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.insertExplicitUseCast(FixTypesVisitor.java:397)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.tryFieldTypeWithNewCasts(FixTypesVisitor.java:359)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.applyFieldType(FixTypesVisitor.java:309)
    	at jadx.core.dex.visitors.typeinference.FixTypesVisitor.visit(FixTypesVisitor.java:94)
     */
    @Override // i4.e
    public final int g(i4.b bVar, j jVar) throws InterruptedException, IOException {
        ?? r10;
        boolean z10;
        int i10;
        boolean z11;
        String str;
        int i11;
        int iA;
        ?? r11;
        ?? r12;
        Object obj;
        byte b10;
        List listSingletonList;
        String str2;
        int iH;
        String str3;
        int i12;
        int i13;
        List listSingletonList2;
        String str4;
        int i14;
        int i15;
        String str5;
        String str6;
        MediaFormat mediaFormat;
        int i16;
        int i17;
        float f10;
        ColorInfo colorInfo;
        byte[] bArr;
        int i18;
        int i19;
        int i20;
        g gVar;
        int i21;
        g gVar2;
        int i22;
        d dVar = this;
        ?? r13 = bVar;
        dVar.Y = false;
        boolean z12 = true;
        while (z12 && !dVar.Y) {
            ?? r14 = dVar.f30802b;
            ?? r15 = r14.f30785c;
            Stack<p4.a.C0302a> stack = r14.f30784b;
            h.f(r14.f30786d != null);
            ?? r16 = r13;
            while (true) {
                boolean zIsEmpty = stack.isEmpty();
                l aVar = l.f24286a;
                if (zIsEmpty || r16.f24215c < stack.peek().f30791b) {
                    ?? r17 = 0;
                    if (r14.f30787e == 0) {
                        ?? r18 = bVar;
                        int i23 = 4;
                        long jB = r15.b(r18, true, false, 4);
                        if (jB == -2) {
                            byte[] bArr2 = r14.f30783a;
                            r18.f24217e = 0;
                            while (true) {
                                r18.b(bArr2, r17, i23, r17);
                                byte b11 = bArr2[r17];
                                int i24 = 0;
                                while (true) {
                                    if (i24 >= 8) {
                                        i11 = -1;
                                        break;
                                    }
                                    if ((c.f30794d[i24] & ((long) b11)) != 0) {
                                        i11 = i24 + 1;
                                        break;
                                    }
                                    i24++;
                                }
                                if (i11 != -1 && i11 <= 4) {
                                    iA = (int) c.a(i11, false, bArr2);
                                    d dVar2 = d.this;
                                    if (iA == 357149030 || iA == 524531317 || iA == 475249515 || iA == 374648427) {
                                        break;
                                    }
                                }
                                r18.f(1);
                                r17 = 0;
                                i23 = 4;
                            }
                            r18.f(i11);
                            jB = iA;
                        }
                        z10 = true;
                        if (jB == -1) {
                            z12 = false;
                            r12 = r18;
                        } else {
                            r14.f30788f = (int) jB;
                            r14.f30787e = 1;
                            r10 = r18;
                        }
                    } else {
                        r10 = bVar;
                        z10 = true;
                    }
                    if (r14.f30787e == z10) {
                        r14.f30789g = r15.b(r10, false, z10, 8);
                        r14.f30787e = 2;
                    }
                    ?? r19 = r14.f30786d;
                    int i25 = r14.f30788f;
                    d dVar3 = d.this;
                    switch (i25) {
                        case 131:
                        case 155:
                        case 159:
                        case 176:
                        case 179:
                        case 186:
                        case 215:
                        case 231:
                        case 241:
                        case 251:
                        case 16980:
                        case 17029:
                        case 17143:
                        case 18401:
                        case 18408:
                        case 20529:
                        case 20530:
                        case 21420:
                        case 21432:
                        case 21680:
                        case 21682:
                        case 21690:
                        case 21945:
                        case 21946:
                        case 21947:
                        case 21948:
                        case 21949:
                        case 22186:
                        case 22203:
                        case 25188:
                        case 2352003:
                        case 2807729:
                            i10 = 2;
                            break;
                        case 134:
                        case 17026:
                        case 2274716:
                            i10 = 3;
                            break;
                        case 160:
                        case 174:
                        case 183:
                        case 187:
                        case 224:
                        case 225:
                        case 18407:
                        case 19899:
                        case 20532:
                        case 20533:
                        case 21936:
                        case 21968:
                        case 25152:
                        case 28032:
                        case 30320:
                        case 290298740:
                        case 357149030:
                        case 374648427:
                        case 408125543:
                        case 440786851:
                        case 475249515:
                        case 524531317:
                            i10 = 1;
                            break;
                        case 161:
                        case 163:
                        case 16981:
                        case 18402:
                        case 21419:
                        case 25506:
                        case 30322:
                            i10 = 4;
                            break;
                        case 181:
                        case 17545:
                        case 21969:
                        case 21970:
                        case 21971:
                        case 21972:
                        case 21973:
                        case 21974:
                        case 21975:
                        case 21976:
                        case 21977:
                        case 21978:
                            i10 = 5;
                            break;
                        default:
                            i10 = 0;
                            break;
                    }
                    if (i10 != 0) {
                        if (i10 == 1) {
                            long j = r10.f24215c;
                            stack.add(new p4.a.C0302a(i25, r14.f30789g + j));
                            a aVar2 = r14.f30786d;
                            int i26 = r14.f30788f;
                            long j10 = r14.f30789g;
                            d dVar4 = d.this;
                            if (i26 == 160) {
                                z11 = false;
                                dVar4.Z = false;
                            } else if (i26 == 174) {
                                z11 = false;
                                dVar4.u = new b();
                            } else if (i26 != 187) {
                                if (i26 == 19899) {
                                    dVar4.f30822x = -1;
                                    dVar4.f30823y = -1L;
                                } else if (i26 == 20533) {
                                    dVar4.u.f30830e = true;
                                } else if (i26 == 21968) {
                                    dVar4.u.f30840p = true;
                                } else if (i26 == 408125543) {
                                    long j11 = dVar4.f30815p;
                                    if (j11 != -1 && j11 != j) {
                                        throw new b0("Multiple Segment elements not supported");
                                    }
                                    dVar4.f30815p = j;
                                    dVar4.f30816q = j10;
                                } else if (i26 == 475249515) {
                                    dVar4.D = new g();
                                    dVar4.E = new g();
                                } else if (i26 == 524531317 && !dVar4.f30821w) {
                                    if (!dVar4.f30805e || dVar4.A == -1) {
                                        dVar4.f30801a0.d(aVar);
                                        dVar4.f30821w = true;
                                    } else {
                                        dVar4.f30824z = true;
                                    }
                                }
                                z11 = false;
                            } else {
                                z11 = false;
                                dVar4.F = false;
                            }
                            r14.f30787e = z11 ? 1 : 0;
                        } else if (i10 == 2) {
                            long j12 = r14.f30789g;
                            if (j12 > 8) {
                                throw new b0("Invalid integer size: " + r14.f30789g);
                            }
                            r19.b(i25, r14.a(r10, (int) j12));
                            z11 = false;
                            r14.f30787e = 0;
                        } else if (i10 == 3) {
                            long j13 = r14.f30789g;
                            if (j13 > 2147483647L) {
                                throw new b0("String element size: " + r14.f30789g);
                            }
                            int i27 = (int) j13;
                            if (i27 == 0) {
                                str = "";
                            } else {
                                byte[] bArr3 = new byte[i27];
                                r10.e(bArr3, 0, i27, false);
                                str = new String(bArr3);
                            }
                            d dVar5 = d.this;
                            if (i25 == 134) {
                                dVar5.u.f30826a = str;
                            } else if (i25 != 17026) {
                                if (i25 == 2274716) {
                                    dVar5.u.K = str;
                                }
                            } else if (!"webm".equals(str) && !"matroska".equals(str)) {
                                throw new b0(a0.a.b("DocType ", str, " not supported"));
                            }
                            z11 = false;
                            r14.f30787e = 0;
                        } else if (i10 == 4) {
                            z11 = false;
                            r19.a(i25, (int) r14.f30789g, r10);
                            r14.f30787e = 0;
                        } else {
                            if (i10 != 5) {
                                throw new b0(r.f(i10, "Invalid element type "));
                            }
                            long j14 = r14.f30789g;
                            if (j14 != 4 && j14 != 8) {
                                throw new b0("Invalid float size: " + r14.f30789g);
                            }
                            int i28 = (int) j14;
                            long jA = r14.a(r10, i28);
                            double dIntBitsToFloat = i28 == 4 ? Float.intBitsToFloat((int) jA) : Double.longBitsToDouble(jA);
                            d dVar6 = d.this;
                            if (i25 == 181) {
                                dVar6.u.H = (int) dIntBitsToFloat;
                            } else if (i25 != 17545) {
                                switch (i25) {
                                    case 21969:
                                        dVar6.u.f30845v = (float) dIntBitsToFloat;
                                        break;
                                    case 21970:
                                        dVar6.u.f30846w = (float) dIntBitsToFloat;
                                        break;
                                    case 21971:
                                        dVar6.u.f30847x = (float) dIntBitsToFloat;
                                        break;
                                    case 21972:
                                        dVar6.u.f30848y = (float) dIntBitsToFloat;
                                        break;
                                    case 21973:
                                        dVar6.u.f30849z = (float) dIntBitsToFloat;
                                        break;
                                    case 21974:
                                        dVar6.u.A = (float) dIntBitsToFloat;
                                        break;
                                    case 21975:
                                        dVar6.u.B = (float) dIntBitsToFloat;
                                        break;
                                    case 21976:
                                        dVar6.u.C = (float) dIntBitsToFloat;
                                        break;
                                    case 21977:
                                        dVar6.u.D = (float) dIntBitsToFloat;
                                        break;
                                    case 21978:
                                        dVar6.u.E = (float) dIntBitsToFloat;
                                        break;
                                }
                            } else {
                                dVar6.f30818s = (long) dIntBitsToFloat;
                            }
                            z11 = false;
                            r14.f30787e = 0;
                        }
                        z12 = true;
                        r11 = r10;
                    } else {
                        r10.f((int) r14.f30789g);
                        r14.f30787e = 0;
                        r16 = r10;
                    }
                } else {
                    a aVar3 = r14.f30786d;
                    int i29 = stack.pop().f30790a;
                    d dVar7 = d.this;
                    SparseArray<b> sparseArray = dVar7.f30804d;
                    if (i29 == 160) {
                        if (dVar7.G == 2) {
                            if (!dVar7.Z) {
                                dVar7.O |= 1;
                            }
                            dVar7.a(sparseArray.get(dVar7.M), dVar7.H);
                            dVar7.G = 0;
                        }
                        r12 = bVar;
                        z12 = true;
                    } else if (i29 == 174) {
                        String str7 = dVar7.u.f30826a;
                        if ("V_VP8".equals(str7) || "V_VP9".equals(str7) || "V_MPEG2".equals(str7) || "V_MPEG4/ISO/SP".equals(str7) || "V_MPEG4/ISO/ASP".equals(str7) || "V_MPEG4/ISO/AP".equals(str7) || "V_MPEG4/ISO/AVC".equals(str7) || "V_MPEGH/ISO/HEVC".equals(str7) || "V_MS/VFW/FOURCC".equals(str7) || "A_OPUS".equals(str7) || "A_VORBIS".equals(str7) || "A_AAC".equals(str7) || "A_MPEG/L3".equals(str7) || "A_AC3".equals(str7)) {
                            obj = "V_MPEG4/ISO/AP";
                        } else {
                            obj = "V_MPEG4/ISO/AP";
                            if ("A_EAC3".equals(str7) || "A_TRUEHD".equals(str7) || "A_DTS".equals(str7) || "A_DTS/EXPRESS".equals(str7) || "A_DTS/LOSSLESS".equals(str7) || "A_FLAC".equals(str7) || "A_MS/ACM".equals(str7) || "A_PCM/INT/LIT".equals(str7) || "S_TEXT/UTF8".equals(str7) || "S_VOBSUB".equals(str7) || "S_HDMV/PGS".equals(str7)) {
                            }
                            dVar7.u = null;
                        }
                        b bVar2 = dVar7.u;
                        f fVar = dVar7.f30801a0;
                        int i30 = bVar2.f30827b;
                        long j15 = dVar7.f30819t;
                        String str8 = bVar2.f30826a;
                        str8.getClass();
                        switch (str8.hashCode()) {
                            case -2095576542:
                                if (str8.equals(obj)) {
                                    b10 = 0;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -2095575984:
                                if (str8.equals("V_MPEG4/ISO/SP")) {
                                    b10 = 1;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -1985379776:
                                if (str8.equals("A_MS/ACM")) {
                                    b10 = 2;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -1784763192:
                                if (str8.equals("A_TRUEHD")) {
                                    b10 = 3;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -1730367663:
                                if (str8.equals("A_VORBIS")) {
                                    b10 = 4;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -1482641357:
                                if (str8.equals("A_MPEG/L3")) {
                                    b10 = 5;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -1373388978:
                                if (str8.equals("V_MS/VFW/FOURCC")) {
                                    b10 = 6;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -538363189:
                                if (str8.equals("V_MPEG4/ISO/ASP")) {
                                    b10 = 7;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -538363109:
                                if (str8.equals("V_MPEG4/ISO/AVC")) {
                                    b10 = 8;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -425012669:
                                if (str8.equals("S_VOBSUB")) {
                                    b10 = 9;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case -356037306:
                                if (str8.equals("A_DTS/LOSSLESS")) {
                                    b10 = 10;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 62923557:
                                if (str8.equals("A_AAC")) {
                                    b10 = 11;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 62923603:
                                if (str8.equals("A_AC3")) {
                                    b10 = 12;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 62927045:
                                if (str8.equals("A_DTS")) {
                                    b10 = 13;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 82338133:
                                if (str8.equals("V_VP8")) {
                                    b10 = 14;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 82338134:
                                if (str8.equals("V_VP9")) {
                                    b10 = 15;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 99146302:
                                if (str8.equals("S_HDMV/PGS")) {
                                    b10 = 16;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 542569478:
                                if (str8.equals("A_DTS/EXPRESS")) {
                                    b10 = 17;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 725957860:
                                if (str8.equals("A_PCM/INT/LIT")) {
                                    b10 = 18;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 855502857:
                                if (str8.equals("V_MPEGH/ISO/HEVC")) {
                                    b10 = 19;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 1422270023:
                                if (str8.equals("S_TEXT/UTF8")) {
                                    b10 = 20;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 1809237540:
                                if (str8.equals("V_MPEG2")) {
                                    b10 = 21;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 1950749482:
                                if (str8.equals("A_EAC3")) {
                                    b10 = 22;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 1950789798:
                                if (str8.equals("A_FLAC")) {
                                    b10 = 23;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            case 1951062397:
                                if (str8.equals("A_OPUS")) {
                                    b10 = 24;
                                } else {
                                    b10 = -1;
                                }
                                break;
                            default:
                                b10 = -1;
                                break;
                        }
                        switch (b10) {
                            case 0:
                            case 1:
                            case 7:
                                j15 = j15;
                                byte[] bArr4 = bVar2.f30833h;
                                listSingletonList = bArr4 == null ? null : Collections.singletonList(bArr4);
                                str2 = "video/mp4v-es";
                                listSingletonList2 = listSingletonList;
                                str4 = str2;
                                i14 = -1;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16 || (i18 = bVar2.f30836l) == i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = (bVar2.j * i17) / (bVar2.f30834i * i18);
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f || bVar2.f30846w == -1.0f || bVar2.f30847x == -1.0f || bVar2.f30848y == -1.0f || bVar2.f30849z == -1.0f || bVar2.A == -1.0f || bVar2.B == -1.0f || bVar2.C == -1.0f || bVar2.D == -1.0f || bVar2.E == -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = new byte[25];
                                            ByteBuffer byteBufferWrap = ByteBuffer.wrap(bArr);
                                            byteBufferWrap.put((byte) 0);
                                            byteBufferWrap.putShort((short) ((bVar2.f30845v * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.f30846w * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.f30847x * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.f30848y * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.f30849z * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.A * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.B * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) ((bVar2.C * 50000.0f) + 0.5f));
                                            byteBufferWrap.putShort((short) (bVar2.D + 0.5f));
                                            byteBufferWrap.putShort((short) (bVar2.E + 0.5f));
                                            byteBufferWrap.putShort((short) bVar2.f30844t);
                                            byteBufferWrap.putShort((short) bVar2.u);
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6) && !"application/pgs".equals(str6)) {
                                            throw new b0("Unexpected MIME type.");
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK;
                                mVarK.h(mediaFormat);
                                b bVar3 = dVar7.u;
                                sparseArray.put(bVar3.f30827b, bVar3);
                                dVar7.u = null;
                                break;
                            case 2:
                                m mVar = new m(bVar2.f30833h);
                                try {
                                    int i31 = mVar.i();
                                    if (i31 != 1) {
                                        if (i31 == 65534) {
                                            mVar.w(24);
                                            long j16 = mVar.j();
                                            UUID uuid = f30800d0;
                                            if (j16 != uuid.getMostSignificantBits() || mVar.j() != uuid.getLeastSignificantBits()) {
                                            }
                                        }
                                        throw new b0("Non-PCM MS/ACM is unsupported");
                                    }
                                    iH = b5.r.h(bVar2.G);
                                    if (iH == 0) {
                                        throw new b0("Unsupported PCM bit depth: " + bVar2.G);
                                    }
                                    i15 = iH;
                                    str4 = "audio/raw";
                                    i14 = -1;
                                    listSingletonList2 = null;
                                    if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                        mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                    } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                        if (bVar2.f30837m == 0) {
                                            i19 = bVar2.f30835k;
                                            i16 = -1;
                                            if (i19 == -1) {
                                                i19 = bVar2.f30834i;
                                            }
                                            bVar2.f30835k = i19;
                                            i20 = bVar2.f30836l;
                                            if (i20 == -1) {
                                                i20 = bVar2.j;
                                            }
                                            bVar2.f30836l = i20;
                                        } else {
                                            i16 = -1;
                                        }
                                        i17 = bVar2.f30835k;
                                        if (i17 != i16) {
                                            f10 = -1.0f;
                                        } else {
                                            f10 = -1.0f;
                                        }
                                        if (bVar2.f30840p) {
                                            if (bVar2.f30845v != -1.0f) {
                                                bArr = null;
                                            } else {
                                                bArr = null;
                                            }
                                            colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                        } else {
                                            colorInfo = null;
                                        }
                                        mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                    } else {
                                        str6 = str4;
                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                            mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                        } else {
                                            if ("application/vobsub".equals(str6)) {
                                            }
                                            mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                        }
                                    }
                                    i4.m mVarK2 = fVar.k(bVar2.f30827b);
                                    bVar2.L = mVarK2;
                                    mVarK2.h(mediaFormat);
                                    b bVar4 = dVar7.u;
                                    sparseArray.put(bVar4.f30827b, bVar4);
                                    dVar7.u = null;
                                } catch (ArrayIndexOutOfBoundsException unused) {
                                    throw new b0("Error parsing MS/ACM codec private");
                                }
                                break;
                            case 3:
                                str3 = "audio/true-hd";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK3 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK3;
                                mVarK3.h(mediaFormat);
                                b bVar5 = dVar7.u;
                                sparseArray.put(bVar5.f30827b, bVar5);
                                dVar7.u = null;
                                break;
                            case 4:
                                j15 = j15;
                                byte[] bArr5 = bVar2.f30833h;
                                try {
                                    if (bArr5[0] != 2) {
                                        throw new b0("Error parsing vorbis codec private");
                                    }
                                    int i32 = 0;
                                    int i33 = 1;
                                    while (true) {
                                        i12 = bArr5[i33];
                                        if (i12 != -1) {
                                            break;
                                        }
                                        i32 += SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                        i33++;
                                    }
                                    int i34 = i33 + 1;
                                    int i35 = i32 + i12;
                                    int i36 = 0;
                                    while (true) {
                                        i13 = bArr5[i34];
                                        if (i13 != -1) {
                                            break;
                                        }
                                        i36 += SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                        i34++;
                                    }
                                    int i37 = i34 + 1;
                                    int i38 = i36 + i13;
                                    if (bArr5[i37] != 1) {
                                        throw new b0("Error parsing vorbis codec private");
                                    }
                                    byte[] bArr6 = new byte[i35];
                                    System.arraycopy(bArr5, i37, bArr6, 0, i35);
                                    int i39 = i37 + i35;
                                    if (bArr5[i39] != 3) {
                                        throw new b0("Error parsing vorbis codec private");
                                    }
                                    int i40 = i39 + i38;
                                    if (bArr5[i40] != 5) {
                                        throw new b0("Error parsing vorbis codec private");
                                    }
                                    byte[] bArr7 = new byte[bArr5.length - i40];
                                    System.arraycopy(bArr5, i40, bArr7, 0, bArr5.length - i40);
                                    ArrayList arrayList = new ArrayList(2);
                                    arrayList.add(bArr6);
                                    arrayList.add(bArr7);
                                    listSingletonList2 = arrayList;
                                    str4 = "audio/vorbis";
                                    i14 = 8192;
                                    i15 = -1;
                                    if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                        mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                    } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                        if (bVar2.f30837m == 0) {
                                            i19 = bVar2.f30835k;
                                            i16 = -1;
                                            if (i19 == -1) {
                                                i19 = bVar2.f30834i;
                                            }
                                            bVar2.f30835k = i19;
                                            i20 = bVar2.f30836l;
                                            if (i20 == -1) {
                                                i20 = bVar2.j;
                                            }
                                            bVar2.f30836l = i20;
                                        } else {
                                            i16 = -1;
                                        }
                                        i17 = bVar2.f30835k;
                                        if (i17 != i16) {
                                            f10 = -1.0f;
                                        } else {
                                            f10 = -1.0f;
                                        }
                                        if (bVar2.f30840p) {
                                            if (bVar2.f30845v != -1.0f) {
                                                bArr = null;
                                            } else {
                                                bArr = null;
                                            }
                                            colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                        } else {
                                            colorInfo = null;
                                        }
                                        mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                    } else {
                                        str6 = str4;
                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                            mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                        } else {
                                            if ("application/vobsub".equals(str6)) {
                                            }
                                            mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                        }
                                    }
                                    i4.m mVarK4 = fVar.k(bVar2.f30827b);
                                    bVar2.L = mVarK4;
                                    mVarK4.h(mediaFormat);
                                    b bVar6 = dVar7.u;
                                    sparseArray.put(bVar6.f30827b, bVar6);
                                    dVar7.u = null;
                                } catch (ArrayIndexOutOfBoundsException unused2) {
                                    throw new b0("Error parsing vorbis codec private");
                                }
                                break;
                            case 5:
                                j15 = j15;
                                str4 = "audio/mpeg";
                                i14 = 4096;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK5 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK5;
                                mVarK5.h(mediaFormat);
                                b bVar7 = dVar7.u;
                                sparseArray.put(bVar7.f30827b, bVar7);
                                dVar7.u = null;
                                break;
                            case 6:
                                j15 = j15;
                                m mVar2 = new m(bVar2.f30833h);
                                try {
                                    mVar2.x(16);
                                    long jH = mVar2.h();
                                    if (jH != 826496599) {
                                        throw new b0("Unsupported FourCC compression type: " + jH);
                                    }
                                    int i41 = mVar2.f4524b + 20;
                                    byte[] bArr8 = mVar2.f4523a;
                                    while (true) {
                                        if (i41 >= bArr8.length - 4) {
                                            throw new b0("Failed to find FourCC VC1 initialization data");
                                        }
                                        if (bArr8[i41] == 0 && bArr8[i41 + 1] == 0 && bArr8[i41 + 2] == 1 && bArr8[i41 + 3] == 15) {
                                            listSingletonList = Collections.singletonList(Arrays.copyOfRange(bArr8, i41, bArr8.length));
                                            str2 = "video/wvc1";
                                            break;
                                        }
                                        i41++;
                                    }
                                    listSingletonList2 = listSingletonList;
                                    str4 = str2;
                                    i14 = -1;
                                    i15 = -1;
                                    if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                        mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                    } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                        if (bVar2.f30837m == 0) {
                                            i19 = bVar2.f30835k;
                                            i16 = -1;
                                            if (i19 == -1) {
                                                i19 = bVar2.f30834i;
                                            }
                                            bVar2.f30835k = i19;
                                            i20 = bVar2.f30836l;
                                            if (i20 == -1) {
                                                i20 = bVar2.j;
                                            }
                                            bVar2.f30836l = i20;
                                        } else {
                                            i16 = -1;
                                        }
                                        i17 = bVar2.f30835k;
                                        if (i17 != i16) {
                                            f10 = -1.0f;
                                        } else {
                                            f10 = -1.0f;
                                        }
                                        if (bVar2.f30840p) {
                                            if (bVar2.f30845v != -1.0f) {
                                                bArr = null;
                                            } else {
                                                bArr = null;
                                            }
                                            colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                        } else {
                                            colorInfo = null;
                                        }
                                        mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                    } else {
                                        str6 = str4;
                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                            mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                        } else {
                                            if ("application/vobsub".equals(str6)) {
                                            }
                                            mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                        }
                                    }
                                    i4.m mVarK6 = fVar.k(bVar2.f30827b);
                                    bVar2.L = mVarK6;
                                    mVarK6.h(mediaFormat);
                                    b bVar8 = dVar7.u;
                                    sparseArray.put(bVar8.f30827b, bVar8);
                                    dVar7.u = null;
                                } catch (ArrayIndexOutOfBoundsException unused3) {
                                    throw new b0("Error parsing FourCC VC1 codec private");
                                }
                                break;
                            case 8:
                                j15 = j15;
                                m mVar3 = new m(bVar2.f30833h);
                                try {
                                    mVar3.w(4);
                                    int iN = (mVar3.n() & 3) + 1;
                                    if (iN == 3) {
                                        throw new b0();
                                    }
                                    ArrayList arrayList2 = new ArrayList();
                                    int iN2 = mVar3.n() & 31;
                                    for (int i42 = 0; i42 < iN2; i42++) {
                                        arrayList2.add(k.c(mVar3));
                                    }
                                    int iN3 = mVar3.n();
                                    for (int i43 = 0; i43 < iN3; i43++) {
                                        arrayList2.add(k.c(mVar3));
                                    }
                                    Pair pairCreate = Pair.create(arrayList2, Integer.valueOf(iN));
                                    listSingletonList = (List) pairCreate.first;
                                    bVar2.M = ((Integer) pairCreate.second).intValue();
                                    str2 = MimeTypes.VIDEO_H264;
                                    listSingletonList2 = listSingletonList;
                                    str4 = str2;
                                    i14 = -1;
                                    i15 = -1;
                                    if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                        mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                    } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                        if (bVar2.f30837m == 0) {
                                            i19 = bVar2.f30835k;
                                            i16 = -1;
                                            if (i19 == -1) {
                                                i19 = bVar2.f30834i;
                                            }
                                            bVar2.f30835k = i19;
                                            i20 = bVar2.f30836l;
                                            if (i20 == -1) {
                                                i20 = bVar2.j;
                                            }
                                            bVar2.f30836l = i20;
                                        } else {
                                            i16 = -1;
                                        }
                                        i17 = bVar2.f30835k;
                                        if (i17 != i16) {
                                            f10 = -1.0f;
                                        } else {
                                            f10 = -1.0f;
                                        }
                                        if (bVar2.f30840p) {
                                            if (bVar2.f30845v != -1.0f) {
                                                bArr = null;
                                            } else {
                                                bArr = null;
                                            }
                                            colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                        } else {
                                            colorInfo = null;
                                        }
                                        mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                    } else {
                                        str6 = str4;
                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                            mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                        } else {
                                            if ("application/vobsub".equals(str6)) {
                                            }
                                            mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                        }
                                    }
                                    i4.m mVarK7 = fVar.k(bVar2.f30827b);
                                    bVar2.L = mVarK7;
                                    mVarK7.h(mediaFormat);
                                    b bVar9 = dVar7.u;
                                    sparseArray.put(bVar9.f30827b, bVar9);
                                    dVar7.u = null;
                                } catch (ArrayIndexOutOfBoundsException unused4) {
                                    throw new b0("Error parsing AVC codec private");
                                }
                                break;
                            case 9:
                                j15 = j15;
                                str4 = "application/vobsub";
                                listSingletonList2 = Collections.singletonList(bVar2.f30833h);
                                i14 = -1;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK8 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK8;
                                mVarK8.h(mediaFormat);
                                b bVar10 = dVar7.u;
                                sparseArray.put(bVar10.f30827b, bVar10);
                                dVar7.u = null;
                                break;
                            case 10:
                                str3 = "audio/vnd.dts.hd";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK9 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK9;
                                mVarK9.h(mediaFormat);
                                b bVar11 = dVar7.u;
                                sparseArray.put(bVar11.f30827b, bVar11);
                                dVar7.u = null;
                                break;
                            case 11:
                                j15 = j15;
                                listSingletonList = Collections.singletonList(bVar2.f30833h);
                                str2 = "audio/mp4a-latm";
                                listSingletonList2 = listSingletonList;
                                str4 = str2;
                                i14 = -1;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK10 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK10;
                                mVarK10.h(mediaFormat);
                                b bVar12 = dVar7.u;
                                sparseArray.put(bVar12.f30827b, bVar12);
                                dVar7.u = null;
                                break;
                            case 12:
                                str3 = "audio/ac3";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK11 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK11;
                                mVarK11.h(mediaFormat);
                                b bVar13 = dVar7.u;
                                sparseArray.put(bVar13.f30827b, bVar13);
                                dVar7.u = null;
                                break;
                            case 13:
                            case 17:
                                str3 = "audio/vnd.dts";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK12 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK12;
                                mVarK12.h(mediaFormat);
                                b bVar14 = dVar7.u;
                                sparseArray.put(bVar14.f30827b, bVar14);
                                dVar7.u = null;
                                break;
                            case 14:
                                str3 = "video/x-vnd.on2.vp8";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK13 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK13;
                                mVarK13.h(mediaFormat);
                                b bVar15 = dVar7.u;
                                sparseArray.put(bVar15.f30827b, bVar15);
                                dVar7.u = null;
                                break;
                            case 15:
                                str3 = "video/x-vnd.on2.vp9";
                                str4 = str3;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK14 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK14;
                                mVarK14.h(mediaFormat);
                                b bVar16 = dVar7.u;
                                sparseArray.put(bVar16.f30827b, bVar16);
                                dVar7.u = null;
                                break;
                            case 16:
                                j15 = j15;
                                str4 = "application/pgs";
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK15 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK15;
                                mVarK15.h(mediaFormat);
                                b bVar17 = dVar7.u;
                                sparseArray.put(bVar17.f30827b, bVar17);
                                dVar7.u = null;
                                break;
                            case 18:
                                iH = b5.r.h(bVar2.G);
                                if (iH == 0) {
                                    throw new b0("Unsupported PCM bit depth: " + bVar2.G);
                                }
                                i15 = iH;
                                str4 = "audio/raw";
                                i14 = -1;
                                listSingletonList2 = null;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK16 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK16;
                                mVarK16.h(mediaFormat);
                                b bVar18 = dVar7.u;
                                sparseArray.put(bVar18.f30827b, bVar18);
                                dVar7.u = null;
                                break;
                            case 19:
                                m mVar4 = new m(bVar2.f30833h);
                                try {
                                    mVar4.w(21);
                                    int iN4 = mVar4.n() & 3;
                                    int iN5 = mVar4.n();
                                    int i44 = mVar4.f4524b;
                                    int i45 = 0;
                                    for (int i46 = 0; i46 < iN5; i46++) {
                                        mVar4.x(1);
                                        int iS = mVar4.s();
                                        for (int i47 = 0; i47 < iS; i47++) {
                                            int iS2 = mVar4.s();
                                            i45 = iS2 + 4 + i45;
                                            mVar4.x(iS2);
                                        }
                                    }
                                    mVar4.w(i44);
                                    byte[] bArr9 = new byte[i45];
                                    int i48 = 0;
                                    int i49 = 0;
                                    while (i48 < iN5) {
                                        mVar4.x(1);
                                        int iS3 = mVar4.s();
                                        int i50 = 0;
                                        while (i50 < iS3) {
                                            int i51 = iN4;
                                            int iS4 = mVar4.s();
                                            System.arraycopy(k.f4503a, 0, bArr9, i49, 4);
                                            int i52 = i49 + 4;
                                            System.arraycopy(mVar4.f4523a, mVar4.f4524b, bArr9, i52, iS4);
                                            i49 = i52 + iS4;
                                            mVar4.x(iS4);
                                            i50++;
                                            iN4 = i51;
                                            iN5 = iN5;
                                            i48 = i48;
                                            j15 = j15;
                                        }
                                        i48++;
                                    }
                                    j15 = j15;
                                    Pair pairCreate2 = Pair.create(i45 == 0 ? null : Collections.singletonList(bArr9), Integer.valueOf(iN4 + 1));
                                    listSingletonList = (List) pairCreate2.first;
                                    bVar2.M = ((Integer) pairCreate2.second).intValue();
                                    str2 = MimeTypes.VIDEO_H265;
                                    listSingletonList2 = listSingletonList;
                                    str4 = str2;
                                    i14 = -1;
                                    i15 = -1;
                                    if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                        mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                    } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                        if (bVar2.f30837m == 0) {
                                            i19 = bVar2.f30835k;
                                            i16 = -1;
                                            if (i19 == -1) {
                                                i19 = bVar2.f30834i;
                                            }
                                            bVar2.f30835k = i19;
                                            i20 = bVar2.f30836l;
                                            if (i20 == -1) {
                                                i20 = bVar2.j;
                                            }
                                            bVar2.f30836l = i20;
                                        } else {
                                            i16 = -1;
                                        }
                                        i17 = bVar2.f30835k;
                                        if (i17 != i16) {
                                            f10 = -1.0f;
                                        } else {
                                            f10 = -1.0f;
                                        }
                                        if (bVar2.f30840p) {
                                            if (bVar2.f30845v != -1.0f) {
                                                bArr = null;
                                            } else {
                                                bArr = null;
                                            }
                                            colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                        } else {
                                            colorInfo = null;
                                        }
                                        mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                    } else {
                                        str6 = str4;
                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                            mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                        } else {
                                            if ("application/vobsub".equals(str6)) {
                                            }
                                            mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                        }
                                    }
                                    i4.m mVarK17 = fVar.k(bVar2.f30827b);
                                    bVar2.L = mVarK17;
                                    mVarK17.h(mediaFormat);
                                    b bVar19 = dVar7.u;
                                    sparseArray.put(bVar19.f30827b, bVar19);
                                    dVar7.u = null;
                                } catch (ArrayIndexOutOfBoundsException unused5) {
                                    throw new b0("Error parsing HEVC codec private");
                                }
                                break;
                            case 20:
                                str4 = MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP;
                                j15 = j15;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK18 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK18;
                                mVarK18.h(mediaFormat);
                                b bVar110 = dVar7.u;
                                sparseArray.put(bVar110.f30827b, bVar110);
                                dVar7.u = null;
                                break;
                            case 21:
                                str5 = "video/mpeg2";
                                str4 = str5;
                                j15 = j15;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK19 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK19;
                                mVarK19.h(mediaFormat);
                                b bVar111 = dVar7.u;
                                sparseArray.put(bVar111.f30827b, bVar111);
                                dVar7.u = null;
                                break;
                            case 22:
                                str5 = "audio/eac3";
                                str4 = str5;
                                j15 = j15;
                                i14 = -1;
                                listSingletonList2 = null;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK110 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK110;
                                mVarK110.h(mediaFormat);
                                b bVar112 = dVar7.u;
                                sparseArray.put(bVar112.f30827b, bVar112);
                                dVar7.u = null;
                                break;
                            case 23:
                                listSingletonList2 = Collections.singletonList(bVar2.f30833h);
                                str4 = "audio/x-flac";
                                j15 = j15;
                                i14 = -1;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK111 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK111;
                                mVarK111.h(mediaFormat);
                                b bVar113 = dVar7.u;
                                sparseArray.put(bVar113.f30827b, bVar113);
                                dVar7.u = null;
                                break;
                            case 24:
                                ArrayList arrayList3 = new ArrayList(3);
                                arrayList3.add(bVar2.f30833h);
                                arrayList3.add(ByteBuffer.allocate(8).order(ByteOrder.nativeOrder()).putLong(bVar2.I).array());
                                arrayList3.add(ByteBuffer.allocate(8).order(ByteOrder.nativeOrder()).putLong(bVar2.J).array());
                                listSingletonList2 = arrayList3;
                                str4 = "audio/opus";
                                j15 = j15;
                                i14 = 5760;
                                i15 = -1;
                                if (i.d(str4).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                                    mediaFormat = MediaFormat.f(Integer.toString(i30), str4, -1, i14, j15, bVar2.F, bVar2.H, listSingletonList2, bVar2.K, i15);
                                } else if (i.d(str4).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                                    if (bVar2.f30837m == 0) {
                                        i19 = bVar2.f30835k;
                                        i16 = -1;
                                        if (i19 == -1) {
                                            i19 = bVar2.f30834i;
                                        }
                                        bVar2.f30835k = i19;
                                        i20 = bVar2.f30836l;
                                        if (i20 == -1) {
                                            i20 = bVar2.j;
                                        }
                                        bVar2.f30836l = i20;
                                    } else {
                                        i16 = -1;
                                    }
                                    i17 = bVar2.f30835k;
                                    if (i17 != i16) {
                                        f10 = -1.0f;
                                    } else {
                                        f10 = -1.0f;
                                    }
                                    if (bVar2.f30840p) {
                                        if (bVar2.f30845v != -1.0f) {
                                            bArr = null;
                                        } else {
                                            bArr = null;
                                        }
                                        colorInfo = new ColorInfo(bVar2.f30841q, bVar2.f30843s, bArr, bVar2.f30842r);
                                    } else {
                                        colorInfo = null;
                                    }
                                    mediaFormat = MediaFormat.i(Integer.toString(i30), str4, -1, i14, j15, bVar2.f30834i, bVar2.j, listSingletonList2, -1, f10, bVar2.f30838n, bVar2.f30839o, colorInfo);
                                } else {
                                    str6 = str4;
                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str6)) {
                                        mediaFormat = MediaFormat.g(-1, j15, Long.MAX_VALUE, Integer.toString(i30), str6, bVar2.K);
                                    } else {
                                        if ("application/vobsub".equals(str6)) {
                                        }
                                        mediaFormat = new MediaFormat(Integer.toString(i30), str6, -1, -1, j15, -1, -1, -1, -1.0f, -1, -1, bVar2.K, Long.MAX_VALUE, listSingletonList2, false, -1, -1, -1, -1, -1, null, -1, null);
                                    }
                                }
                                i4.m mVarK112 = fVar.k(bVar2.f30827b);
                                bVar2.L = mVarK112;
                                mVarK112.h(mediaFormat);
                                b bVar114 = dVar7.u;
                                sparseArray.put(bVar114.f30827b, bVar114);
                                dVar7.u = null;
                                break;
                            default:
                                throw new b0("Unrecognized codec identifier.");
                        }
                    } else {
                        if (i29 == 19899) {
                            int i53 = dVar7.f30822x;
                            if (i53 != -1) {
                                long j17 = dVar7.f30823y;
                                if (j17 != -1) {
                                    if (i53 == 475249515) {
                                        dVar7.A = j17;
                                    }
                                }
                            }
                            throw new b0("Mandatory element SeekID or SeekPosition not found");
                        }
                        if (i29 == 25152) {
                            b bVar20 = dVar7.u;
                            if (bVar20.f30830e) {
                                byte[] bArr10 = bVar20.f30832g;
                                if (bArr10 == null) {
                                    throw new b0("Encrypted Track found but ContentEncKeyID was not found");
                                }
                                if (!dVar7.f30820v) {
                                    f fVar2 = dVar7.f30801a0;
                                    h4.a.b bVar21 = new h4.a.b(MimeTypes.VIDEO_WEBM, bArr10);
                                    h4.a.c cVar = new h4.a.c();
                                    cVar.f23830a = bVar21;
                                    fVar2.f(cVar);
                                    dVar7.f30820v = true;
                                }
                            }
                        } else if (i29 == 28032) {
                            b bVar22 = dVar7.u;
                            if (bVar22.f30830e && bVar22.f30831f != null) {
                                throw new b0("Combining encryption and compression is not supported");
                            }
                        } else if (i29 == 357149030) {
                            if (dVar7.f30817r == -1) {
                                dVar7.f30817r = 1000000L;
                            }
                            long j18 = dVar7.f30818s;
                            if (j18 != -1) {
                                dVar7.f30819t = dVar7.h(j18);
                            }
                        } else if (i29 == 374648427) {
                            if (sparseArray.size() == 0) {
                                throw new b0("No valid tracks were found");
                            }
                            dVar7.f30801a0.e();
                        } else if (i29 == 475249515 && !dVar7.f30821w) {
                            f fVar3 = dVar7.f30801a0;
                            if (dVar7.f30815p == -1 || dVar7.f30819t == -1 || (gVar = dVar7.D) == null || (i21 = gVar.f4468a) == 0 || (gVar2 = dVar7.E) == null || gVar2.f4468a != i21) {
                                dVar7.D = null;
                                dVar7.E = null;
                            } else {
                                int[] iArr = new int[i21];
                                long[] jArr = new long[i21];
                                long[] jArr2 = new long[i21];
                                long[] jArr3 = new long[i21];
                                for (int i54 = 0; i54 < i21; i54++) {
                                    jArr3[i54] = dVar7.D.a(i54);
                                    jArr[i54] = dVar7.E.a(i54) + dVar7.f30815p;
                                }
                                int i55 = 0;
                                while (true) {
                                    i22 = i21 - 1;
                                    if (i55 >= i22) {
                                        break;
                                    }
                                    int i56 = i55 + 1;
                                    iArr[i55] = (int) (jArr[i56] - jArr[i55]);
                                    jArr2[i55] = jArr3[i56] - jArr3[i55];
                                    i55 = i56;
                                }
                                iArr[i22] = (int) ((dVar7.f30815p + dVar7.f30816q) - jArr[i22]);
                                jArr2[i22] = dVar7.f30819t - jArr3[i22];
                                dVar7.D = null;
                                dVar7.E = null;
                                aVar = new i4.a(iArr, jArr, jArr2, jArr3);
                            }
                            fVar3.d(aVar);
                            dVar7.f30821w = true;
                        }
                    }
                    r12 = bVar;
                    z12 = true;
                }
                z11 = false;
                r11 = r12;
            }
            if (z12) {
                long j19 = r11.f24215c;
                dVar = this;
                if (dVar.f30824z) {
                    dVar.B = j19;
                    jVar.f24265a = dVar.A;
                    dVar.f30824z = z11;
                    return 1;
                }
                if (dVar.f30821w) {
                    long j20 = dVar.B;
                    if (j20 != -1) {
                        jVar.f24265a = j20;
                        dVar.B = -1L;
                        return 1;
                    }
                } else {
                    continue;
                }
            } else {
                dVar = this;
            }
            r13 = r11;
        }
        return z12 ? 0 : -1;
    }

    public final long h(long j) throws b0 {
        long j10 = this.f30817r;
        if (j10 != -1) {
            return b5.r.m(j, j10, 1000L);
        }
        throw new b0("Can't scale timecode prior to timecodeScale being set.");
    }

    public final void i(i4.b bVar, b bVar2, int i10) throws InterruptedException, IOException {
        int i11;
        if ("S_TEXT/UTF8".equals(bVar2.f30826a)) {
            int i12 = 32 + i10;
            m mVar = this.f30811l;
            if (mVar.b() < i12) {
                mVar.f4523a = Arrays.copyOf(f30798b0, i12 + i10);
            }
            bVar.e(mVar.f4523a, 32, i10, false);
            mVar.w(0);
            mVar.v(i12);
            return;
        }
        i4.m mVar2 = bVar2.L;
        boolean z10 = this.Q;
        m mVar3 = this.f30810k;
        if (!z10) {
            if (bVar2.f30830e) {
                this.O &= -3;
                boolean z11 = this.R;
                m mVar4 = this.f30808h;
                if (!z11) {
                    bVar.e(mVar4.f4523a, 0, 1, false);
                    this.P++;
                    byte b10 = mVar4.f4523a[0];
                    if ((b10 & 128) == 128) {
                        throw new b0("Extension bit is set in signal byte");
                    }
                    this.U = b10;
                    this.R = true;
                }
                byte b11 = this.U;
                if ((b11 & 1) == 1) {
                    boolean z12 = (b11 & 2) == 2;
                    this.O |= 2;
                    if (!this.S) {
                        m mVar5 = this.f30812m;
                        bVar.e(mVar5.f4523a, 0, 8, false);
                        this.P += 8;
                        this.S = true;
                        mVar4.f4523a[0] = (byte) ((z12 ? 128 : 0) | 8);
                        mVar4.w(0);
                        mVar2.i(1, mVar4);
                        this.X++;
                        mVar5.w(0);
                        mVar2.i(8, mVar5);
                        this.X += 8;
                    }
                    if (z12) {
                        if (!this.T) {
                            bVar.e(mVar4.f4523a, 0, 1, false);
                            this.P++;
                            mVar4.w(0);
                            this.V = mVar4.n();
                            this.T = true;
                        }
                        int i13 = this.V * 4;
                        if (mVar4.f4525c < i13) {
                            mVar4.u(i13, new byte[i13]);
                        }
                        bVar.e(mVar4.f4523a, 0, i13, false);
                        this.P += i13;
                        mVar4.w(0);
                        mVar4.v(i13);
                        short s10 = (short) ((this.V / 2) + 1);
                        int i14 = (s10 * 6) + 2;
                        ByteBuffer byteBuffer = this.f30814o;
                        if (byteBuffer == null || byteBuffer.capacity() < i14) {
                            this.f30814o = ByteBuffer.allocate(i14);
                        }
                        this.f30814o.position(0);
                        this.f30814o.putShort(s10);
                        int i15 = 0;
                        int i16 = 0;
                        while (true) {
                            i11 = this.V;
                            if (i15 >= i11) {
                                break;
                            }
                            int iQ = mVar4.q();
                            if (i15 % 2 == 0) {
                                this.f30814o.putShort((short) (iQ - i16));
                            } else {
                                this.f30814o.putInt(iQ - i16);
                            }
                            i15++;
                            i16 = iQ;
                        }
                        int i17 = (i10 - this.P) - i16;
                        if (i11 % 2 == 1) {
                            this.f30814o.putInt(i17);
                        } else {
                            this.f30814o.putShort((short) i17);
                            this.f30814o.putInt(0);
                        }
                        byte[] bArrArray = this.f30814o.array();
                        m mVar6 = this.f30813n;
                        mVar6.u(i14, bArrArray);
                        mVar2.i(i14, mVar6);
                        this.X += i14;
                    }
                }
            } else {
                byte[] bArr = bVar2.f30831f;
                if (bArr != null) {
                    mVar3.u(bArr.length, bArr);
                }
            }
            this.Q = true;
        }
        int i18 = i10 + mVar3.f4525c;
        if (!"V_MPEG4/ISO/AVC".equals(bVar2.f30826a) && !"V_MPEGH/ISO/HEVC".equals(bVar2.f30826a)) {
            while (true) {
                int i19 = this.P;
                if (i19 >= i18) {
                    break;
                } else {
                    d(bVar, mVar2, i18 - i19);
                }
            }
        } else {
            m mVar7 = this.f30807g;
            byte[] bArr2 = mVar7.f4523a;
            bArr2[0] = 0;
            bArr2[1] = 0;
            bArr2[2] = 0;
            int i20 = bVar2.M;
            int i21 = 4 - i20;
            while (this.P < i18) {
                int i22 = this.W;
                if (i22 == 0) {
                    int iMin = Math.min(i20, mVar3.a());
                    bVar.e(bArr2, i21 + iMin, i20 - iMin, false);
                    if (iMin > 0) {
                        mVar3.c(i21, bArr2, iMin);
                    }
                    this.P += i20;
                    mVar7.w(0);
                    this.W = mVar7.q();
                    m mVar8 = this.f30806f;
                    mVar8.w(0);
                    mVar2.i(4, mVar8);
                    this.X += 4;
                } else {
                    this.W = i22 - d(bVar, mVar2, i22);
                }
            }
        }
        if ("A_VORBIS".equals(bVar2.f30826a)) {
            m mVar9 = this.f30809i;
            mVar9.w(0);
            mVar2.i(4, mVar9);
            this.X += 4;
        }
    }
}
