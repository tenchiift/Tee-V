package s6;

import android.graphics.Color;
import android.text.Layout;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import com.applovin.shadow.okio.Utf8;
import d7.p;
import d7.w;
import d7.x;
import e8.m;
import j$.util.DesugarCollections;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import org.iq80.snappy.SnappyFramed;

/* JADX INFO: loaded from: classes.dex */
public final class c extends d {

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f32579g = new x();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final w f32580h = new w();

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f32581i = -1;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final b[] f32582k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public b f32583l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public List<r6.a> f32584m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List<r6.a> f32585n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public C0340c f32586o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f32587p;

    public static final class a {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final s6.b f32588c = new s6.b();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final r6.a f32589a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f32590b;

        public a(SpannableStringBuilder spannableStringBuilder, Layout.Alignment alignment, float f10, int i10, float f11, int i11, boolean z10, int i12, int i13) {
            r6.a.C0327a c0327a = new r6.a.C0327a();
            c0327a.f32063a = spannableStringBuilder;
            c0327a.f32065c = alignment;
            c0327a.f32067e = f10;
            c0327a.f32068f = 0;
            c0327a.f32069g = i10;
            c0327a.f32070h = f11;
            c0327a.f32071i = i11;
            c0327a.f32073l = -3.4028235E38f;
            if (z10) {
                c0327a.f32076o = i12;
                c0327a.f32075n = true;
            }
            this.f32589a = c0327a.a();
            this.f32590b = i13;
        }
    }

    public static final class b {
        public static final int[] A;
        public static final boolean[] B;
        public static final int[] C;
        public static final int[] D;
        public static final int[] E;
        public static final int[] F;

        /* JADX INFO: renamed from: w, reason: collision with root package name */
        public static final int f32591w = c(2, 2, 2, 0);

        /* JADX INFO: renamed from: x, reason: collision with root package name */
        public static final int f32592x;

        /* JADX INFO: renamed from: y, reason: collision with root package name */
        public static final int[] f32593y;

        /* JADX INFO: renamed from: z, reason: collision with root package name */
        public static final int[] f32594z;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f32595a = new ArrayList();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final SpannableStringBuilder f32596b = new SpannableStringBuilder();

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f32597c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public boolean f32598d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f32599e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public boolean f32600f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f32601g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f32602h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public int f32603i;
        public int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public boolean f32604k;

        /* JADX INFO: renamed from: l, reason: collision with root package name */
        public int f32605l;

        /* JADX INFO: renamed from: m, reason: collision with root package name */
        public int f32606m;

        /* JADX INFO: renamed from: n, reason: collision with root package name */
        public int f32607n;

        /* JADX INFO: renamed from: o, reason: collision with root package name */
        public int f32608o;

        /* JADX INFO: renamed from: p, reason: collision with root package name */
        public int f32609p;

        /* JADX INFO: renamed from: q, reason: collision with root package name */
        public int f32610q;

        /* JADX INFO: renamed from: r, reason: collision with root package name */
        public int f32611r;

        /* JADX INFO: renamed from: s, reason: collision with root package name */
        public int f32612s;

        /* JADX INFO: renamed from: t, reason: collision with root package name */
        public int f32613t;
        public int u;

        /* JADX INFO: renamed from: v, reason: collision with root package name */
        public int f32614v;

        static {
            int iC = c(0, 0, 0, 0);
            f32592x = iC;
            int iC2 = c(0, 0, 0, 3);
            f32593y = new int[]{0, 0, 0, 0, 0, 2, 0};
            f32594z = new int[]{0, 0, 0, 0, 0, 0, 2};
            A = new int[]{3, 3, 3, 3, 3, 3, 1};
            B = new boolean[]{false, false, false, true, true, true, false};
            C = new int[]{iC, iC2, iC, iC, iC2, iC, iC};
            D = new int[]{0, 1, 2, 3, 4, 3, 4};
            E = new int[]{0, 0, 0, 0, 0, 3, 3};
            F = new int[]{iC, iC, iC, iC, iC, iC2, iC2};
        }

        public b() {
            d();
        }

        /* JADX WARN: Code duplicated, block: B:9:0x001b  */
        public static int c(int i10, int i11, int i12, int i13) {
            int i14;
            d7.a.c(i10, 4);
            d7.a.c(i11, 4);
            d7.a.c(i12, 4);
            d7.a.c(i13, 4);
            int i15 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            if (i13 == 0 || i13 == 1) {
                i14 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            } else if (i13 == 2) {
                i14 = 127;
            } else if (i13 != 3) {
                i14 = SnappyFramed.STREAM_IDENTIFIER_FLAG;
            } else {
                i14 = 0;
            }
            int i16 = i10 > 1 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0;
            int i17 = i11 > 1 ? SnappyFramed.STREAM_IDENTIFIER_FLAG : 0;
            if (i12 <= 1) {
                i15 = 0;
            }
            return Color.argb(i14, i16, i17, i15);
        }

        public final void a(char c10) {
            SpannableStringBuilder spannableStringBuilder = this.f32596b;
            if (c10 != '\n') {
                spannableStringBuilder.append(c10);
                return;
            }
            SpannableString spannableStringB = b();
            ArrayList arrayList = this.f32595a;
            arrayList.add(spannableStringB);
            spannableStringBuilder.clear();
            if (this.f32609p != -1) {
                this.f32609p = 0;
            }
            if (this.f32610q != -1) {
                this.f32610q = 0;
            }
            if (this.f32611r != -1) {
                this.f32611r = 0;
            }
            if (this.f32613t != -1) {
                this.f32613t = 0;
            }
            while (true) {
                if ((!this.f32604k || arrayList.size() < this.j) && arrayList.size() < 15) {
                    return;
                } else {
                    arrayList.remove(0);
                }
            }
        }

        public final SpannableString b() {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(this.f32596b);
            int length = spannableStringBuilder.length();
            if (length > 0) {
                if (this.f32609p != -1) {
                    spannableStringBuilder.setSpan(new StyleSpan(2), this.f32609p, length, 33);
                }
                if (this.f32610q != -1) {
                    spannableStringBuilder.setSpan(new UnderlineSpan(), this.f32610q, length, 33);
                }
                if (this.f32611r != -1) {
                    spannableStringBuilder.setSpan(new ForegroundColorSpan(this.f32612s), this.f32611r, length, 33);
                }
                if (this.f32613t != -1) {
                    spannableStringBuilder.setSpan(new BackgroundColorSpan(this.u), this.f32613t, length, 33);
                }
            }
            return new SpannableString(spannableStringBuilder);
        }

        public final void d() {
            this.f32595a.clear();
            this.f32596b.clear();
            this.f32609p = -1;
            this.f32610q = -1;
            this.f32611r = -1;
            this.f32613t = -1;
            this.f32614v = 0;
            this.f32597c = false;
            this.f32598d = false;
            this.f32599e = 4;
            this.f32600f = false;
            this.f32601g = 0;
            this.f32602h = 0;
            this.f32603i = 0;
            this.j = 15;
            this.f32604k = true;
            this.f32605l = 0;
            this.f32606m = 0;
            this.f32607n = 0;
            int i10 = f32592x;
            this.f32608o = i10;
            this.f32612s = f32591w;
            this.u = i10;
        }

        public final void e(boolean z10, boolean z11) {
            int i10 = this.f32609p;
            SpannableStringBuilder spannableStringBuilder = this.f32596b;
            if (i10 != -1) {
                if (!z10) {
                    spannableStringBuilder.setSpan(new StyleSpan(2), this.f32609p, spannableStringBuilder.length(), 33);
                    this.f32609p = -1;
                }
            } else if (z10) {
                this.f32609p = spannableStringBuilder.length();
            }
            if (this.f32610q == -1) {
                if (z11) {
                    this.f32610q = spannableStringBuilder.length();
                }
            } else {
                if (z11) {
                    return;
                }
                spannableStringBuilder.setSpan(new UnderlineSpan(), this.f32610q, spannableStringBuilder.length(), 33);
                this.f32610q = -1;
            }
        }

        public final void f(int i10, int i11) {
            int i12 = this.f32611r;
            SpannableStringBuilder spannableStringBuilder = this.f32596b;
            if (i12 != -1 && this.f32612s != i10) {
                spannableStringBuilder.setSpan(new ForegroundColorSpan(this.f32612s), this.f32611r, spannableStringBuilder.length(), 33);
            }
            if (i10 != f32591w) {
                this.f32611r = spannableStringBuilder.length();
                this.f32612s = i10;
            }
            if (this.f32613t != -1 && this.u != i11) {
                spannableStringBuilder.setSpan(new BackgroundColorSpan(this.u), this.f32613t, spannableStringBuilder.length(), 33);
            }
            if (i11 != f32592x) {
                this.f32613t = spannableStringBuilder.length();
                this.u = i11;
            }
        }
    }

    /* JADX INFO: renamed from: s6.c$c, reason: collision with other inner class name */
    public static final class C0340c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f32615a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final byte[] f32616b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f32617c = 0;

        public C0340c(int i10, int i11) {
            this.f32615a = i11;
            this.f32616b = new byte[(i11 * 2) - 1];
        }
    }

    public c(int i10, List<byte[]> list) {
        this.j = i10 == -1 ? 1 : i10;
        if (list != null && list.size() == 1 && list.get(0).length == 1) {
            byte b10 = list.get(0)[0];
        }
        this.f32582k = new b[8];
        for (int i11 = 0; i11 < 8; i11++) {
            this.f32582k[i11] = new b();
        }
        this.f32583l = this.f32582k[0];
    }

    @Override // s6.d
    public final m b() {
        List<r6.a> list = this.f32584m;
        this.f32585n = list;
        list.getClass();
        return new m(list);
    }

    @Override // s6.d
    public final void c(d.a aVar) {
        ByteBuffer byteBuffer = aVar.f22713c;
        byteBuffer.getClass();
        byte[] bArrArray = byteBuffer.array();
        int iLimit = byteBuffer.limit();
        x xVar = this.f32579g;
        xVar.y(iLimit, bArrArray);
        while (xVar.a() >= 3) {
            int iQ = xVar.q();
            int i10 = iQ & 3;
            boolean z10 = (iQ & 4) == 4;
            byte bQ = (byte) xVar.q();
            byte bQ2 = (byte) xVar.q();
            if (i10 == 2 || i10 == 3) {
                if (z10) {
                    if (i10 == 3) {
                        f();
                        int i11 = (bQ & 192) >> 6;
                        int i12 = this.f32581i;
                        if (i12 != -1 && i11 != (i12 + 1) % 4) {
                            h();
                            p.f("Cea708Decoder", "Sequence number discontinuity. previous=" + this.f32581i + " current=" + i11);
                        }
                        this.f32581i = i11;
                        int i13 = bQ & Utf8.REPLACEMENT_BYTE;
                        if (i13 == 0) {
                            i13 = 64;
                        }
                        C0340c c0340c = new C0340c(i11, i13);
                        this.f32586o = c0340c;
                        c0340c.f32617c = 1;
                        c0340c.f32616b[0] = bQ2;
                    } else {
                        d7.a.b(i10 == 2);
                        C0340c c0340c2 = this.f32586o;
                        if (c0340c2 == null) {
                            p.b("Cea708Decoder", "Encountered DTVCC_PACKET_DATA before DTVCC_PACKET_START");
                        } else {
                            byte[] bArr = c0340c2.f32616b;
                            int i14 = c0340c2.f32617c;
                            int i15 = i14 + 1;
                            c0340c2.f32617c = i15;
                            bArr[i14] = bQ;
                            c0340c2.f32617c = i14 + 2;
                            bArr[i15] = bQ2;
                        }
                    }
                    C0340c c0340c3 = this.f32586o;
                    if (c0340c3.f32617c == (c0340c3.f32615a * 2) - 1) {
                        f();
                    }
                }
            }
        }
    }

    @Override // s6.d
    public final boolean e() {
        return this.f32584m != this.f32585n;
    }

    /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
    public final void f() {
        C0340c c0340c = this.f32586o;
        if (c0340c == null) {
            return;
        }
        int i10 = c0340c.f32617c;
        byte[] bArr = c0340c.f32616b;
        w wVar = this.f32580h;
        wVar.i(i10, bArr);
        int i11 = 3;
        int iF = wVar.f(3);
        int iF2 = wVar.f(5);
        int i12 = 7;
        int i13 = 2;
        if (iF == 7) {
            wVar.l(2);
            iF = wVar.f(6);
            if (iF < 7) {
                a9.b.e(iF, "Invalid extended service number: ", "Cea708Decoder");
            }
        }
        if (iF2 == 0) {
            if (iF != 0) {
                p.f("Cea708Decoder", "serviceNumber is non-zero (" + iF + ") when blockSize is 0");
            }
        } else if (iF == this.j) {
            boolean z10 = false;
            while (wVar.b() > 0) {
                int iF3 = wVar.f(8);
                if (iF3 == 16) {
                    int iF4 = wVar.f(8);
                    if (iF4 <= 31) {
                        if (iF4 > 7) {
                            if (iF4 <= 15) {
                                wVar.l(8);
                            } else if (iF4 <= 23) {
                                wVar.l(16);
                            } else if (iF4 <= 31) {
                                wVar.l(24);
                            }
                        }
                    } else if (iF4 <= 127) {
                        if (iF4 == 32) {
                            this.f32583l.a(' ');
                        } else if (iF4 == 33) {
                            this.f32583l.a((char) 160);
                        } else if (iF4 == 37) {
                            this.f32583l.a((char) 8230);
                        } else if (iF4 == 42) {
                            this.f32583l.a((char) 352);
                        } else if (iF4 == 44) {
                            this.f32583l.a((char) 338);
                        } else if (iF4 == 63) {
                            this.f32583l.a((char) 376);
                        } else if (iF4 == 57) {
                            this.f32583l.a((char) 8482);
                        } else if (iF4 == 58) {
                            this.f32583l.a((char) 353);
                        } else if (iF4 == 60) {
                            this.f32583l.a((char) 339);
                        } else if (iF4 != 61) {
                            switch (iF4) {
                                case 48:
                                    this.f32583l.a((char) 9608);
                                    break;
                                case 49:
                                    this.f32583l.a((char) 8216);
                                    break;
                                case 50:
                                    this.f32583l.a((char) 8217);
                                    break;
                                case 51:
                                    this.f32583l.a((char) 8220);
                                    break;
                                case 52:
                                    this.f32583l.a((char) 8221);
                                    break;
                                case 53:
                                    this.f32583l.a((char) 8226);
                                    break;
                                default:
                                    switch (iF4) {
                                        case 118:
                                            this.f32583l.a((char) 8539);
                                            break;
                                        case 119:
                                            this.f32583l.a((char) 8540);
                                            break;
                                        case 120:
                                            this.f32583l.a((char) 8541);
                                            break;
                                        case 121:
                                            this.f32583l.a((char) 8542);
                                            break;
                                        case 122:
                                            this.f32583l.a((char) 9474);
                                            break;
                                        case 123:
                                            this.f32583l.a((char) 9488);
                                            break;
                                        case 124:
                                            this.f32583l.a((char) 9492);
                                            break;
                                        case 125:
                                            this.f32583l.a((char) 9472);
                                            break;
                                        case 126:
                                            this.f32583l.a((char) 9496);
                                            break;
                                        case 127:
                                            this.f32583l.a((char) 9484);
                                            break;
                                        default:
                                            a9.b.e(iF4, "Invalid G2 character: ", "Cea708Decoder");
                                            break;
                                    }
                                    break;
                            }
                        } else {
                            this.f32583l.a((char) 8480);
                        }
                        z10 = true;
                    } else {
                        if (iF4 <= 159) {
                            if (iF4 <= 135) {
                                wVar.l(32);
                            } else if (iF4 <= 143) {
                                wVar.l(40);
                            } else if (iF4 <= 159) {
                                wVar.l(2);
                                wVar.l(wVar.f(6) * 8);
                            }
                        } else if (iF4 <= 255) {
                            if (iF4 == 160) {
                                this.f32583l.a((char) 13252);
                            } else {
                                a9.b.e(iF4, "Invalid G3 character: ", "Cea708Decoder");
                                this.f32583l.a('_');
                            }
                            z10 = true;
                        } else {
                            a9.b.e(iF4, "Invalid extended command: ", "Cea708Decoder");
                        }
                        i11 = 3;
                        i12 = 7;
                        i13 = 2;
                    }
                } else if (iF3 <= 31) {
                    if (iF3 != 0) {
                        if (iF3 == i11) {
                            this.f32584m = g();
                        } else if (iF3 != 8) {
                            switch (iF3) {
                                case 12:
                                    h();
                                    break;
                                case 13:
                                    this.f32583l.a('\n');
                                    break;
                                case 14:
                                    break;
                                default:
                                    if (iF3 >= 17 && iF3 <= 23) {
                                        p.f("Cea708Decoder", "Currently unsupported COMMAND_EXT1 Command: " + iF3);
                                        wVar.l(8);
                                    } else if (iF3 < 24 || iF3 > 31) {
                                        a9.b.e(iF3, "Invalid C0 command: ", "Cea708Decoder");
                                    } else {
                                        p.f("Cea708Decoder", "Currently unsupported COMMAND_P16 Command: " + iF3);
                                        wVar.l(16);
                                    }
                                    break;
                            }
                        } else {
                            SpannableStringBuilder spannableStringBuilder = this.f32583l.f32596b;
                            int length = spannableStringBuilder.length();
                            if (length > 0) {
                                spannableStringBuilder.delete(length - 1, length);
                            }
                        }
                    }
                } else if (iF3 <= 127) {
                    if (iF3 == 127) {
                        this.f32583l.a((char) 9835);
                    } else {
                        this.f32583l.a((char) (iF3 & SnappyFramed.STREAM_IDENTIFIER_FLAG));
                    }
                    z10 = true;
                } else {
                    if (iF3 <= 159) {
                        b[] bVarArr = this.f32582k;
                        switch (iF3) {
                            case 128:
                            case 129:
                            case 130:
                            case 131:
                            case 132:
                            case 133:
                            case 134:
                            case 135:
                                int i14 = iF3 - 128;
                                if (this.f32587p != i14) {
                                    this.f32587p = i14;
                                    this.f32583l = bVarArr[i14];
                                }
                                break;
                            case 136:
                                for (int i15 = 1; i15 <= 8; i15++) {
                                    if (wVar.e()) {
                                        b bVar = bVarArr[8 - i15];
                                        bVar.f32595a.clear();
                                        bVar.f32596b.clear();
                                        bVar.f32609p = -1;
                                        bVar.f32610q = -1;
                                        bVar.f32611r = -1;
                                        bVar.f32613t = -1;
                                        bVar.f32614v = 0;
                                    }
                                }
                                break;
                            case 137:
                                for (int i16 = 1; i16 <= 8; i16++) {
                                    if (wVar.e()) {
                                        bVarArr[8 - i16].f32598d = true;
                                    }
                                }
                                break;
                            case 138:
                                for (int i17 = 1; i17 <= 8; i17++) {
                                    if (wVar.e()) {
                                        bVarArr[8 - i17].f32598d = false;
                                    }
                                }
                                break;
                            case 139:
                                for (int i18 = 1; i18 <= 8; i18++) {
                                    if (wVar.e()) {
                                        b bVar2 = bVarArr[8 - i18];
                                        bVar2.f32598d = !bVar2.f32598d;
                                    }
                                }
                                break;
                            case 140:
                                for (int i19 = 1; i19 <= 8; i19++) {
                                    if (wVar.e()) {
                                        bVarArr[8 - i19].d();
                                    }
                                }
                                break;
                            case 141:
                                wVar.l(8);
                                break;
                            case 142:
                                break;
                            case 143:
                                h();
                                break;
                            case 144:
                                if (this.f32583l.f32597c) {
                                    wVar.f(4);
                                    wVar.f(2);
                                    wVar.f(2);
                                    boolean zE = wVar.e();
                                    boolean zE2 = wVar.e();
                                    wVar.f(3);
                                    wVar.f(3);
                                    this.f32583l.e(zE, zE2);
                                } else {
                                    wVar.l(16);
                                }
                                break;
                            case 145:
                                if (this.f32583l.f32597c) {
                                    int iC = b.c(wVar.f(2), wVar.f(2), wVar.f(2), wVar.f(2));
                                    int iC2 = b.c(wVar.f(2), wVar.f(2), wVar.f(2), wVar.f(2));
                                    wVar.l(2);
                                    b.c(wVar.f(2), wVar.f(2), wVar.f(2), 0);
                                    this.f32583l.f(iC, iC2);
                                } else {
                                    wVar.l(24);
                                }
                                break;
                            case 146:
                                if (this.f32583l.f32597c) {
                                    wVar.l(4);
                                    int iF5 = wVar.f(4);
                                    wVar.l(2);
                                    wVar.f(6);
                                    b bVar3 = this.f32583l;
                                    if (bVar3.f32614v != iF5) {
                                        bVar3.a('\n');
                                    }
                                    bVar3.f32614v = iF5;
                                } else {
                                    wVar.l(16);
                                }
                                break;
                            case 147:
                            case 148:
                            case 149:
                            case 150:
                            default:
                                a9.b.e(iF3, "Invalid C1 command: ", "Cea708Decoder");
                                break;
                            case 151:
                                if (this.f32583l.f32597c) {
                                    int iC3 = b.c(wVar.f(2), wVar.f(2), wVar.f(2), wVar.f(2));
                                    wVar.f(2);
                                    b.c(wVar.f(2), wVar.f(2), wVar.f(2), 0);
                                    wVar.e();
                                    wVar.e();
                                    wVar.f(2);
                                    wVar.f(2);
                                    int iF6 = wVar.f(2);
                                    wVar.l(8);
                                    b bVar4 = this.f32583l;
                                    bVar4.f32608o = iC3;
                                    bVar4.f32605l = iF6;
                                } else {
                                    wVar.l(32);
                                }
                                break;
                            case 152:
                            case 153:
                            case 154:
                            case 155:
                            case 156:
                            case 157:
                            case 158:
                            case 159:
                                int i20 = iF3 - 152;
                                b bVar5 = bVarArr[i20];
                                wVar.l(i13);
                                boolean zE3 = wVar.e();
                                boolean zE4 = wVar.e();
                                wVar.e();
                                int iF7 = wVar.f(i11);
                                boolean zE5 = wVar.e();
                                int iF8 = wVar.f(i12);
                                int iF9 = wVar.f(8);
                                int iF10 = wVar.f(4);
                                int iF11 = wVar.f(4);
                                wVar.l(i13);
                                wVar.f(6);
                                wVar.l(i13);
                                int iF12 = wVar.f(3);
                                int iF13 = wVar.f(3);
                                ArrayList arrayList = bVar5.f32595a;
                                bVar5.f32597c = true;
                                bVar5.f32598d = zE3;
                                bVar5.f32604k = zE4;
                                bVar5.f32599e = iF7;
                                bVar5.f32600f = zE5;
                                bVar5.f32601g = iF8;
                                bVar5.f32602h = iF9;
                                bVar5.f32603i = iF10;
                                int i21 = iF11 + 1;
                                if (bVar5.j != i21) {
                                    bVar5.j = i21;
                                    while (true) {
                                        if ((!zE4 || arrayList.size() < bVar5.j) && arrayList.size() < 15) {
                                            break;
                                        } else {
                                            arrayList.remove(0);
                                        }
                                    }
                                }
                                if (iF12 != 0 && bVar5.f32606m != iF12) {
                                    bVar5.f32606m = iF12;
                                    int i22 = iF12 - 1;
                                    int i23 = b.C[i22];
                                    boolean z11 = b.B[i22];
                                    int i24 = b.f32594z[i22];
                                    int i25 = b.A[i22];
                                    int i26 = b.f32593y[i22];
                                    bVar5.f32608o = i23;
                                    bVar5.f32605l = i26;
                                }
                                if (iF13 != 0 && bVar5.f32607n != iF13) {
                                    bVar5.f32607n = iF13;
                                    int i27 = iF13 - 1;
                                    int i28 = b.E[i27];
                                    int i29 = b.D[i27];
                                    bVar5.e(false, false);
                                    bVar5.f(b.f32591w, b.F[i27]);
                                }
                                if (this.f32587p != i20) {
                                    this.f32587p = i20;
                                    this.f32583l = bVarArr[i20];
                                }
                                break;
                        }
                    } else if (iF3 <= 255) {
                        this.f32583l.a((char) (iF3 & SnappyFramed.STREAM_IDENTIFIER_FLAG));
                    } else {
                        a9.b.e(iF3, "Invalid base command: ", "Cea708Decoder");
                    }
                    z10 = true;
                }
                i11 = 3;
                i12 = 7;
                i13 = 2;
            }
            if (z10) {
                this.f32584m = g();
            }
        }
        this.f32586o = null;
    }

    @Override // s6.d, f5.d
    public final void flush() {
        super.flush();
        this.f32584m = null;
        this.f32585n = null;
        this.f32587p = 0;
        this.f32583l = this.f32582k[0];
        h();
        this.f32586o = null;
    }

    public final List<r6.a> g() {
        a aVar;
        Layout.Alignment alignment;
        float f10;
        float f11;
        ArrayList arrayList = new ArrayList();
        for (int i10 = 0; i10 < 8; i10++) {
            b[] bVarArr = this.f32582k;
            b bVar = bVarArr[i10];
            if (bVar.f32597c && (!bVar.f32595a.isEmpty() || bVar.f32596b.length() != 0)) {
                b bVar2 = bVarArr[i10];
                if (bVar2.f32598d) {
                    ArrayList arrayList2 = bVar2.f32595a;
                    if (!bVar2.f32597c || (arrayList2.isEmpty() && bVar2.f32596b.length() == 0)) {
                        aVar = null;
                    } else {
                        SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
                        for (int i11 = 0; i11 < arrayList2.size(); i11++) {
                            spannableStringBuilder.append((CharSequence) arrayList2.get(i11));
                            spannableStringBuilder.append('\n');
                        }
                        spannableStringBuilder.append((CharSequence) bVar2.b());
                        int i12 = bVar2.f32605l;
                        if (i12 == 0) {
                            alignment = Layout.Alignment.ALIGN_NORMAL;
                        } else if (i12 == 1) {
                            alignment = Layout.Alignment.ALIGN_OPPOSITE;
                        } else if (i12 != 2) {
                            if (i12 != 3) {
                                throw new IllegalArgumentException("Unexpected justification value: " + bVar2.f32605l);
                            }
                            alignment = Layout.Alignment.ALIGN_NORMAL;
                        } else {
                            alignment = Layout.Alignment.ALIGN_CENTER;
                        }
                        Layout.Alignment alignment2 = alignment;
                        if (bVar2.f32600f) {
                            f10 = bVar2.f32602h / 99.0f;
                            f11 = bVar2.f32601g / 99.0f;
                        } else {
                            f10 = bVar2.f32602h / 209.0f;
                            f11 = bVar2.f32601g / 74.0f;
                        }
                        float f12 = (f10 * 0.9f) + 0.05f;
                        float f13 = (f11 * 0.9f) + 0.05f;
                        int i13 = bVar2.f32603i;
                        int i14 = i13 / 3;
                        int i15 = i14 == 0 ? 0 : i14 == 1 ? 1 : 2;
                        int i16 = i13 % 3;
                        int i17 = i16 == 0 ? 0 : i16 == 1 ? 1 : 2;
                        int i18 = bVar2.f32608o;
                        aVar = new a(spannableStringBuilder, alignment2, f13, i15, f12, i17, i18 != b.f32592x, i18, bVar2.f32599e);
                    }
                    if (aVar != null) {
                        arrayList.add(aVar);
                    }
                } else {
                    continue;
                }
            }
        }
        Collections.sort(arrayList, a.f32588c);
        ArrayList arrayList3 = new ArrayList(arrayList.size());
        for (int i19 = 0; i19 < arrayList.size(); i19++) {
            arrayList3.add(((a) arrayList.get(i19)).f32589a);
        }
        return DesugarCollections.unmodifiableList(arrayList3);
    }

    @Override // f5.d
    public final String getName() {
        return "Cea708Decoder";
    }

    public final void h() {
        for (int i10 = 0; i10 < 8; i10++) {
            this.f32582k[i10].d();
        }
    }
}
