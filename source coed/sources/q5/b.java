package q5;

import android.util.Pair;
import android.util.SparseArray;
import c5.c1;
import c5.f;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.drm.DrmInitData;
import com.google.android.exoplayer2.video.ColorInfo;
import com.google.android.gms.common.api.internal.z;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.unity3d.services.core.device.MimeTypes;
import d7.j0;
import d7.p;
import d7.q;
import d7.s;
import d7.t;
import d7.x;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.HashMap;
import java.util.List;
import java.util.Locale;
import java.util.Map;
import java.util.UUID;
import l5.e;
import l5.h;
import l5.i;
import l5.j;
import l5.u;
import l5.w;
import org.checkerframework.checker.nullness.qual.EnsuresNonNull;
import org.checkerframework.checker.nullness.qual.RequiresNonNull;
import org.iq80.snappy.SnappyFramed;
import org.videolan.libvlc.media.MediaPlayer;
import q9.r;

/* JADX INFO: loaded from: classes.dex */
public final class b implements h {

    /* JADX INFO: renamed from: b0, reason: collision with root package name */
    public static final byte[] f31309b0 = {49, 10, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 32, 45, 45, 62, 32, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 48, 48, 10};

    /* JADX INFO: renamed from: c0, reason: collision with root package name */
    public static final byte[] f31310c0;

    /* JADX INFO: renamed from: d0, reason: collision with root package name */
    public static final byte[] f31311d0;

    /* JADX INFO: renamed from: e0, reason: collision with root package name */
    public static final UUID f31312e0;

    /* JADX INFO: renamed from: f0, reason: collision with root package name */
    public static final Map<String, Integer> f31313f0;
    public long A;
    public long B;
    public q C;
    public q D;
    public boolean E;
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
    public int R;
    public int S;
    public int T;
    public boolean U;
    public boolean V;
    public boolean W;
    public int X;
    public byte Y;
    public boolean Z;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final q5.a f31314a;

    /* JADX INFO: renamed from: a0, reason: collision with root package name */
    public j f31315a0;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final d f31316b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final SparseArray<C0309b> f31317c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f31318d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final x f31319e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final x f31320f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f31321g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final x f31322h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final x f31323i;
    public final x j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final x f31324k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final x f31325l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final x f31326m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final x f31327n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public ByteBuffer f31328o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public long f31329p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public long f31330q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public long f31331r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public long f31332s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public long f31333t;
    public C0309b u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public boolean f31334v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public int f31335w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f31336x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f31337y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public long f31338z;

    public final class a {
        public a() {
        }

        /* JADX WARN: Code duplicated, block: B:131:0x0295  */
        public final void a(int i10, int i11, i iVar) throws IOException {
            char c10;
            char c11;
            long j;
            int i12;
            int i13;
            int i14;
            int i15;
            int i16;
            b bVar = b.this;
            d dVar = bVar.f31316b;
            SparseArray<C0309b> sparseArray = bVar.f31317c;
            x xVar = bVar.f31323i;
            x xVar2 = bVar.f31321g;
            int i17 = 1;
            int i18 = 0;
            if (i10 != 161 && i10 != 163) {
                if (i10 == 165) {
                    if (bVar.G != 2) {
                        return;
                    }
                    C0309b c0309b = sparseArray.get(bVar.M);
                    int i19 = bVar.P;
                    x xVar3 = bVar.f31327n;
                    if (i19 != 4 || !"V_VP9".equals(c0309b.f31341b)) {
                        iVar.n(i11);
                        return;
                    } else {
                        xVar3.x(i11);
                        iVar.readFully(xVar3.f21581a, 0, i11);
                        return;
                    }
                }
                if (i10 == 16877) {
                    bVar.c(i10);
                    C0309b c0309b2 = bVar.u;
                    int i20 = c0309b2.f31346g;
                    if (i20 != 1685485123 && i20 != 1685480259) {
                        iVar.n(i11);
                        return;
                    }
                    byte[] bArr = new byte[i11];
                    c0309b2.N = bArr;
                    iVar.readFully(bArr, 0, i11);
                    return;
                }
                if (i10 == 16981) {
                    bVar.c(i10);
                    C0309b c0309b3 = bVar.u;
                    byte[] bArr2 = new byte[i11];
                    c0309b3.f31348i = bArr2;
                    iVar.readFully(bArr2, 0, i11);
                    return;
                }
                if (i10 == 18402) {
                    byte[] bArr3 = new byte[i11];
                    iVar.readFully(bArr3, 0, i11);
                    bVar.c(i10);
                    bVar.u.j = new w.a(1, 0, bArr3, 0);
                    return;
                }
                if (i10 == 21419) {
                    Arrays.fill(xVar.f21581a, (byte) 0);
                    iVar.readFully(xVar.f21581a, 4 - i11, i11);
                    xVar.A(0);
                    bVar.f31335w = (int) xVar.r();
                    return;
                }
                if (i10 == 25506) {
                    bVar.c(i10);
                    C0309b c0309b4 = bVar.u;
                    byte[] bArr4 = new byte[i11];
                    c0309b4.f31349k = bArr4;
                    iVar.readFully(bArr4, 0, i11);
                    return;
                }
                if (i10 != 30322) {
                    throw c1.a(null, "Unexpected id: " + i10);
                }
                bVar.c(i10);
                C0309b c0309b5 = bVar.u;
                byte[] bArr5 = new byte[i11];
                c0309b5.f31359v = bArr5;
                iVar.readFully(bArr5, 0, i11);
                return;
            }
            if (bVar.G == 0) {
                bVar.M = (int) dVar.b(iVar, false, true, 8);
                bVar.N = dVar.f31376c;
                bVar.I = -9223372036854775807L;
                bVar.G = 1;
                xVar2.x(0);
            }
            C0309b c0309b6 = sparseArray.get(bVar.M);
            if (c0309b6 == null) {
                iVar.n(i11 - bVar.N);
                bVar.G = 0;
                return;
            }
            c0309b6.X.getClass();
            if (bVar.G == 1) {
                bVar.h(iVar, 3);
                int i21 = (xVar2.f21581a[2] & 6) >> 1;
                byte b10 = 255;
                if (i21 == 0) {
                    bVar.K = 1;
                    int[] iArr = bVar.L;
                    if (iArr == null) {
                        iArr = new int[1];
                    } else if (iArr.length < 1) {
                        iArr = new int[Math.max(iArr.length * 2, 1)];
                    }
                    bVar.L = iArr;
                    iArr[0] = (i11 - bVar.N) - 3;
                } else {
                    bVar.h(iVar, 4);
                    int i22 = (xVar2.f21581a[3] & SnappyFramed.STREAM_IDENTIFIER_FLAG) + 1;
                    bVar.K = i22;
                    int[] iArr2 = bVar.L;
                    if (iArr2 == null) {
                        iArr2 = new int[i22];
                    } else if (iArr2.length < i22) {
                        iArr2 = new int[Math.max(iArr2.length * 2, i22)];
                    }
                    bVar.L = iArr2;
                    if (i21 == 2) {
                        int i23 = (i11 - bVar.N) - 4;
                        int i24 = bVar.K;
                        Arrays.fill(iArr2, 0, i24, i23 / i24);
                    } else {
                        if (i21 == 1) {
                            int i25 = 0;
                            int i26 = 0;
                            int i27 = 4;
                            while (true) {
                                i13 = bVar.K - 1;
                                if (i25 >= i13) {
                                    break;
                                }
                                bVar.L[i25] = 0;
                                while (true) {
                                    i14 = i27 + 1;
                                    bVar.h(iVar, i14);
                                    int i28 = xVar2.f21581a[i27] & 255;
                                    int[] iArr3 = bVar.L;
                                    i15 = iArr3[i25] + i28;
                                    iArr3[i25] = i15;
                                    if (i28 != 255) {
                                        break;
                                    } else {
                                        i27 = i14;
                                    }
                                }
                                i26 += i15;
                                i25++;
                                i27 = i14;
                            }
                            bVar.L[i13] = ((i11 - bVar.N) - i27) - i26;
                        } else {
                            if (i21 != 3) {
                                throw c1.a(null, "Unexpected lacing value: " + i21);
                            }
                            int i29 = 0;
                            int i30 = 0;
                            int i31 = 4;
                            while (true) {
                                int i32 = bVar.K - i17;
                                if (i29 >= i32) {
                                    c10 = 1;
                                    c11 = 0;
                                    bVar.L[i32] = ((i11 - bVar.N) - i31) - i30;
                                    break;
                                }
                                bVar.L[i29] = i18;
                                int i33 = i31 + 1;
                                bVar.h(iVar, i33);
                                if (xVar2.f21581a[i31] == 0) {
                                    throw c1.a(null, "No valid varint length mask found");
                                }
                                int i34 = 0;
                                while (true) {
                                    if (i34 >= 8) {
                                        j = 0;
                                        i12 = i33;
                                        break;
                                    }
                                    int i35 = 1 << (7 - i34);
                                    if ((xVar2.f21581a[i31] & i35) != 0) {
                                        i12 = i33 + i34;
                                        bVar.h(iVar, i12);
                                        j = xVar2.f21581a[i31] & b10 & (~i35);
                                        while (i33 < i12) {
                                            j = (j << 8) | ((long) (xVar2.f21581a[i33] & b10));
                                            i33++;
                                            b10 = 255;
                                        }
                                        if (i29 <= 0) {
                                            break;
                                        }
                                        j -= (1 << ((i34 * 7) + 6)) - 1;
                                        break;
                                    }
                                    i34++;
                                    b10 = 255;
                                }
                                if (j < -2147483648L || j > 2147483647L) {
                                    throw c1.a(null, "EBML lacing sample size out of range.");
                                }
                                int i36 = (int) j;
                                int[] iArr4 = bVar.L;
                                if (i29 != 0) {
                                    i36 += iArr4[i29 - 1];
                                }
                                iArr4[i29] = i36;
                                i30 += i36;
                                i29++;
                                i31 = i12;
                                b10 = 255;
                                i17 = 1;
                                i18 = 0;
                            }
                        }
                        byte[] bArr6 = xVar2.f21581a;
                        bVar.H = bVar.k((bArr6[c10] & 255) | (bArr6[c11] << 8)) + bVar.B;
                        if (c0309b6.f31343d != 2 || (i10 == 163 && (xVar2.f21581a[2] & 128) == 128)) {
                            i16 = 1;
                        } else {
                            i16 = 0;
                        }
                        bVar.O = i16;
                        bVar.G = 2;
                        bVar.J = 0;
                    }
                }
                c10 = 1;
                c11 = 0;
                byte[] bArr7 = xVar2.f21581a;
                bVar.H = bVar.k((bArr7[c10] & 255) | (bArr7[c11] << 8)) + bVar.B;
                if (c0309b6.f31343d != 2) {
                    i16 = 1;
                } else {
                    i16 = 1;
                }
                bVar.O = i16;
                bVar.G = 2;
                bVar.J = 0;
            }
            if (i10 == 163) {
                while (true) {
                    int i37 = bVar.J;
                    if (i37 >= bVar.K) {
                        bVar.G = 0;
                        return;
                    }
                    bVar.d(c0309b6, ((long) ((bVar.J * c0309b6.f31344e) / 1000)) + bVar.H, bVar.O, bVar.l(iVar, c0309b6, bVar.L[i37]), 0);
                    bVar.J++;
                }
            } else {
                while (true) {
                    int i38 = bVar.J;
                    if (i38 >= bVar.K) {
                        return;
                    }
                    int[] iArr5 = bVar.L;
                    iArr5[i38] = bVar.l(iVar, c0309b6, iArr5[i38]);
                    bVar.J++;
                }
            }
        }

        public final void b(int i10, long j) throws c1 {
            if (i10 == 20529) {
                if (j == 0) {
                    return;
                }
                throw c1.a(null, "ContentEncodingOrder " + j + " not supported");
            }
            if (i10 == 20530) {
                if (j == 1) {
                    return;
                }
                throw c1.a(null, "ContentEncodingScope " + j + " not supported");
            }
            b bVar = b.this;
            int i11 = 3;
            switch (i10) {
                case 131:
                    bVar.c(i10);
                    bVar.u.f31343d = (int) j;
                    return;
                case 136:
                    bVar.c(i10);
                    bVar.u.V = j == 1;
                    return;
                case 155:
                    bVar.I = bVar.k(j);
                    return;
                case 159:
                    bVar.c(i10);
                    bVar.u.O = (int) j;
                    return;
                case 176:
                    bVar.c(i10);
                    bVar.u.f31351m = (int) j;
                    return;
                case 179:
                    bVar.a(i10);
                    bVar.C.a(bVar.k(j));
                    return;
                case 186:
                    bVar.c(i10);
                    bVar.u.f31352n = (int) j;
                    return;
                case 215:
                    bVar.c(i10);
                    bVar.u.f31342c = (int) j;
                    return;
                case 231:
                    bVar.B = bVar.k(j);
                    return;
                case 238:
                    bVar.P = (int) j;
                    return;
                case 241:
                    if (bVar.E) {
                        return;
                    }
                    bVar.a(i10);
                    bVar.D.a(j);
                    bVar.E = true;
                    return;
                case 251:
                    bVar.Q = true;
                    return;
                case 16871:
                    bVar.c(i10);
                    bVar.u.f31346g = (int) j;
                    return;
                case 16980:
                    if (j == 3) {
                        return;
                    }
                    throw c1.a(null, "ContentCompAlgo " + j + " not supported");
                case 17029:
                    if (j < 1 || j > 2) {
                        throw c1.a(null, "DocTypeReadVersion " + j + " not supported");
                    }
                    return;
                case 17143:
                    if (j == 1) {
                        return;
                    }
                    throw c1.a(null, "EBMLReadVersion " + j + " not supported");
                case 18401:
                    if (j == 5) {
                        return;
                    }
                    throw c1.a(null, "ContentEncAlgo " + j + " not supported");
                case 18408:
                    if (j == 1) {
                        return;
                    }
                    throw c1.a(null, "AESSettingsCipherMode " + j + " not supported");
                case 21420:
                    bVar.f31336x = j + bVar.f31330q;
                    return;
                case 21432:
                    int i12 = (int) j;
                    bVar.c(i10);
                    if (i12 == 0) {
                        bVar.u.f31360w = 0;
                        return;
                    }
                    if (i12 == 1) {
                        bVar.u.f31360w = 2;
                        return;
                    } else if (i12 == 3) {
                        bVar.u.f31360w = 1;
                        return;
                    } else {
                        if (i12 != 15) {
                            return;
                        }
                        bVar.u.f31360w = 3;
                        return;
                    }
                case 21680:
                    bVar.c(i10);
                    bVar.u.f31353o = (int) j;
                    return;
                case 21682:
                    bVar.c(i10);
                    bVar.u.f31355q = (int) j;
                    return;
                case 21690:
                    bVar.c(i10);
                    bVar.u.f31354p = (int) j;
                    return;
                case 21930:
                    bVar.c(i10);
                    bVar.u.U = j == 1;
                    return;
                case 21998:
                    bVar.c(i10);
                    bVar.u.f31345f = (int) j;
                    return;
                case 22186:
                    bVar.c(i10);
                    bVar.u.R = j;
                    return;
                case 22203:
                    bVar.c(i10);
                    bVar.u.S = j;
                    return;
                case 25188:
                    bVar.c(i10);
                    bVar.u.P = (int) j;
                    return;
                case 30321:
                    bVar.c(i10);
                    int i13 = (int) j;
                    if (i13 == 0) {
                        bVar.u.f31356r = 0;
                        return;
                    }
                    if (i13 == 1) {
                        bVar.u.f31356r = 1;
                        return;
                    } else if (i13 == 2) {
                        bVar.u.f31356r = 2;
                        return;
                    } else {
                        if (i13 != 3) {
                            return;
                        }
                        bVar.u.f31356r = 3;
                        return;
                    }
                case 2352003:
                    bVar.c(i10);
                    bVar.u.f31344e = (int) j;
                    return;
                case 2807729:
                    bVar.f31331r = j;
                    return;
                default:
                    switch (i10) {
                        case 21945:
                            bVar.c(i10);
                            int i14 = (int) j;
                            if (i14 == 1) {
                                bVar.u.A = 2;
                                return;
                            } else {
                                if (i14 != 2) {
                                    return;
                                }
                                bVar.u.A = 1;
                                return;
                            }
                        case 21946:
                            bVar.c(i10);
                            int i15 = (int) j;
                            if (i15 != 1) {
                                if (i15 == 16) {
                                    i11 = 6;
                                } else if (i15 == 18) {
                                    i11 = 7;
                                } else if (i15 != 6 && i15 != 7) {
                                    i11 = -1;
                                }
                            }
                            if (i11 != -1) {
                                bVar.u.f31363z = i11;
                                return;
                            }
                            return;
                        case 21947:
                            bVar.c(i10);
                            bVar.u.f31361x = true;
                            int iA = ColorInfo.a((int) j);
                            if (iA != -1) {
                                bVar.u.f31362y = iA;
                                return;
                            }
                            return;
                        case 21948:
                            bVar.c(i10);
                            bVar.u.B = (int) j;
                            return;
                        case 21949:
                            bVar.c(i10);
                            bVar.u.C = (int) j;
                            return;
                        default:
                            return;
                    }
            }
        }
    }

    /* JADX INFO: renamed from: q5.b$b, reason: collision with other inner class name */
    public static final class C0309b {
        public byte[] N;
        public c T;
        public boolean U;
        public w X;
        public int Y;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f31340a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f31341b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31342c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f31343d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f31344e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f31345f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31346g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public boolean f31347h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public byte[] f31348i;
        public w.a j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public byte[] f31349k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public DrmInitData f31350l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f31351m = -1;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f31352n = -1;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f31353o = -1;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f31354p = -1;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f31355q = 0;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f31356r = -1;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public float f31357s = 0.0f;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public float f31358t = 0.0f;
        public float u = 0.0f;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public byte[] f31359v = null;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public int f31360w = -1;

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public boolean f31361x = false;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public int f31362y = -1;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public int f31363z = -1;
        public int A = -1;
        public int B = 1000;
        public int C = 200;
        public float D = -1.0f;
        public float E = -1.0f;
        public float F = -1.0f;
        public float G = -1.0f;
        public float H = -1.0f;
        public float I = -1.0f;
        public float J = -1.0f;
        public float K = -1.0f;
        public float L = -1.0f;
        public float M = -1.0f;
        public int O = 1;
        public int P = -1;
        public int Q = aw.ck;
        public long R = 0;
        public long S = 0;
        public boolean V = true;
        public String W = "eng";

        @EnsuresNonNull({"codecPrivate"})
        public final byte[] a(String str) throws c1 {
            byte[] bArr = this.f31349k;
            if (bArr != null) {
                return bArr;
            }
            throw c1.a(null, "Missing CodecPrivate for codec " + str);
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final byte[] f31364a = new byte[10];

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f31365b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f31366c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public long f31367d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f31368e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f31369f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f31370g;
    }

    static {
        int i10 = j0.f21513a;
        f31310c0 = "Format: Start, End, ReadOrder, Layer, Style, Name, MarginL, MarginR, MarginV, Effect, Text".getBytes(p9.c.f30913c);
        f31311d0 = new byte[]{68, 105, 97, 108, 111, 103, 117, 101, 58, 32, 48, 58, 48, 48, 58, 48, 48, 58, 48, 48, 44, 48, 58, 48, 48, 58, 48, 48, 58, 48, 48, 44};
        f31312e0 = new UUID(72057594037932032L, -9223371306706625679L);
        HashMap map = new HashMap();
        androidx.appcompat.widget.x.f(0, map, "htc_video_rotA-000", 90, "htc_video_rotA-090");
        androidx.appcompat.widget.x.f(180, map, "htc_video_rotA-180", 270, "htc_video_rotA-270");
        f31313f0 = DesugarCollections.unmodifiableMap(map);
    }

    public b(int i10) {
        q5.a aVar = new q5.a();
        this.f31330q = -1L;
        this.f31331r = -9223372036854775807L;
        this.f31332s = -9223372036854775807L;
        this.f31333t = -9223372036854775807L;
        this.f31338z = -1L;
        this.A = -1L;
        this.B = -9223372036854775807L;
        this.f31314a = aVar;
        aVar.f31303d = new a();
        this.f31318d = (i10 & 1) == 0;
        this.f31316b = new d();
        this.f31317c = new SparseArray<>();
        this.f31321g = new x(4);
        this.f31322h = new x(ByteBuffer.allocate(4).putInt(-1).array());
        this.f31323i = new x(4);
        this.f31319e = new x(t.f21552a);
        this.f31320f = new x(4);
        this.j = new x();
        this.f31324k = new x();
        this.f31325l = new x(8);
        this.f31326m = new x();
        this.f31327n = new x();
        this.L = new int[1];
    }

    public static byte[] g(long j, long j10, String str) {
        d7.a.b(j != -9223372036854775807L);
        int i10 = (int) (j / 3600000000L);
        long j11 = j - (((long) (i10 * 3600)) * 1000000);
        int i11 = (int) (j11 / 60000000);
        long j12 = j11 - (((long) (i11 * 60)) * 1000000);
        int i12 = (int) (j12 / 1000000);
        String str2 = String.format(Locale.US, str, Integer.valueOf(i10), Integer.valueOf(i11), Integer.valueOf(i12), Integer.valueOf((int) ((j12 - (((long) i12) * 1000000)) / j10)));
        int i13 = j0.f21513a;
        return str2.getBytes(p9.c.f30913c);
    }

    @EnsuresNonNull({"cueTimesUs", "cueClusterPositions"})
    public final void a(int i10) throws c1 {
        if (this.C == null || this.D == null) {
            throw c1.a(null, "Element " + i10 + " must be in a Cues");
        }
    }

    @Override // l5.h
    public final void b(long j, long j10) {
        this.B = -9223372036854775807L;
        this.G = 0;
        q5.a aVar = this.f31314a;
        aVar.f31304e = 0;
        aVar.f31301b.clear();
        d dVar = aVar.f31302c;
        dVar.f31375b = 0;
        dVar.f31376c = 0;
        d dVar2 = this.f31316b;
        dVar2.f31375b = 0;
        dVar2.f31376c = 0;
        j();
        int i10 = 0;
        while (true) {
            SparseArray<C0309b> sparseArray = this.f31317c;
            if (i10 >= sparseArray.size()) {
                return;
            }
            c cVar = sparseArray.valueAt(i10).T;
            if (cVar != null) {
                cVar.f31365b = false;
                cVar.f31366c = 0;
            }
            i10++;
        }
    }

    @EnsuresNonNull({"currentTrack"})
    public final void c(int i10) throws c1 {
        if (this.u != null) {
            return;
        }
        throw c1.a(null, "Element " + i10 + " must be in a TrackEntry");
    }

    @RequiresNonNull({"#1.output"})
    public final void d(C0309b c0309b, long j, int i10, int i11, int i12) {
        byte[] bArrG;
        int i13;
        int i14;
        int i15 = i10;
        c cVar = c0309b.T;
        if (cVar == null) {
            if ("S_TEXT/UTF8".equals(c0309b.f31341b) || "S_TEXT/ASS".equals(c0309b.f31341b)) {
                if (this.K > 1) {
                    p.f("MatroskaExtractor", "Skipping subtitle sample in laced block.");
                } else {
                    long j10 = this.I;
                    if (j10 == -9223372036854775807L) {
                        p.f("MatroskaExtractor", "Skipping subtitle sample with no duration.");
                    } else {
                        String str = c0309b.f31341b;
                        x xVar = this.f31324k;
                        byte[] bArr = xVar.f21581a;
                        str.getClass();
                        if (str.equals("S_TEXT/ASS")) {
                            bArrG = g(j10, 10000L, "%01d:%02d:%02d:%02d");
                            i13 = 21;
                        } else {
                            if (!str.equals("S_TEXT/UTF8")) {
                                throw new IllegalArgumentException();
                            }
                            bArrG = g(j10, 1000L, "%02d:%02d:%02d,%03d");
                            i13 = 19;
                        }
                        System.arraycopy(bArrG, 0, bArr, i13, bArrG.length);
                        for (int i16 = xVar.f21582b; i16 < xVar.f21583c; i16++) {
                            if (xVar.f21581a[i16] == 0) {
                                xVar.z(i16);
                                break;
                            }
                        }
                        c0309b.X.a(xVar.f21583c, xVar);
                        i14 = i11 + xVar.f21583c;
                    }
                }
                i14 = i11;
            } else {
                i14 = i11;
            }
            if ((268435456 & i15) != 0) {
                if (this.K > 1) {
                    i15 &= -268435457;
                } else {
                    x xVar2 = this.f31327n;
                    int i17 = xVar2.f21583c;
                    c0309b.X.c(i17, xVar2);
                    i14 += i17;
                }
            }
            c0309b.X.d(j, i15, i14, i12, c0309b.j);
        } else if (cVar.f31365b) {
            int i18 = cVar.f31366c;
            int i19 = i18 + 1;
            cVar.f31366c = i19;
            if (i18 == 0) {
                cVar.f31367d = j;
                cVar.f31368e = i15;
                cVar.f31369f = 0;
            }
            int i20 = cVar.f31369f + i11;
            cVar.f31369f = i20;
            cVar.f31370g = i12;
            if (i19 >= 16 && i19 > 0) {
                c0309b.X.d(cVar.f31367d, cVar.f31368e, i20, i12, c0309b.j);
                cVar.f31366c = 0;
            }
        }
        this.F = true;
    }

    @Override // l5.h
    public final void e(j jVar) {
        this.f31315a0 = jVar;
    }

    @Override // l5.h
    public final boolean f(i iVar) throws IOException {
        q5.c cVar = new q5.c();
        e eVar = (e) iVar;
        long j = eVar.f27329c;
        long j10 = 1024;
        if (j != -1 && j <= 1024) {
            j10 = j;
        }
        int i10 = (int) j10;
        x xVar = cVar.f31371a;
        eVar.b(xVar.f21581a, 0, 4, false);
        cVar.f31372b = 4;
        for (long jR = xVar.r(); jR != 440786851; jR = ((jR << 8) & (-256)) | ((long) (xVar.f21581a[0] & 255))) {
            int i11 = cVar.f31372b + 1;
            cVar.f31372b = i11;
            if (i11 == i10) {
                return false;
            }
            eVar.b(xVar.f21581a, 0, 1, false);
        }
        long jA = cVar.a(eVar);
        long j11 = cVar.f31372b;
        if (jA != Long.MIN_VALUE && (j == -1 || j11 + jA < j)) {
            while (true) {
                long j12 = cVar.f31372b;
                long j13 = j11 + jA;
                if (j12 < j13) {
                    if (cVar.a(eVar) == Long.MIN_VALUE) {
                        break;
                    }
                    long jA2 = cVar.a(eVar);
                    if (jA2 < 0 || jA2 > 2147483647L) {
                        break;
                    }
                    if (jA2 != 0) {
                        int i12 = (int) jA2;
                        eVar.o(i12, false);
                        cVar.f31372b += i12;
                    }
                } else if (j12 == j13) {
                    return true;
                }
            }
        }
        return false;
    }

    public final void h(i iVar, int i10) throws IOException {
        x xVar = this.f31321g;
        if (xVar.f21583c >= i10) {
            return;
        }
        byte[] bArr = xVar.f21581a;
        if (bArr.length < i10) {
            xVar.b(Math.max(bArr.length * 2, i10));
        }
        byte[] bArr2 = xVar.f21581a;
        int i11 = xVar.f21583c;
        iVar.readFully(bArr2, i11, i10 - i11);
        xVar.z(i10);
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    /* JADX WARN: Code duplicated, block: B:225:0x037f  */
    /* JADX WARN: Code duplicated, block: B:500:0x08cd  */
    /* JADX WARN: Code duplicated, block: B:505:0x08e4  */
    /* JADX WARN: Code duplicated, block: B:506:0x08e6  */
    /* JADX WARN: Code duplicated, block: B:509:0x08f7  */
    /* JADX WARN: Code duplicated, block: B:510:0x0904  */
    /* JADX WARN: Code duplicated, block: B:512:0x090a  */
    /* JADX WARN: Code duplicated, block: B:514:0x090e  */
    /* JADX WARN: Code duplicated, block: B:516:0x0913  */
    /* JADX WARN: Code duplicated, block: B:519:0x091b  */
    /* JADX WARN: Code duplicated, block: B:521:0x0920  */
    /* JADX WARN: Code duplicated, block: B:524:0x0927  */
    /* JADX WARN: Code duplicated, block: B:527:0x0937  */
    /* JADX WARN: Code duplicated, block: B:530:0x093d  */
    /* JADX WARN: Code duplicated, block: B:532:0x0943  */
    /* JADX WARN: Code duplicated, block: B:552:0x09ff  */
    /* JADX WARN: Code duplicated, block: B:554:0x0a0c  */
    /* JADX WARN: Code duplicated, block: B:557:0x0a11  */
    /* JADX WARN: Code duplicated, block: B:560:0x0a24  */
    /* JADX WARN: Code duplicated, block: B:563:0x0a29  */
    /* JADX WARN: Code duplicated, block: B:569:0x0a42  */
    /* JADX WARN: Code duplicated, block: B:570:0x0a44  */
    /* JADX WARN: Code duplicated, block: B:572:0x0a4e  */
    /* JADX WARN: Code duplicated, block: B:573:0x0a51  */
    /* JADX WARN: Code duplicated, block: B:575:0x0a5b  */
    /* JADX WARN: Code duplicated, block: B:581:0x0a73  */
    /* JADX WARN: Code duplicated, block: B:583:0x0a8d  */
    /* JADX WARN: Code duplicated, block: B:585:0x0a93  */
    /* JADX WARN: Code duplicated, block: B:599:0x0ab9  */
    /* JADX WARN: Code duplicated, block: B:92:0x01d6  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r6v71 */
    /* JADX WARN: Type inference failed for: r6v72, types: [java.lang.RuntimeException] */
    /* JADX WARN: Type inference failed for: r6v73 */
    @Override // l5.h
    public final int i(i iVar, l5.t tVar) throws IOException {
        i iVar2;
        boolean z10;
        int i10;
        boolean z11;
        String str;
        int i11;
        int iA;
        b bVar;
        byte b10;
        SparseArray<C0309b> sparseArray;
        List<byte[]> listSingletonList;
        int iV;
        ?? r10;
        int i12;
        int i13;
        List<byte[]> list;
        String str2;
        int i14;
        RuntimeException runtimeException;
        Pair pair;
        String str3;
        List<byte[]> list2;
        String str4;
        List<byte[]> list3;
        SparseArray<C0309b> sparseArray2;
        List<byte[]> list4;
        byte[] bArr;
        int i15;
        Format.b bVar2;
        boolean zJ;
        int i16;
        int i17;
        int i18;
        float f10;
        ColorInfo colorInfo;
        String str5;
        int iIntValue;
        byte[] bArr2;
        int i19;
        int i20;
        int i21;
        String str6;
        z zVarC;
        u bVar3;
        int i22;
        int i23;
        long[] jArrCopyOf;
        b bVar4 = this;
        bVar4.F = false;
        boolean z12 = true;
        while (true) {
            int i24 = -1;
            if (!z12 || bVar4.F) {
                break;
            }
            q5.a aVar = bVar4.f31314a;
            d dVar = aVar.f31302c;
            ArrayDeque<q5.a.C0308a> arrayDeque = aVar.f31301b;
            d7.a.e(aVar.f31303d);
            while (true) {
                q5.a.C0308a c0308aPeek = arrayDeque.peek();
                if (c0308aPeek == null || iVar.getPosition() < c0308aPeek.f31308b) {
                    int i25 = 0;
                    if (aVar.f31304e == 0) {
                        iVar2 = iVar;
                        int i26 = 4;
                        long jB = dVar.b(iVar2, true, false, 4);
                        if (jB == -2) {
                            byte[] bArr3 = aVar.f31300a;
                            iVar2.d();
                            while (true) {
                                iVar2.f(i25, bArr3, i26);
                                byte b11 = bArr3[i25];
                                int i27 = 0;
                                while (true) {
                                    if (i27 >= 8) {
                                        i11 = -1;
                                        break;
                                    }
                                    if ((d.f31373d[i27] & ((long) b11)) != 0) {
                                        i11 = i27 + 1;
                                        break;
                                    }
                                    i27++;
                                }
                                if (i11 != -1 && i11 <= 4) {
                                    iA = (int) d.a(i11, false, bArr3);
                                    b bVar5 = b.this;
                                    if (iA == 357149030 || iA == 524531317 || iA == 475249515 || iA == 374648427) {
                                        break;
                                    }
                                }
                                iVar2.n(1);
                                i26 = 4;
                                i25 = 0;
                            }
                            iVar2.n(i11);
                            jB = iA;
                        }
                        z10 = true;
                        if (jB == -1) {
                            z12 = false;
                            z11 = false;
                            break;
                        }
                        aVar.f31305f = (int) jB;
                        aVar.f31304e = 1;
                    } else {
                        iVar2 = iVar;
                        z10 = true;
                    }
                    if (aVar.f31304e == z10) {
                        aVar.f31306g = dVar.b(iVar2, false, z10, 8);
                        aVar.f31304e = 2;
                    }
                    a aVar2 = aVar.f31303d;
                    int i28 = aVar.f31305f;
                    b bVar6 = b.this;
                    switch (i28) {
                        case 131:
                        case 136:
                        case 155:
                        case 159:
                        case 176:
                        case 179:
                        case 186:
                        case 215:
                        case 231:
                        case 238:
                        case 241:
                        case 251:
                        case 16871:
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
                        case 21930:
                        case 21945:
                        case 21946:
                        case 21947:
                        case 21948:
                        case 21949:
                        case 21998:
                        case 22186:
                        case 22203:
                        case 25188:
                        case 30321:
                        case 2352003:
                        case 2807729:
                            i10 = 2;
                            break;
                        case 134:
                        case 17026:
                        case 21358:
                        case 2274716:
                            i10 = 3;
                            break;
                        case 160:
                        case 166:
                        case 174:
                        case 183:
                        case 187:
                        case 224:
                        case 225:
                        case 16868:
                        case 18407:
                        case 19899:
                        case 20532:
                        case 20533:
                        case 21936:
                        case 21968:
                        case 25152:
                        case 28032:
                        case 30113:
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
                        case 165:
                        case 16877:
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
                        case 30323:
                        case 30324:
                        case 30325:
                            i10 = 5;
                            break;
                        default:
                            i10 = 0;
                            break;
                    }
                    if (i10 == 0) {
                        iVar2.n((int) aVar.f31306g);
                        aVar.f31304e = 0;
                        i24 = -1;
                    } else if (i10 == 1) {
                        long position = iVar2.getPosition();
                        arrayDeque.push(new q5.a.C0308a(aVar.f31305f, aVar.f31306g + position));
                        a aVar3 = aVar.f31303d;
                        int i29 = aVar.f31305f;
                        long j = aVar.f31306g;
                        b bVar7 = b.this;
                        d7.a.e(bVar7.f31315a0);
                        if (i29 == 160) {
                            z11 = false;
                            bVar7.Q = false;
                        } else if (i29 == 174) {
                            z11 = false;
                            bVar7.u = new C0309b();
                        } else if (i29 != 187) {
                            if (i29 == 19899) {
                                bVar7.f31335w = -1;
                                bVar7.f31336x = -1L;
                            } else if (i29 == 20533) {
                                bVar7.c(i29);
                                bVar7.u.f31347h = true;
                            } else if (i29 == 21968) {
                                bVar7.c(i29);
                                bVar7.u.f31361x = true;
                            } else if (i29 == 408125543) {
                                long j10 = bVar7.f31330q;
                                if (j10 != -1 && j10 != position) {
                                    throw c1.a(null, "Multiple Segment elements not supported");
                                }
                                bVar7.f31330q = position;
                                bVar7.f31329p = j;
                            } else if (i29 == 475249515) {
                                bVar7.C = new q();
                                bVar7.D = new q();
                            } else if (i29 == 524531317 && !bVar7.f31334v) {
                                if (!bVar7.f31318d || bVar7.f31338z == -1) {
                                    bVar7.f31315a0.a(new u.b(bVar7.f31333t));
                                    bVar7.f31334v = true;
                                } else {
                                    bVar7.f31337y = true;
                                }
                            }
                            z11 = false;
                        } else {
                            z11 = false;
                            bVar7.E = false;
                        }
                        aVar.f31304e = z11 ? 1 : 0;
                    } else if (i10 == 2) {
                        long j11 = aVar.f31306g;
                        if (j11 > 8) {
                            throw c1.a(null, "Invalid integer size: " + aVar.f31306g);
                        }
                        aVar2.b(i28, aVar.a(iVar2, (int) j11));
                        z11 = false;
                        aVar.f31304e = 0;
                    } else if (i10 == 3) {
                        long j12 = aVar.f31306g;
                        if (j12 > 2147483647L) {
                            throw c1.a(null, "String element size: " + aVar.f31306g);
                        }
                        int i30 = (int) j12;
                        if (i30 == 0) {
                            str = "";
                        } else {
                            byte[] bArr4 = new byte[i30];
                            iVar2.readFully(bArr4, 0, i30);
                            while (i30 > 0 && bArr4[i30 - 1] == 0) {
                                i30--;
                            }
                            str = new String(bArr4, 0, i30);
                        }
                        b bVar8 = b.this;
                        if (i28 == 134) {
                            bVar8.c(i28);
                            bVar8.u.f31341b = str;
                        } else if (i28 != 17026) {
                            if (i28 == 21358) {
                                bVar8.c(i28);
                                bVar8.u.f31340a = str;
                            } else if (i28 == 2274716) {
                                bVar8.c(i28);
                                bVar8.u.W = str;
                            }
                        } else if (!"webm".equals(str) && !"matroska".equals(str)) {
                            throw c1.a(null, "DocType " + str + " not supported");
                        }
                        z11 = false;
                        aVar.f31304e = 0;
                    } else if (i10 == 4) {
                        aVar2.a(i28, (int) aVar.f31306g, iVar2);
                        z11 = false;
                        aVar.f31304e = 0;
                    } else {
                        if (i10 != 5) {
                            throw c1.a(null, "Invalid element type " + i10);
                        }
                        long j13 = aVar.f31306g;
                        if (j13 != 4 && j13 != 8) {
                            throw c1.a(null, "Invalid float size: " + aVar.f31306g);
                        }
                        int i31 = (int) j13;
                        long jA = aVar.a(iVar2, i31);
                        double dIntBitsToFloat = i31 == 4 ? Float.intBitsToFloat((int) jA) : Double.longBitsToDouble(jA);
                        b bVar9 = b.this;
                        if (i28 == 181) {
                            bVar9.c(i28);
                            bVar9.u.Q = (int) dIntBitsToFloat;
                        } else if (i28 != 17545) {
                            switch (i28) {
                                case 21969:
                                    bVar9.c(i28);
                                    bVar9.u.D = (float) dIntBitsToFloat;
                                    break;
                                case 21970:
                                    bVar9.c(i28);
                                    bVar9.u.E = (float) dIntBitsToFloat;
                                    break;
                                case 21971:
                                    bVar9.c(i28);
                                    bVar9.u.F = (float) dIntBitsToFloat;
                                    break;
                                case 21972:
                                    bVar9.c(i28);
                                    bVar9.u.G = (float) dIntBitsToFloat;
                                    break;
                                case 21973:
                                    bVar9.c(i28);
                                    bVar9.u.H = (float) dIntBitsToFloat;
                                    break;
                                case 21974:
                                    bVar9.c(i28);
                                    bVar9.u.I = (float) dIntBitsToFloat;
                                    break;
                                case 21975:
                                    bVar9.c(i28);
                                    bVar9.u.J = (float) dIntBitsToFloat;
                                    break;
                                case 21976:
                                    bVar9.c(i28);
                                    bVar9.u.K = (float) dIntBitsToFloat;
                                    break;
                                case 21977:
                                    bVar9.c(i28);
                                    bVar9.u.L = (float) dIntBitsToFloat;
                                    break;
                                case 21978:
                                    bVar9.c(i28);
                                    bVar9.u.M = (float) dIntBitsToFloat;
                                    break;
                                default:
                                    switch (i28) {
                                        case 30323:
                                            bVar9.c(i28);
                                            bVar9.u.f31357s = (float) dIntBitsToFloat;
                                            break;
                                        case 30324:
                                            bVar9.c(i28);
                                            bVar9.u.f31358t = (float) dIntBitsToFloat;
                                            break;
                                        case 30325:
                                            bVar9.c(i28);
                                            bVar9.u.u = (float) dIntBitsToFloat;
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            bVar9.f31332s = (long) dIntBitsToFloat;
                        }
                        z11 = false;
                        aVar.f31304e = 0;
                    }
                } else {
                    a aVar4 = aVar.f31303d;
                    int i32 = arrayDeque.pop().f31307a;
                    b bVar10 = b.this;
                    SparseArray<C0309b> sparseArray3 = bVar10.f31317c;
                    d7.a.e(bVar10.f31315a0);
                    if (i32 == 160) {
                        if (bVar10.G == 2) {
                            int i33 = 0;
                            for (int i34 = 0; i34 < bVar10.K; i34++) {
                                i33 += bVar10.L[i34];
                            }
                            C0309b c0309b = sparseArray3.get(bVar10.M);
                            c0309b.X.getClass();
                            int i35 = 0;
                            while (i35 < bVar10.K) {
                                long j14 = bVar10.H + ((long) ((c0309b.f31344e * i35) / 1000));
                                int i36 = bVar10.O;
                                if (i35 == 0 && !bVar10.Q) {
                                    i36 |= 1;
                                }
                                int i37 = bVar10.L[i35];
                                int i38 = i33 - i37;
                                C0309b c0309b2 = c0309b;
                                b bVar11 = bVar10;
                                bVar11.d(c0309b2, j14, i36, i37, i38);
                                i35++;
                                bVar10 = bVar11;
                                c0309b = c0309b2;
                                i33 = i38;
                            }
                            z11 = false;
                            bVar10.G = 0;
                        }
                        iVar2 = iVar;
                    } else if (i32 == 174) {
                        C0309b c0309b3 = bVar10.u;
                        d7.a.e(c0309b3);
                        String str7 = c0309b3.f31341b;
                        if (str7 == null) {
                            throw c1.a(null, "CodecId is missing in TrackEntry element");
                        }
                        switch (str7) {
                            case "V_MPEG4/ISO/AP":
                            case "V_MPEG4/ISO/SP":
                            case "A_MS/ACM":
                            case "A_TRUEHD":
                            case "A_VORBIS":
                            case "A_MPEG/L2":
                            case "A_MPEG/L3":
                            case "V_MS/VFW/FOURCC":
                            case "S_DVBSUB":
                            case "V_MPEG4/ISO/ASP":
                            case "V_MPEG4/ISO/AVC":
                            case "S_VOBSUB":
                            case "A_DTS/LOSSLESS":
                            case "A_AAC":
                            case "A_AC3":
                            case "A_DTS":
                            case "V_AV1":
                            case "V_VP8":
                            case "V_VP9":
                            case "S_HDMV/PGS":
                            case "V_THEORA":
                            case "A_DTS/EXPRESS":
                            case "A_PCM/FLOAT/IEEE":
                            case "A_PCM/INT/BIG":
                            case "A_PCM/INT/LIT":
                            case "S_TEXT/ASS":
                            case "V_MPEGH/ISO/HEVC":
                            case "S_TEXT/UTF8":
                            case "V_MPEG2":
                            case "A_EAC3":
                            case "A_FLAC":
                            case "A_OPUS":
                                j jVar = bVar10.f31315a0;
                                int i39 = c0309b3.f31342c;
                                switch (str7) {
                                    case "V_MPEG4/ISO/AP":
                                        b10 = 0;
                                        break;
                                    case "V_MPEG4/ISO/SP":
                                        b10 = 1;
                                        break;
                                    case "A_MS/ACM":
                                        b10 = 2;
                                        break;
                                    case "A_TRUEHD":
                                        b10 = 3;
                                        break;
                                    case "A_VORBIS":
                                        b10 = 4;
                                        break;
                                    case "A_MPEG/L2":
                                        b10 = 5;
                                        break;
                                    case "A_MPEG/L3":
                                        b10 = 6;
                                        break;
                                    case "V_MS/VFW/FOURCC":
                                        b10 = 7;
                                        break;
                                    case "S_DVBSUB":
                                        b10 = 8;
                                        break;
                                    case "V_MPEG4/ISO/ASP":
                                        b10 = 9;
                                        break;
                                    case "V_MPEG4/ISO/AVC":
                                        b10 = 10;
                                        break;
                                    case "S_VOBSUB":
                                        b10 = 11;
                                        break;
                                    case "A_DTS/LOSSLESS":
                                        b10 = 12;
                                        break;
                                    case "A_AAC":
                                        b10 = 13;
                                        break;
                                    case "A_AC3":
                                        b10 = 14;
                                        break;
                                    case "A_DTS":
                                        b10 = 15;
                                        break;
                                    case "V_AV1":
                                        b10 = 16;
                                        break;
                                    case "V_VP8":
                                        b10 = 17;
                                        break;
                                    case "V_VP9":
                                        b10 = 18;
                                        break;
                                    case "S_HDMV/PGS":
                                        b10 = 19;
                                        break;
                                    case "V_THEORA":
                                        b10 = 20;
                                        break;
                                    case "A_DTS/EXPRESS":
                                        b10 = 21;
                                        break;
                                    case "A_PCM/FLOAT/IEEE":
                                        b10 = 22;
                                        break;
                                    case "A_PCM/INT/BIG":
                                        b10 = 23;
                                        break;
                                    case "A_PCM/INT/LIT":
                                        b10 = 24;
                                        break;
                                    case "S_TEXT/ASS":
                                        b10 = 25;
                                        break;
                                    case "V_MPEGH/ISO/HEVC":
                                        b10 = 26;
                                        break;
                                    case "S_TEXT/UTF8":
                                        b10 = 27;
                                        break;
                                    case "V_MPEG2":
                                        b10 = 28;
                                        break;
                                    case "A_EAC3":
                                        b10 = 29;
                                        break;
                                    case "A_FLAC":
                                        b10 = 30;
                                        break;
                                    case "A_OPUS":
                                        b10 = 31;
                                        break;
                                    default:
                                        b10 = -1;
                                        break;
                                }
                                String str8 = "video/x-unknown";
                                switch (b10) {
                                    case 0:
                                    case 1:
                                    case 9:
                                        sparseArray = sparseArray3;
                                        byte[] bArr5 = c0309b3.f31349k;
                                        str8 = "video/mp4v-es";
                                        listSingletonList = bArr5 == null ? null : Collections.singletonList(bArr5);
                                        iV = -1;
                                        str2 = null;
                                        list2 = listSingletonList;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null && (zVarC = z.c(new x(bArr))) != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z13 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i40 = (z13 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41 = i39;
                                        Map<String, Integer> map = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17 || (i19 = c0309b3.f31354p) == i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = (c0309b3.f31352n * i18) / (c0309b3.f31351m * i19);
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f || c0309b3.E == -1.0f || c0309b3.F == -1.0f || c0309b3.G == -1.0f || c0309b3.H == -1.0f || c0309b3.I == -1.0f || c0309b3.J == -1.0f || c0309b3.K == -1.0f || c0309b3.L == -1.0f || c0309b3.M == -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = new byte[25];
                                                    ByteBuffer byteBufferOrder = ByteBuffer.wrap(bArr2).order(ByteOrder.LITTLE_ENDIAN);
                                                    byteBufferOrder.put((byte) 0);
                                                    byteBufferOrder.putShort((short) ((c0309b3.D * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.E * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.F * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.G * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.H * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.I * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.J * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) ((c0309b3.K * 50000.0f) + 0.5f));
                                                    byteBufferOrder.putShort((short) (c0309b3.L + 0.5f));
                                                    byteBufferOrder.putShort((short) (c0309b3.M + 0.5f));
                                                    byteBufferOrder.putShort((short) c0309b3.B);
                                                    byteBufferOrder.putShort((short) c0309b3.C);
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null && map.containsKey(str5)) {
                                                iIntValue = map.get(c0309b3.f31340a).intValue();
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0 && Float.compare(c0309b3.f31357s, 0.0f) == 0 && Float.compare(c0309b3.f31358t, 0.0f) == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0 || Float.compare(c0309b3.f31358t, 180.0f) == 0) {
                                                    iIntValue = 180;
                                                } else if (Float.compare(c0309b3.f31358t, -90.0f) == 0) {
                                                    iIntValue = 270;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8) && !"text/x-ssa".equals(str8) && !"application/vobsub".equals(str8) && !"application/pgs".equals(str8) && !"application/dvbsubs".equals(str8)) {
                                                throw c1.a(null, "Unexpected MIME type.");
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null && !map.containsKey(str6)) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i40;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format = new Format(bVar2);
                                        w wVarB = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB;
                                        wVarB.b(format);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 2:
                                        i39 = i39;
                                        sparseArray = sparseArray3;
                                        x xVar = new x(c0309b3.a(str7));
                                        try {
                                            int iJ = xVar.j();
                                            if (iJ != 1) {
                                                if (iJ == 65534) {
                                                    xVar.A(24);
                                                    long jK = xVar.k();
                                                    UUID uuid = f31312e0;
                                                    if (jK != uuid.getMostSignificantBits() || xVar.k() != uuid.getLeastSignificantBits()) {
                                                    }
                                                    str8 = "audio/x-unknown";
                                                    iV = -1;
                                                    str2 = null;
                                                    list2 = null;
                                                    i14 = -1;
                                                    list = list2;
                                                    bArr = c0309b3.N;
                                                    if (bArr != null) {
                                                        str2 = (String) zVarC.f10801a;
                                                        str8 = "video/dolby-vision";
                                                    }
                                                    boolean z14 = c0309b3.V;
                                                    if (c0309b3.U) {
                                                        i15 = 2;
                                                    } else {
                                                        i15 = 0;
                                                    }
                                                    int i42 = (z14 ? 1 : 0) | i15;
                                                    bVar2 = new Format.b();
                                                    zJ = s.j(str8);
                                                    int i43 = i39;
                                                    Map<String, Integer> map2 = f31313f0;
                                                    if (zJ) {
                                                        bVar2.f9460x = c0309b3.O;
                                                        bVar2.f9461y = c0309b3.Q;
                                                        bVar2.f9462z = iV;
                                                        i16 = 1;
                                                    } else if (s.l(str8)) {
                                                        if (c0309b3.f31355q == 0) {
                                                            i20 = c0309b3.f31353o;
                                                            i17 = -1;
                                                            if (i20 == -1) {
                                                                i20 = c0309b3.f31351m;
                                                            }
                                                            c0309b3.f31353o = i20;
                                                            i21 = c0309b3.f31354p;
                                                            if (i21 == -1) {
                                                                i21 = c0309b3.f31352n;
                                                            }
                                                            c0309b3.f31354p = i21;
                                                        } else {
                                                            i17 = -1;
                                                        }
                                                        i18 = c0309b3.f31353o;
                                                        if (i18 != i17) {
                                                            f10 = -1.0f;
                                                        } else {
                                                            f10 = -1.0f;
                                                        }
                                                        if (c0309b3.f31361x) {
                                                            if (c0309b3.D != -1.0f) {
                                                                bArr2 = null;
                                                            } else {
                                                                bArr2 = null;
                                                            }
                                                            colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                        } else {
                                                            colorInfo = null;
                                                        }
                                                        str5 = c0309b3.f31340a;
                                                        if (str5 == null) {
                                                            iIntValue = -1;
                                                        } else {
                                                            iIntValue = -1;
                                                        }
                                                        if (c0309b3.f31356r == 0) {
                                                            if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                                iIntValue = 0;
                                                            } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                                iIntValue = 90;
                                                            } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                                iIntValue = 180;
                                                            } else {
                                                                iIntValue = 180;
                                                            }
                                                        }
                                                        bVar2.f9453p = c0309b3.f31351m;
                                                        bVar2.f9454q = c0309b3.f31352n;
                                                        bVar2.f9457t = f10;
                                                        bVar2.f9456s = iIntValue;
                                                        bVar2.u = c0309b3.f31359v;
                                                        bVar2.f9458v = c0309b3.f31360w;
                                                        bVar2.f9459w = colorInfo;
                                                        i16 = 2;
                                                    } else {
                                                        if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                        }
                                                        i16 = 3;
                                                    }
                                                    str6 = c0309b3.f31340a;
                                                    if (str6 != null) {
                                                        bVar2.f9440b = c0309b3.f31340a;
                                                    }
                                                    bVar2.f9439a = Integer.toString(i43);
                                                    bVar2.f9448k = str8;
                                                    bVar2.f9449l = i14;
                                                    bVar2.f9441c = c0309b3.W;
                                                    bVar2.f9442d = i42;
                                                    bVar2.f9450m = list;
                                                    bVar2.f9446h = str2;
                                                    bVar2.f9451n = c0309b3.f31350l;
                                                    Format format2 = new Format(bVar2);
                                                    w wVarB2 = jVar.b(c0309b3.f31342c, i16);
                                                    c0309b3.X = wVarB2;
                                                    wVarB2.b(format2);
                                                    sparseArray.put(c0309b3.f31342c, c0309b3);
                                                }
                                                p.f("MatroskaExtractor", "Non-PCM MS/ACM is unsupported. Setting mimeType to audio/x-unknown");
                                                str8 = "audio/x-unknown";
                                                iV = -1;
                                                str2 = null;
                                                list2 = null;
                                                i14 = -1;
                                                list = list2;
                                                bArr = c0309b3.N;
                                                if (bArr != null) {
                                                    str2 = (String) zVarC.f10801a;
                                                    str8 = "video/dolby-vision";
                                                }
                                                boolean z15 = c0309b3.V;
                                                if (c0309b3.U) {
                                                    i15 = 2;
                                                } else {
                                                    i15 = 0;
                                                }
                                                int i44 = (z15 ? 1 : 0) | i15;
                                                bVar2 = new Format.b();
                                                zJ = s.j(str8);
                                                int i45 = i39;
                                                Map<String, Integer> map3 = f31313f0;
                                                if (zJ) {
                                                    bVar2.f9460x = c0309b3.O;
                                                    bVar2.f9461y = c0309b3.Q;
                                                    bVar2.f9462z = iV;
                                                    i16 = 1;
                                                } else if (s.l(str8)) {
                                                    if (c0309b3.f31355q == 0) {
                                                        i20 = c0309b3.f31353o;
                                                        i17 = -1;
                                                        if (i20 == -1) {
                                                            i20 = c0309b3.f31351m;
                                                        }
                                                        c0309b3.f31353o = i20;
                                                        i21 = c0309b3.f31354p;
                                                        if (i21 == -1) {
                                                            i21 = c0309b3.f31352n;
                                                        }
                                                        c0309b3.f31354p = i21;
                                                    } else {
                                                        i17 = -1;
                                                    }
                                                    i18 = c0309b3.f31353o;
                                                    if (i18 != i17) {
                                                        f10 = -1.0f;
                                                    } else {
                                                        f10 = -1.0f;
                                                    }
                                                    if (c0309b3.f31361x) {
                                                        if (c0309b3.D != -1.0f) {
                                                            bArr2 = null;
                                                        } else {
                                                            bArr2 = null;
                                                        }
                                                        colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                    } else {
                                                        colorInfo = null;
                                                    }
                                                    str5 = c0309b3.f31340a;
                                                    if (str5 == null) {
                                                        iIntValue = -1;
                                                    } else {
                                                        iIntValue = -1;
                                                    }
                                                    if (c0309b3.f31356r == 0) {
                                                        if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                            iIntValue = 0;
                                                        } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                            iIntValue = 90;
                                                        } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                            iIntValue = 180;
                                                        } else {
                                                            iIntValue = 180;
                                                        }
                                                    }
                                                    bVar2.f9453p = c0309b3.f31351m;
                                                    bVar2.f9454q = c0309b3.f31352n;
                                                    bVar2.f9457t = f10;
                                                    bVar2.f9456s = iIntValue;
                                                    bVar2.u = c0309b3.f31359v;
                                                    bVar2.f9458v = c0309b3.f31360w;
                                                    bVar2.f9459w = colorInfo;
                                                    i16 = 2;
                                                } else {
                                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                    }
                                                    i16 = 3;
                                                }
                                                str6 = c0309b3.f31340a;
                                                if (str6 != null) {
                                                    bVar2.f9440b = c0309b3.f31340a;
                                                }
                                                bVar2.f9439a = Integer.toString(i45);
                                                bVar2.f9448k = str8;
                                                bVar2.f9449l = i14;
                                                bVar2.f9441c = c0309b3.W;
                                                bVar2.f9442d = i44;
                                                bVar2.f9450m = list;
                                                bVar2.f9446h = str2;
                                                bVar2.f9451n = c0309b3.f31350l;
                                                Format format3 = new Format(bVar2);
                                                w wVarB3 = jVar.b(c0309b3.f31342c, i16);
                                                c0309b3.X = wVarB3;
                                                wVarB3.b(format3);
                                                sparseArray.put(c0309b3.f31342c, c0309b3);
                                                break;
                                            }
                                            iV = j0.v(c0309b3.P);
                                            if (iV == 0) {
                                                p.f("MatroskaExtractor", "Unsupported PCM bit depth: " + c0309b3.P + ". Setting mimeType to audio/x-unknown");
                                                str8 = "audio/x-unknown";
                                                iV = -1;
                                            } else {
                                                str8 = "audio/raw";
                                            }
                                            str2 = null;
                                            list2 = null;
                                            i14 = -1;
                                            list = list2;
                                            bArr = c0309b3.N;
                                            if (bArr != null) {
                                                str2 = (String) zVarC.f10801a;
                                                str8 = "video/dolby-vision";
                                            }
                                            boolean z16 = c0309b3.V;
                                            if (c0309b3.U) {
                                                i15 = 2;
                                            } else {
                                                i15 = 0;
                                            }
                                            int i46 = (z16 ? 1 : 0) | i15;
                                            bVar2 = new Format.b();
                                            zJ = s.j(str8);
                                            int i47 = i39;
                                            Map<String, Integer> map4 = f31313f0;
                                            if (zJ) {
                                                bVar2.f9460x = c0309b3.O;
                                                bVar2.f9461y = c0309b3.Q;
                                                bVar2.f9462z = iV;
                                                i16 = 1;
                                            } else if (s.l(str8)) {
                                                if (c0309b3.f31355q == 0) {
                                                    i20 = c0309b3.f31353o;
                                                    i17 = -1;
                                                    if (i20 == -1) {
                                                        i20 = c0309b3.f31351m;
                                                    }
                                                    c0309b3.f31353o = i20;
                                                    i21 = c0309b3.f31354p;
                                                    if (i21 == -1) {
                                                        i21 = c0309b3.f31352n;
                                                    }
                                                    c0309b3.f31354p = i21;
                                                } else {
                                                    i17 = -1;
                                                }
                                                i18 = c0309b3.f31353o;
                                                if (i18 != i17) {
                                                    f10 = -1.0f;
                                                } else {
                                                    f10 = -1.0f;
                                                }
                                                if (c0309b3.f31361x) {
                                                    if (c0309b3.D != -1.0f) {
                                                        bArr2 = null;
                                                    } else {
                                                        bArr2 = null;
                                                    }
                                                    colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                } else {
                                                    colorInfo = null;
                                                }
                                                str5 = c0309b3.f31340a;
                                                if (str5 == null) {
                                                    iIntValue = -1;
                                                } else {
                                                    iIntValue = -1;
                                                }
                                                if (c0309b3.f31356r == 0) {
                                                    if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                        iIntValue = 0;
                                                    } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                        iIntValue = 90;
                                                    } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                        iIntValue = 180;
                                                    } else {
                                                        iIntValue = 180;
                                                    }
                                                }
                                                bVar2.f9453p = c0309b3.f31351m;
                                                bVar2.f9454q = c0309b3.f31352n;
                                                bVar2.f9457t = f10;
                                                bVar2.f9456s = iIntValue;
                                                bVar2.u = c0309b3.f31359v;
                                                bVar2.f9458v = c0309b3.f31360w;
                                                bVar2.f9459w = colorInfo;
                                                i16 = 2;
                                            } else {
                                                if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                }
                                                i16 = 3;
                                            }
                                            str6 = c0309b3.f31340a;
                                            if (str6 != null) {
                                                bVar2.f9440b = c0309b3.f31340a;
                                            }
                                            bVar2.f9439a = Integer.toString(i47);
                                            bVar2.f9448k = str8;
                                            bVar2.f9449l = i14;
                                            bVar2.f9441c = c0309b3.W;
                                            bVar2.f9442d = i46;
                                            bVar2.f9450m = list;
                                            bVar2.f9446h = str2;
                                            bVar2.f9451n = c0309b3.f31350l;
                                            Format format4 = new Format(bVar2);
                                            w wVarB4 = jVar.b(c0309b3.f31342c, i16);
                                            c0309b3.X = wVarB4;
                                            wVarB4.b(format4);
                                            sparseArray.put(c0309b3.f31342c, c0309b3);
                                        } catch (ArrayIndexOutOfBoundsException unused) {
                                            throw c1.a(null, "Error parsing MS/ACM codec private");
                                        }
                                        break;
                                    case 3:
                                        i39 = i39;
                                        sparseArray = sparseArray3;
                                        c0309b3.T = new c();
                                        str8 = "audio/true-hd";
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z17 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i48 = (z17 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i49 = i39;
                                        Map<String, Integer> map5 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i49);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i48;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format5 = new Format(bVar2);
                                        w wVarB5 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB5;
                                        wVarB5.b(format5);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 4:
                                        i39 = i39;
                                        byte[] bArrA = c0309b3.a(str7);
                                        try {
                                            r10 = bArrA[0];
                                            try {
                                                if (r10 != 2) {
                                                    throw c1.a(null, "Error parsing vorbis codec private");
                                                }
                                                int i50 = 0;
                                                int i51 = 1;
                                                while (true) {
                                                    i12 = bArrA[i51] & SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                                    if (i12 != 255) {
                                                        break;
                                                    }
                                                    i50 += SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                                    i51++;
                                                }
                                                int i52 = i51 + 1;
                                                int i53 = i50 + i12;
                                                sparseArray = sparseArray3;
                                                int i54 = 0;
                                                while (true) {
                                                    i13 = bArrA[i52] & SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                                    if (i13 != 255) {
                                                        break;
                                                    }
                                                    i54 += SnappyFramed.STREAM_IDENTIFIER_FLAG;
                                                    i52++;
                                                }
                                                int i55 = i52 + 1;
                                                int i56 = i54 + i13;
                                                if (bArrA[i55] != 1) {
                                                    throw c1.a(null, "Error parsing vorbis codec private");
                                                }
                                                byte[] bArr6 = new byte[i53];
                                                System.arraycopy(bArrA, i55, bArr6, 0, i53);
                                                int i57 = i55 + i53;
                                                if (bArrA[i57] != 3) {
                                                    throw c1.a(null, "Error parsing vorbis codec private");
                                                }
                                                int i58 = i57 + i56;
                                                if (bArrA[i58] != 5) {
                                                    throw c1.a(null, "Error parsing vorbis codec private");
                                                }
                                                byte[] bArr7 = new byte[bArrA.length - i58];
                                                System.arraycopy(bArrA, i58, bArr7, 0, bArrA.length - i58);
                                                ArrayList arrayList = new ArrayList(2);
                                                arrayList.add(bArr6);
                                                arrayList.add(bArr7);
                                                str8 = "audio/vorbis";
                                                list = arrayList;
                                                iV = -1;
                                                str2 = null;
                                                i14 = 8192;
                                                bArr = c0309b3.N;
                                                if (bArr != null) {
                                                    str2 = (String) zVarC.f10801a;
                                                    str8 = "video/dolby-vision";
                                                }
                                                boolean z18 = c0309b3.V;
                                                if (c0309b3.U) {
                                                    i15 = 2;
                                                } else {
                                                    i15 = 0;
                                                }
                                                int i410 = (z18 ? 1 : 0) | i15;
                                                bVar2 = new Format.b();
                                                zJ = s.j(str8);
                                                int i411 = i39;
                                                Map<String, Integer> map6 = f31313f0;
                                                if (zJ) {
                                                    bVar2.f9460x = c0309b3.O;
                                                    bVar2.f9461y = c0309b3.Q;
                                                    bVar2.f9462z = iV;
                                                    i16 = 1;
                                                } else if (s.l(str8)) {
                                                    if (c0309b3.f31355q == 0) {
                                                        i20 = c0309b3.f31353o;
                                                        i17 = -1;
                                                        if (i20 == -1) {
                                                            i20 = c0309b3.f31351m;
                                                        }
                                                        c0309b3.f31353o = i20;
                                                        i21 = c0309b3.f31354p;
                                                        if (i21 == -1) {
                                                            i21 = c0309b3.f31352n;
                                                        }
                                                        c0309b3.f31354p = i21;
                                                    } else {
                                                        i17 = -1;
                                                    }
                                                    i18 = c0309b3.f31353o;
                                                    if (i18 != i17) {
                                                        f10 = -1.0f;
                                                    } else {
                                                        f10 = -1.0f;
                                                    }
                                                    if (c0309b3.f31361x) {
                                                        if (c0309b3.D != -1.0f) {
                                                            bArr2 = null;
                                                        } else {
                                                            bArr2 = null;
                                                        }
                                                        colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                    } else {
                                                        colorInfo = null;
                                                    }
                                                    str5 = c0309b3.f31340a;
                                                    if (str5 == null) {
                                                        iIntValue = -1;
                                                    } else {
                                                        iIntValue = -1;
                                                    }
                                                    if (c0309b3.f31356r == 0) {
                                                        if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                            iIntValue = 0;
                                                        } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                            iIntValue = 90;
                                                        } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                            iIntValue = 180;
                                                        } else {
                                                            iIntValue = 180;
                                                        }
                                                    }
                                                    bVar2.f9453p = c0309b3.f31351m;
                                                    bVar2.f9454q = c0309b3.f31352n;
                                                    bVar2.f9457t = f10;
                                                    bVar2.f9456s = iIntValue;
                                                    bVar2.u = c0309b3.f31359v;
                                                    bVar2.f9458v = c0309b3.f31360w;
                                                    bVar2.f9459w = colorInfo;
                                                    i16 = 2;
                                                } else {
                                                    if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                    }
                                                    i16 = 3;
                                                }
                                                str6 = c0309b3.f31340a;
                                                if (str6 != null) {
                                                    bVar2.f9440b = c0309b3.f31340a;
                                                }
                                                bVar2.f9439a = Integer.toString(i411);
                                                bVar2.f9448k = str8;
                                                bVar2.f9449l = i14;
                                                bVar2.f9441c = c0309b3.W;
                                                bVar2.f9442d = i410;
                                                bVar2.f9450m = list;
                                                bVar2.f9446h = str2;
                                                bVar2.f9451n = c0309b3.f31350l;
                                                Format format6 = new Format(bVar2);
                                                w wVarB6 = jVar.b(c0309b3.f31342c, i16);
                                                c0309b3.X = wVarB6;
                                                wVarB6.b(format6);
                                                sparseArray.put(c0309b3.f31342c, c0309b3);
                                            } catch (ArrayIndexOutOfBoundsException unused2) {
                                                throw c1.a(r10, "Error parsing vorbis codec private");
                                            }
                                        } catch (ArrayIndexOutOfBoundsException unused3) {
                                            r10 = 0;
                                        }
                                        break;
                                    case 5:
                                        str8 = "audio/mpeg-L2";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list = null;
                                        i14 = 4096;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z19 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i412 = (z19 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i413 = i39;
                                        Map<String, Integer> map7 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i413);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i412;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format7 = new Format(bVar2);
                                        w wVarB7 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB7;
                                        wVarB7.b(format7);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 6:
                                        str8 = "audio/mpeg";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list = null;
                                        i14 = 4096;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z110 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i414 = (z110 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i415 = i39;
                                        Map<String, Integer> map8 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i415);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i414;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format8 = new Format(bVar2);
                                        w wVarB8 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB8;
                                        wVarB8.b(format8);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 7:
                                        i39 = i39;
                                        x xVar2 = new x(c0309b3.a(str7));
                                        try {
                                            xVar2.B(16);
                                            long jH = xVar2.h();
                                            if (jH == 1482049860) {
                                                try {
                                                    pair = new Pair("video/divx", null);
                                                    str3 = null;
                                                } catch (ArrayIndexOutOfBoundsException unused4) {
                                                    runtimeException = null;
                                                }
                                            } else {
                                                if (jH == 859189832) {
                                                    pair = new Pair("video/3gpp", null);
                                                } else {
                                                    if (jH == 826496599) {
                                                        int i59 = xVar2.f21582b + 20;
                                                        byte[] bArr8 = xVar2.f21581a;
                                                        while (true) {
                                                            if (i59 < bArr8.length - 4) {
                                                                if (bArr8[i59] == 0 && bArr8[i59 + 1] == 0 && bArr8[i59 + 2] == 1) {
                                                                    if (bArr8[i59 + 3] == 15) {
                                                                        pair = new Pair("video/wvc1", Collections.singletonList(Arrays.copyOfRange(bArr8, i59, bArr8.length)));
                                                                        break;
                                                                    }
                                                                }
                                                                i59++;
                                                            } else {
                                                                runtimeException = null;
                                                                try {
                                                                    throw c1.a(null, "Failed to find FourCC VC1 initialization data");
                                                                } catch (ArrayIndexOutOfBoundsException unused5) {
                                                                }
                                                            }
                                                            throw c1.a(runtimeException, "Error parsing FourCC private data");
                                                        }
                                                    }
                                                    p.f("MatroskaExtractor", "Unknown FourCC. Setting mimeType to video/x-unknown");
                                                    str3 = null;
                                                    pair = new Pair("video/x-unknown", null);
                                                }
                                                str3 = null;
                                            }
                                            str8 = (String) pair.first;
                                            sparseArray = sparseArray3;
                                            str2 = str3;
                                            list2 = (List) pair.second;
                                            iV = -1;
                                            i14 = -1;
                                            list = list2;
                                            bArr = c0309b3.N;
                                            if (bArr != null) {
                                                str2 = (String) zVarC.f10801a;
                                                str8 = "video/dolby-vision";
                                            }
                                            boolean z111 = c0309b3.V;
                                            if (c0309b3.U) {
                                                i15 = 2;
                                            } else {
                                                i15 = 0;
                                            }
                                            int i416 = (z111 ? 1 : 0) | i15;
                                            bVar2 = new Format.b();
                                            zJ = s.j(str8);
                                            int i417 = i39;
                                            Map<String, Integer> map9 = f31313f0;
                                            if (zJ) {
                                                bVar2.f9460x = c0309b3.O;
                                                bVar2.f9461y = c0309b3.Q;
                                                bVar2.f9462z = iV;
                                                i16 = 1;
                                            } else if (s.l(str8)) {
                                                if (c0309b3.f31355q == 0) {
                                                    i20 = c0309b3.f31353o;
                                                    i17 = -1;
                                                    if (i20 == -1) {
                                                        i20 = c0309b3.f31351m;
                                                    }
                                                    c0309b3.f31353o = i20;
                                                    i21 = c0309b3.f31354p;
                                                    if (i21 == -1) {
                                                        i21 = c0309b3.f31352n;
                                                    }
                                                    c0309b3.f31354p = i21;
                                                } else {
                                                    i17 = -1;
                                                }
                                                i18 = c0309b3.f31353o;
                                                if (i18 != i17) {
                                                    f10 = -1.0f;
                                                } else {
                                                    f10 = -1.0f;
                                                }
                                                if (c0309b3.f31361x) {
                                                    if (c0309b3.D != -1.0f) {
                                                        bArr2 = null;
                                                    } else {
                                                        bArr2 = null;
                                                    }
                                                    colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                } else {
                                                    colorInfo = null;
                                                }
                                                str5 = c0309b3.f31340a;
                                                if (str5 == null) {
                                                    iIntValue = -1;
                                                } else {
                                                    iIntValue = -1;
                                                }
                                                if (c0309b3.f31356r == 0) {
                                                    if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                        iIntValue = 0;
                                                    } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                        iIntValue = 90;
                                                    } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                        iIntValue = 180;
                                                    } else {
                                                        iIntValue = 180;
                                                    }
                                                }
                                                bVar2.f9453p = c0309b3.f31351m;
                                                bVar2.f9454q = c0309b3.f31352n;
                                                bVar2.f9457t = f10;
                                                bVar2.f9456s = iIntValue;
                                                bVar2.u = c0309b3.f31359v;
                                                bVar2.f9458v = c0309b3.f31360w;
                                                bVar2.f9459w = colorInfo;
                                                i16 = 2;
                                            } else {
                                                if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                }
                                                i16 = 3;
                                            }
                                            str6 = c0309b3.f31340a;
                                            if (str6 != null) {
                                                bVar2.f9440b = c0309b3.f31340a;
                                            }
                                            bVar2.f9439a = Integer.toString(i417);
                                            bVar2.f9448k = str8;
                                            bVar2.f9449l = i14;
                                            bVar2.f9441c = c0309b3.W;
                                            bVar2.f9442d = i416;
                                            bVar2.f9450m = list;
                                            bVar2.f9446h = str2;
                                            bVar2.f9451n = c0309b3.f31350l;
                                            Format format9 = new Format(bVar2);
                                            w wVarB9 = jVar.b(c0309b3.f31342c, i16);
                                            c0309b3.X = wVarB9;
                                            wVarB9.b(format9);
                                            sparseArray.put(c0309b3.f31342c, c0309b3);
                                        } catch (ArrayIndexOutOfBoundsException unused6) {
                                            runtimeException = null;
                                        }
                                        break;
                                    case 8:
                                        byte[] bArr9 = new byte[4];
                                        System.arraycopy(c0309b3.a(str7), 0, bArr9, 0, 4);
                                        listSingletonList = r.K(bArr9);
                                        sparseArray = sparseArray3;
                                        str8 = "application/dvbsubs";
                                        iV = -1;
                                        str2 = null;
                                        list2 = listSingletonList;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z112 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i418 = (z112 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i419 = i39;
                                        Map<String, Integer> map10 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i419);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i418;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format10 = new Format(bVar2);
                                        w wVarB10 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB10;
                                        wVarB10.b(format10);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 10:
                                        e7.a aVarA = e7.a.a(new x(c0309b3.a(str7)));
                                        ArrayList arrayList2 = aVarA.f22352a;
                                        c0309b3.Y = aVarA.f22353b;
                                        str4 = aVarA.f22357f;
                                        str8 = MimeTypes.VIDEO_H264;
                                        list4 = arrayList2;
                                        sparseArray = sparseArray3;
                                        i14 = -1;
                                        str2 = str4;
                                        list3 = list4;
                                        iV = -1;
                                        list = list3;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z113 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4110 = (z113 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111 = i39;
                                        Map<String, Integer> map11 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4110;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format11 = new Format(bVar2);
                                        w wVarB11 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB11;
                                        wVarB11.b(format11);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 11:
                                        listSingletonList = r.K(c0309b3.a(str7));
                                        sparseArray = sparseArray3;
                                        str8 = "application/vobsub";
                                        iV = -1;
                                        str2 = null;
                                        list2 = listSingletonList;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z114 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4112 = (z114 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4113 = i39;
                                        Map<String, Integer> map12 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4113);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4112;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format12 = new Format(bVar2);
                                        w wVarB12 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB12;
                                        wVarB12.b(format12);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 12:
                                        str8 = "audio/vnd.dts.hd";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z115 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4114 = (z115 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4115 = i39;
                                        Map<String, Integer> map13 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4115);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4114;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format13 = new Format(bVar2);
                                        w wVarB13 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB13;
                                        wVarB13.b(format13);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 13:
                                        i39 = i39;
                                        List<byte[]> listSingletonList2 = Collections.singletonList(c0309b3.a(str7));
                                        byte[] bArr10 = c0309b3.f31349k;
                                        e5.a.C0217a c0217aD = e5.a.d(new d7.w(bArr10, bArr10.length), false);
                                        c0309b3.Q = c0217aD.f22131a;
                                        c0309b3.O = c0217aD.f22132b;
                                        str8 = "audio/mp4a-latm";
                                        sparseArray = sparseArray3;
                                        str2 = c0217aD.f22133c;
                                        i14 = -1;
                                        list3 = listSingletonList2;
                                        iV = -1;
                                        list = list3;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z116 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4116 = (z116 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4117 = i39;
                                        Map<String, Integer> map14 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4117);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4116;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format14 = new Format(bVar2);
                                        w wVarB14 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB14;
                                        wVarB14.b(format14);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 14:
                                        str8 = "audio/ac3";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z117 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4118 = (z117 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4119 = i39;
                                        Map<String, Integer> map15 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4119);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4118;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format15 = new Format(bVar2);
                                        w wVarB15 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB15;
                                        wVarB15.b(format15);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 15:
                                    case 21:
                                        str8 = "audio/vnd.dts";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z118 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41110 = (z118 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41111 = i39;
                                        Map<String, Integer> map16 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41111);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41110;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format16 = new Format(bVar2);
                                        w wVarB16 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB16;
                                        wVarB16.b(format16);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 16:
                                        str8 = MimeTypes.VIDEO_AV1;
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z119 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41112 = (z119 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41113 = i39;
                                        Map<String, Integer> map17 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41113);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41112;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format17 = new Format(bVar2);
                                        w wVarB17 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB17;
                                        wVarB17.b(format17);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 17:
                                        str8 = "video/x-vnd.on2.vp8";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1110 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41114 = (z1110 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41115 = i39;
                                        Map<String, Integer> map18 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41115);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41114;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format18 = new Format(bVar2);
                                        w wVarB18 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB18;
                                        wVarB18.b(format18);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 18:
                                        str8 = "video/x-vnd.on2.vp9";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1111 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41116 = (z1111 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41117 = i39;
                                        Map<String, Integer> map19 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41117);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41116;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format19 = new Format(bVar2);
                                        w wVarB19 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB19;
                                        wVarB19.b(format19);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 19:
                                        i39 = i39;
                                        sparseArray = sparseArray3;
                                        str8 = "application/pgs";
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1112 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41118 = (z1112 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41119 = i39;
                                        Map<String, Integer> map110 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41119);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41118;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format110 = new Format(bVar2);
                                        w wVarB110 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB110;
                                        wVarB110.b(format110);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 20:
                                        i39 = i39;
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1113 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i411110 = (z1113 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i411111 = i39;
                                        Map<String, Integer> map111 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i411111);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i411110;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format111 = new Format(bVar2);
                                        w wVarB111 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB111;
                                        wVarB111.b(format111);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 22:
                                        i39 = i39;
                                        sparseArray2 = sparseArray3;
                                        if (c0309b3.P == 32) {
                                            sparseArray = sparseArray2;
                                            str8 = "audio/raw";
                                            iV = 4;
                                        } else {
                                            p.f("MatroskaExtractor", "Unsupported floating point PCM bit depth: " + c0309b3.P + ". Setting mimeType to audio/x-unknown");
                                            sparseArray = sparseArray2;
                                            str8 = "audio/x-unknown";
                                            iV = -1;
                                        }
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1114 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i411112 = (z1114 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i411113 = i39;
                                        Map<String, Integer> map112 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i411113);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i411112;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format112 = new Format(bVar2);
                                        w wVarB112 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB112;
                                        wVarB112.b(format112);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 23:
                                        i39 = i39;
                                        sparseArray2 = sparseArray3;
                                        int i60 = c0309b3.P;
                                        if (i60 == 8) {
                                            sparseArray = sparseArray2;
                                            str8 = "audio/raw";
                                            iV = 3;
                                        } else if (i60 == 16) {
                                            iV = 268435456;
                                            sparseArray = sparseArray2;
                                            str8 = "audio/raw";
                                        } else {
                                            p.f("MatroskaExtractor", "Unsupported big endian PCM bit depth: " + c0309b3.P + ". Setting mimeType to audio/x-unknown");
                                            sparseArray = sparseArray2;
                                            str8 = "audio/x-unknown";
                                            iV = -1;
                                        }
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1115 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i411114 = (z1115 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i411115 = i39;
                                        Map<String, Integer> map113 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i411115);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i411114;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format113 = new Format(bVar2);
                                        w wVarB113 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB113;
                                        wVarB113.b(format113);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 24:
                                        i39 = i39;
                                        sparseArray2 = sparseArray3;
                                        iV = j0.v(c0309b3.P);
                                        if (iV == 0) {
                                            p.f("MatroskaExtractor", "Unsupported little endian PCM bit depth: " + c0309b3.P + ". Setting mimeType to audio/x-unknown");
                                            sparseArray = sparseArray2;
                                            str8 = "audio/x-unknown";
                                            iV = -1;
                                            str2 = null;
                                            list2 = null;
                                            i14 = -1;
                                            list = list2;
                                            bArr = c0309b3.N;
                                            if (bArr != null) {
                                                str2 = (String) zVarC.f10801a;
                                                str8 = "video/dolby-vision";
                                            }
                                            boolean z1116 = c0309b3.V;
                                            if (c0309b3.U) {
                                                i15 = 2;
                                            } else {
                                                i15 = 0;
                                            }
                                            int i411116 = (z1116 ? 1 : 0) | i15;
                                            bVar2 = new Format.b();
                                            zJ = s.j(str8);
                                            int i411117 = i39;
                                            Map<String, Integer> map114 = f31313f0;
                                            if (zJ) {
                                                bVar2.f9460x = c0309b3.O;
                                                bVar2.f9461y = c0309b3.Q;
                                                bVar2.f9462z = iV;
                                                i16 = 1;
                                            } else if (s.l(str8)) {
                                                if (c0309b3.f31355q == 0) {
                                                    i20 = c0309b3.f31353o;
                                                    i17 = -1;
                                                    if (i20 == -1) {
                                                        i20 = c0309b3.f31351m;
                                                    }
                                                    c0309b3.f31353o = i20;
                                                    i21 = c0309b3.f31354p;
                                                    if (i21 == -1) {
                                                        i21 = c0309b3.f31352n;
                                                    }
                                                    c0309b3.f31354p = i21;
                                                } else {
                                                    i17 = -1;
                                                }
                                                i18 = c0309b3.f31353o;
                                                if (i18 != i17) {
                                                    f10 = -1.0f;
                                                } else {
                                                    f10 = -1.0f;
                                                }
                                                if (c0309b3.f31361x) {
                                                    if (c0309b3.D != -1.0f) {
                                                        bArr2 = null;
                                                    } else {
                                                        bArr2 = null;
                                                    }
                                                    colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                                } else {
                                                    colorInfo = null;
                                                }
                                                str5 = c0309b3.f31340a;
                                                if (str5 == null) {
                                                    iIntValue = -1;
                                                } else {
                                                    iIntValue = -1;
                                                }
                                                if (c0309b3.f31356r == 0) {
                                                    if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                        iIntValue = 0;
                                                    } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                        iIntValue = 90;
                                                    } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                        iIntValue = 180;
                                                    } else {
                                                        iIntValue = 180;
                                                    }
                                                }
                                                bVar2.f9453p = c0309b3.f31351m;
                                                bVar2.f9454q = c0309b3.f31352n;
                                                bVar2.f9457t = f10;
                                                bVar2.f9456s = iIntValue;
                                                bVar2.u = c0309b3.f31359v;
                                                bVar2.f9458v = c0309b3.f31360w;
                                                bVar2.f9459w = colorInfo;
                                                i16 = 2;
                                            } else {
                                                if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                                }
                                                i16 = 3;
                                            }
                                            str6 = c0309b3.f31340a;
                                            if (str6 != null) {
                                                bVar2.f9440b = c0309b3.f31340a;
                                            }
                                            bVar2.f9439a = Integer.toString(i411117);
                                            bVar2.f9448k = str8;
                                            bVar2.f9449l = i14;
                                            bVar2.f9441c = c0309b3.W;
                                            bVar2.f9442d = i411116;
                                            bVar2.f9450m = list;
                                            bVar2.f9446h = str2;
                                            bVar2.f9451n = c0309b3.f31350l;
                                            Format format114 = new Format(bVar2);
                                            w wVarB114 = jVar.b(c0309b3.f31342c, i16);
                                            c0309b3.X = wVarB114;
                                            wVarB114.b(format114);
                                            sparseArray.put(c0309b3.f31342c, c0309b3);
                                        }
                                        sparseArray = sparseArray2;
                                        str8 = "audio/raw";
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1117 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i411118 = (z1117 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i411119 = i39;
                                        Map<String, Integer> map115 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i411119);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i411118;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format115 = new Format(bVar2);
                                        w wVarB115 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB115;
                                        wVarB115.b(format115);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 25:
                                        byte[] bArrA2 = c0309b3.a(str7);
                                        r.b bVar12 = r.f31581b;
                                        Object[] objArr = {f31310c0, bArrA2};
                                        a1.h.e(objArr);
                                        listSingletonList = r.G(2, objArr);
                                        sparseArray = sparseArray3;
                                        str8 = "text/x-ssa";
                                        iV = -1;
                                        str2 = null;
                                        list2 = listSingletonList;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1118 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4111110 = (z1118 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111111 = i39;
                                        Map<String, Integer> map116 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111111);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4111110;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format116 = new Format(bVar2);
                                        w wVarB116 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB116;
                                        wVarB116.b(format116);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 26:
                                        e7.c cVarA = e7.c.a(new x(c0309b3.a(str7)));
                                        List<byte[]> list5 = cVarA.f22371a;
                                        c0309b3.Y = cVarA.f22372b;
                                        str4 = cVarA.f22373c;
                                        str8 = MimeTypes.VIDEO_H265;
                                        list4 = list5;
                                        sparseArray = sparseArray3;
                                        i14 = -1;
                                        str2 = str4;
                                        list3 = list4;
                                        iV = -1;
                                        list = list3;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z1119 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4111112 = (z1119 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111113 = i39;
                                        Map<String, Integer> map117 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111113);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4111112;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format117 = new Format(bVar2);
                                        w wVarB117 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB117;
                                        wVarB117.b(format117);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 27:
                                        i39 = i39;
                                        sparseArray = sparseArray3;
                                        str8 = MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z11110 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4111114 = (z11110 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111115 = i39;
                                        Map<String, Integer> map118 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111115);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4111114;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format118 = new Format(bVar2);
                                        w wVarB118 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB118;
                                        wVarB118.b(format118);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 28:
                                        str8 = "video/mpeg2";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z11111 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4111116 = (z11111 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111117 = i39;
                                        Map<String, Integer> map119 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111117);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4111116;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format119 = new Format(bVar2);
                                        w wVarB119 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB119;
                                        wVarB119.b(format119);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 29:
                                        str8 = "audio/eac3";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = null;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z11112 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i4111118 = (z11112 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i4111119 = i39;
                                        Map<String, Integer> map1110 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i4111119);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i4111118;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format1110 = new Format(bVar2);
                                        w wVarB1110 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB1110;
                                        wVarB1110.b(format1110);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 30:
                                        str8 = "audio/flac";
                                        listSingletonList = Collections.singletonList(c0309b3.a(str7));
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        list2 = listSingletonList;
                                        i14 = -1;
                                        list = list2;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z11113 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41111110 = (z11113 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41111111 = i39;
                                        Map<String, Integer> map1111 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41111111);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41111110;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format1111 = new Format(bVar2);
                                        w wVarB1111 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB1111;
                                        wVarB1111.b(format1111);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    case 31:
                                        ArrayList arrayList3 = new ArrayList(3);
                                        arrayList3.add(c0309b3.a(c0309b3.f31341b));
                                        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(8);
                                        ByteOrder byteOrder = ByteOrder.LITTLE_ENDIAN;
                                        i39 = i39;
                                        arrayList3.add(byteBufferAllocate.order(byteOrder).putLong(c0309b3.R).array());
                                        arrayList3.add(ByteBuffer.allocate(8).order(byteOrder).putLong(c0309b3.S).array());
                                        str8 = "audio/opus";
                                        sparseArray = sparseArray3;
                                        iV = -1;
                                        str2 = null;
                                        i14 = 5760;
                                        list = arrayList3;
                                        bArr = c0309b3.N;
                                        if (bArr != null) {
                                            str2 = (String) zVarC.f10801a;
                                            str8 = "video/dolby-vision";
                                        }
                                        boolean z11114 = c0309b3.V;
                                        if (c0309b3.U) {
                                            i15 = 2;
                                        } else {
                                            i15 = 0;
                                        }
                                        int i41111112 = (z11114 ? 1 : 0) | i15;
                                        bVar2 = new Format.b();
                                        zJ = s.j(str8);
                                        int i41111113 = i39;
                                        Map<String, Integer> map1112 = f31313f0;
                                        if (zJ) {
                                            bVar2.f9460x = c0309b3.O;
                                            bVar2.f9461y = c0309b3.Q;
                                            bVar2.f9462z = iV;
                                            i16 = 1;
                                        } else if (s.l(str8)) {
                                            if (c0309b3.f31355q == 0) {
                                                i20 = c0309b3.f31353o;
                                                i17 = -1;
                                                if (i20 == -1) {
                                                    i20 = c0309b3.f31351m;
                                                }
                                                c0309b3.f31353o = i20;
                                                i21 = c0309b3.f31354p;
                                                if (i21 == -1) {
                                                    i21 = c0309b3.f31352n;
                                                }
                                                c0309b3.f31354p = i21;
                                            } else {
                                                i17 = -1;
                                            }
                                            i18 = c0309b3.f31353o;
                                            if (i18 != i17) {
                                                f10 = -1.0f;
                                            } else {
                                                f10 = -1.0f;
                                            }
                                            if (c0309b3.f31361x) {
                                                if (c0309b3.D != -1.0f) {
                                                    bArr2 = null;
                                                } else {
                                                    bArr2 = null;
                                                }
                                                colorInfo = new ColorInfo(c0309b3.f31362y, c0309b3.A, bArr2, c0309b3.f31363z);
                                            } else {
                                                colorInfo = null;
                                            }
                                            str5 = c0309b3.f31340a;
                                            if (str5 == null) {
                                                iIntValue = -1;
                                            } else {
                                                iIntValue = -1;
                                            }
                                            if (c0309b3.f31356r == 0) {
                                                if (Float.compare(c0309b3.u, 0.0f) == 0) {
                                                    iIntValue = 0;
                                                } else if (Float.compare(c0309b3.f31358t, 90.0f) == 0) {
                                                    iIntValue = 90;
                                                } else if (Float.compare(c0309b3.f31358t, -180.0f) != 0) {
                                                    iIntValue = 180;
                                                } else {
                                                    iIntValue = 180;
                                                }
                                            }
                                            bVar2.f9453p = c0309b3.f31351m;
                                            bVar2.f9454q = c0309b3.f31352n;
                                            bVar2.f9457t = f10;
                                            bVar2.f9456s = iIntValue;
                                            bVar2.u = c0309b3.f31359v;
                                            bVar2.f9458v = c0309b3.f31360w;
                                            bVar2.f9459w = colorInfo;
                                            i16 = 2;
                                        } else {
                                            if (MediaPlayer.MEDIA_MIMETYPE_TEXT_SUBRIP.equals(str8)) {
                                            }
                                            i16 = 3;
                                        }
                                        str6 = c0309b3.f31340a;
                                        if (str6 != null) {
                                            bVar2.f9440b = c0309b3.f31340a;
                                        }
                                        bVar2.f9439a = Integer.toString(i41111113);
                                        bVar2.f9448k = str8;
                                        bVar2.f9449l = i14;
                                        bVar2.f9441c = c0309b3.W;
                                        bVar2.f9442d = i41111112;
                                        bVar2.f9450m = list;
                                        bVar2.f9446h = str2;
                                        bVar2.f9451n = c0309b3.f31350l;
                                        Format format1112 = new Format(bVar2);
                                        w wVarB1112 = jVar.b(c0309b3.f31342c, i16);
                                        c0309b3.X = wVarB1112;
                                        wVarB1112.b(format1112);
                                        sparseArray.put(c0309b3.f31342c, c0309b3);
                                        break;
                                    default:
                                        throw c1.a(null, "Unrecognized codec identifier.");
                                }
                            default:
                                bVar10.u = null;
                                break;
                        }
                    } else {
                        if (i32 == 19899) {
                            int i61 = bVar10.f31335w;
                            if (i61 != i24) {
                                long j15 = bVar10.f31336x;
                                if (j15 != -1) {
                                    if (i61 == 475249515) {
                                        bVar10.f31338z = j15;
                                    }
                                }
                            }
                            throw c1.a(null, "Mandatory element SeekID or SeekPosition not found");
                        }
                        if (i32 == 25152) {
                            bVar10.c(i32);
                            C0309b c0309b4 = bVar10.u;
                            if (c0309b4.f31347h) {
                                w.a aVar5 = c0309b4.j;
                                if (aVar5 == null) {
                                    throw c1.a(null, "Encrypted Track found but ContentEncKeyID was not found");
                                }
                                c0309b4.f31350l = new DrmInitData(new DrmInitData.SchemeData(f.f4985a, null, MimeTypes.VIDEO_WEBM, aVar5.f27372b));
                            }
                        } else if (i32 == 28032) {
                            bVar10.c(i32);
                            C0309b c0309b5 = bVar10.u;
                            if (c0309b5.f31347h && c0309b5.f31348i != null) {
                                throw c1.a(null, "Combining encryption and compression is not supported");
                            }
                        } else if (i32 == 357149030) {
                            if (bVar10.f31331r == -9223372036854775807L) {
                                bVar10.f31331r = 1000000L;
                            }
                            long j16 = bVar10.f31332s;
                            if (j16 != -9223372036854775807L) {
                                bVar10.f31333t = bVar10.k(j16);
                            }
                        } else if (i32 == 374648427) {
                            if (sparseArray3.size() == 0) {
                                throw c1.a(null, "No valid tracks were found");
                            }
                            bVar10.f31315a0.e();
                        } else if (i32 == 475249515) {
                            if (!bVar10.f31334v) {
                                j jVar2 = bVar10.f31315a0;
                                q qVar = bVar10.C;
                                q qVar2 = bVar10.D;
                                if (bVar10.f31330q == -1 || bVar10.f31333t == -9223372036854775807L || qVar == null || (i22 = qVar.f21546a) == 0 || qVar2 == null || qVar2.f21546a != i22) {
                                    bVar3 = new u.b(bVar10.f31333t);
                                } else {
                                    int[] iArrCopyOf = new int[i22];
                                    long[] jArrCopyOf2 = new long[i22];
                                    long[] jArr = new long[i22];
                                    long[] jArrCopyOf3 = new long[i22];
                                    int i62 = 0;
                                    while (i62 < i22) {
                                        jArrCopyOf3[i62] = qVar.b(i62);
                                        jArrCopyOf2[i62] = qVar2.b(i62) + bVar10.f31330q;
                                        i62++;
                                        jArr = jArr;
                                    }
                                    long[] jArr2 = jArr;
                                    int i63 = 0;
                                    while (true) {
                                        i23 = i22 - 1;
                                        if (i63 >= i23) {
                                            break;
                                        }
                                        int i64 = i63 + 1;
                                        iArrCopyOf[i63] = (int) (jArrCopyOf2[i64] - jArrCopyOf2[i63]);
                                        jArr2[i63] = jArrCopyOf3[i64] - jArrCopyOf3[i63];
                                        i63 = i64;
                                    }
                                    iArrCopyOf[i23] = (int) ((bVar10.f31330q + bVar10.f31329p) - jArrCopyOf2[i23]);
                                    long j17 = bVar10.f31333t - jArrCopyOf3[i23];
                                    jArr2[i23] = j17;
                                    if (j17 <= 0) {
                                        p.f("MatroskaExtractor", "Discarding last cue point with unexpected duration: " + j17);
                                        iArrCopyOf = Arrays.copyOf(iArrCopyOf, i23);
                                        jArrCopyOf2 = Arrays.copyOf(jArrCopyOf2, i23);
                                        jArrCopyOf = Arrays.copyOf(jArr2, i23);
                                        jArrCopyOf3 = Arrays.copyOf(jArrCopyOf3, i23);
                                    } else {
                                        jArrCopyOf = jArr2;
                                    }
                                    bVar3 = new l5.c(iArrCopyOf, jArrCopyOf2, jArrCopyOf, jArrCopyOf3);
                                }
                                jVar2.a(bVar3);
                                bVar10.f31334v = true;
                            }
                            bVar10.C = null;
                            bVar10.D = null;
                        }
                    }
                    z11 = false;
                    iVar2 = iVar;
                }
                z12 = true;
            }
            if (z12) {
                long position2 = iVar2.getPosition();
                bVar = this;
                if (bVar.f31337y) {
                    bVar.A = position2;
                    tVar.f27363a = bVar.f31338z;
                    bVar.f31337y = z11;
                    return 1;
                }
                if (bVar.f31334v) {
                    long j18 = bVar.A;
                    if (j18 != -1) {
                        tVar.f27363a = j18;
                        bVar.A = -1L;
                        return 1;
                    }
                } else {
                    continue;
                }
            } else {
                bVar = this;
            }
            bVar4 = bVar;
        }
        b bVar13 = bVar4;
        if (z12) {
            return 0;
        }
        int i65 = 0;
        while (true) {
            SparseArray<C0309b> sparseArray4 = bVar13.f31317c;
            if (i65 >= sparseArray4.size()) {
                return -1;
            }
            C0309b c0309bValueAt = sparseArray4.valueAt(i65);
            c0309bValueAt.X.getClass();
            c cVar = c0309bValueAt.T;
            if (cVar != null && cVar.f31366c > 0) {
                c0309bValueAt.X.d(cVar.f31367d, cVar.f31368e, cVar.f31369f, cVar.f31370g, c0309bValueAt.j);
                cVar.f31366c = 0;
            }
            i65++;
        }
    }

    public final void j() {
        this.R = 0;
        this.S = 0;
        this.T = 0;
        this.U = false;
        this.V = false;
        this.W = false;
        this.X = 0;
        this.Y = (byte) 0;
        this.Z = false;
        this.j.x(0);
    }

    public final long k(long j) throws c1 {
        long j10 = this.f31331r;
        if (j10 != -9223372036854775807L) {
            return j0.K(j, j10, 1000L);
        }
        throw c1.a(null, "Can't scale timecode prior to timecodeScale being set.");
    }

    /* JADX WARN: Code duplicated, block: B:94:0x0207  */
    @RequiresNonNull({"#2.output"})
    public final int l(i iVar, C0309b c0309b, int i10) throws IOException {
        int iE;
        int iE2;
        int i11;
        int i12;
        if ("S_TEXT/UTF8".equals(c0309b.f31341b)) {
            m(iVar, f31309b0, i10);
            int i13 = this.S;
            j();
            return i13;
        }
        if ("S_TEXT/ASS".equals(c0309b.f31341b)) {
            m(iVar, f31311d0, i10);
            int i14 = this.S;
            j();
            return i14;
        }
        w wVar = c0309b.X;
        boolean z10 = this.U;
        x xVar = this.j;
        if (!z10) {
            boolean z11 = c0309b.f31347h;
            x xVar2 = this.f31321g;
            if (z11) {
                this.O &= -1073741825;
                if (!this.V) {
                    iVar.readFully(xVar2.f21581a, 0, 1);
                    this.R++;
                    byte b10 = xVar2.f21581a[0];
                    if ((b10 & 128) == 128) {
                        throw c1.a(null, "Extension bit is set in signal byte");
                    }
                    this.Y = b10;
                    this.V = true;
                }
                byte b11 = this.Y;
                if ((b11 & 1) == 1) {
                    boolean z12 = (b11 & 2) == 2;
                    this.O |= 1073741824;
                    if (!this.Z) {
                        x xVar3 = this.f31325l;
                        iVar.readFully(xVar3.f21581a, 0, 8);
                        this.R += 8;
                        this.Z = true;
                        xVar2.f21581a[0] = (byte) ((z12 ? 128 : 0) | 8);
                        xVar2.A(0);
                        wVar.c(1, xVar2);
                        this.S++;
                        xVar3.A(0);
                        wVar.c(8, xVar3);
                        this.S += 8;
                    }
                    if (z12) {
                        if (!this.W) {
                            iVar.readFully(xVar2.f21581a, 0, 1);
                            this.R++;
                            xVar2.A(0);
                            this.X = xVar2.q();
                            this.W = true;
                        }
                        int i15 = this.X * 4;
                        xVar2.x(i15);
                        iVar.readFully(xVar2.f21581a, 0, i15);
                        this.R += i15;
                        short s10 = (short) ((this.X / 2) + 1);
                        int i16 = (s10 * 6) + 2;
                        ByteBuffer byteBuffer = this.f31328o;
                        if (byteBuffer == null || byteBuffer.capacity() < i16) {
                            this.f31328o = ByteBuffer.allocate(i16);
                        }
                        this.f31328o.position(0);
                        this.f31328o.putShort(s10);
                        int i17 = 0;
                        int i18 = 0;
                        while (true) {
                            i12 = this.X;
                            if (i17 >= i12) {
                                break;
                            }
                            int iT = xVar2.t();
                            if (i17 % 2 == 0) {
                                this.f31328o.putShort((short) (iT - i18));
                            } else {
                                this.f31328o.putInt(iT - i18);
                            }
                            i17++;
                            i18 = iT;
                        }
                        int i19 = (i10 - this.R) - i18;
                        if (i12 % 2 == 1) {
                            this.f31328o.putInt(i19);
                        } else {
                            this.f31328o.putShort((short) i19);
                            this.f31328o.putInt(0);
                        }
                        byte[] bArrArray = this.f31328o.array();
                        x xVar4 = this.f31326m;
                        xVar4.y(i16, bArrArray);
                        wVar.c(i16, xVar4);
                        this.S += i16;
                    }
                }
            } else {
                byte[] bArr = c0309b.f31348i;
                if (bArr != null) {
                    xVar.y(bArr.length, bArr);
                }
            }
            if (c0309b.f31345f > 0) {
                this.O |= 268435456;
                this.f31327n.x(0);
                xVar2.x(4);
                byte[] bArr2 = xVar2.f21581a;
                bArr2[0] = (byte) ((i10 >> 24) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[1] = (byte) ((i10 >> 16) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[2] = (byte) ((i10 >> 8) & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                bArr2[3] = (byte) (i10 & SnappyFramed.STREAM_IDENTIFIER_FLAG);
                wVar.c(4, xVar2);
                this.S += 4;
            }
            this.U = true;
        }
        int i20 = i10 + xVar.f21583c;
        if (!"V_MPEG4/ISO/AVC".equals(c0309b.f31341b) && !"V_MPEGH/ISO/HEVC".equals(c0309b.f31341b)) {
            if (c0309b.T != null) {
                d7.a.d(xVar.f21583c == 0);
                c cVar = c0309b.T;
                byte[] bArr3 = cVar.f31364a;
                if (!cVar.f31365b) {
                    iVar.f(0, bArr3, 10);
                    iVar.d();
                    if (bArr3[4] == -8 && bArr3[5] == 114 && bArr3[6] == 111) {
                        byte b12 = bArr3[7];
                        if ((b12 & 254) != 186) {
                            i11 = 0;
                        } else {
                            i11 = 40 << ((bArr3[(b12 & 255) == 187 ? '\t' : '\b'] >> 4) & 7);
                        }
                    } else {
                        i11 = 0;
                    }
                    if (i11 != 0) {
                        cVar.f31365b = true;
                    }
                }
            }
            while (true) {
                int i21 = this.R;
                if (i21 >= i20) {
                    break;
                }
                int i22 = i20 - i21;
                int iA = xVar.a();
                if (iA > 0) {
                    iE2 = Math.min(i22, iA);
                    wVar.a(iE2, xVar);
                } else {
                    iE2 = wVar.e(iVar, i22, false);
                }
                this.R += iE2;
                this.S += iE2;
            }
        } else {
            x xVar5 = this.f31320f;
            byte[] bArr4 = xVar5.f21581a;
            bArr4[0] = 0;
            bArr4[1] = 0;
            bArr4[2] = 0;
            int i23 = c0309b.Y;
            int i24 = 4 - i23;
            while (this.R < i20) {
                int i25 = this.T;
                if (i25 == 0) {
                    int iMin = Math.min(i23, xVar.a());
                    iVar.readFully(bArr4, i24 + iMin, i23 - iMin);
                    if (iMin > 0) {
                        xVar.c(i24, bArr4, iMin);
                    }
                    this.R += i23;
                    xVar5.A(0);
                    this.T = xVar5.t();
                    x xVar6 = this.f31319e;
                    xVar6.A(0);
                    wVar.a(4, xVar6);
                    this.S += 4;
                } else {
                    int iA2 = xVar.a();
                    if (iA2 > 0) {
                        iE = Math.min(i25, iA2);
                        wVar.a(iE, xVar);
                    } else {
                        iE = wVar.e(iVar, i25, false);
                    }
                    this.R += iE;
                    this.S += iE;
                    this.T -= iE;
                }
            }
        }
        if ("A_VORBIS".equals(c0309b.f31341b)) {
            x xVar7 = this.f31322h;
            xVar7.A(0);
            wVar.a(4, xVar7);
            this.S += 4;
        }
        int i26 = this.S;
        j();
        return i26;
    }

    public final void m(i iVar, byte[] bArr, int i10) throws IOException {
        int length = bArr.length + i10;
        x xVar = this.f31324k;
        byte[] bArr2 = xVar.f21581a;
        if (bArr2.length < length) {
            byte[] bArrCopyOf = Arrays.copyOf(bArr, length + i10);
            xVar.getClass();
            xVar.y(bArrCopyOf.length, bArrCopyOf);
        } else {
            System.arraycopy(bArr, 0, bArr2, 0, bArr.length);
        }
        iVar.readFully(xVar.f21581a, bArr.length, i10);
        xVar.A(0);
        xVar.z(length);
    }

    @Override // l5.h
    public final void release() {
    }
}
