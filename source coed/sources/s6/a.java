package s6;

import android.text.Layout;
import android.text.SpannableString;
import android.text.SpannableStringBuilder;
import android.text.style.ForegroundColorSpan;
import android.text.style.StyleSpan;
import android.text.style.UnderlineSpan;
import com.huawei.openalliance.ad.ppskit.constant.ba;
import d7.j0;
import d7.p;
import d7.x;
import e8.m;
import java.nio.ByteBuffer;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import r6.f;
import r6.i;

/* JADX INFO: loaded from: classes.dex */
public final class a extends d {

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f32553h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final int f32554i;
    public final int j;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public List<r6.a> f32558n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public List<r6.a> f32559o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public int f32560p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public int f32561q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public boolean f32562r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public boolean f32563s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public byte f32564t;
    public byte u;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public boolean f32566w;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f32567x;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public static final int[] f32550y = {11, 1, 3, 12, 14, 5, 7, 9};

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public static final int[] f32551z = {0, 4, 8, 12, 16, 20, 24, 28};
    public static final int[] A = {-1, -16711936, -16776961, -16711681, -65536, -256, -65281};
    public static final int[] B = {32, 33, 34, 35, 36, 37, 38, 39, 40, 41, 225, 43, 44, 45, 46, 47, 48, 49, 50, 51, 52, 53, 54, 55, 56, 57, 58, 59, 60, 61, 62, 63, 64, 65, 66, 67, 68, 69, 70, 71, 72, 73, 74, 75, 76, 77, 78, 79, 80, 81, 82, 83, 84, 85, 86, 87, 88, 89, 90, 91, 233, 93, 237, 243, 250, 97, 98, 99, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 231, 247, 209, 241, 9632};
    public static final int[] C = {174, 176, 189, 191, 8482, 162, 163, 9834, 224, 32, 232, 226, 234, 238, 244, 251};
    public static final int[] D = {193, 201, 211, 218, 220, 252, 8216, 161, 42, 39, 8212, 169, 8480, 8226, 8220, 8221, 192, 194, ba.f14377l, 200, 202, 203, 235, 206, 207, 239, 212, 217, 249, 219, 171, 187};
    public static final int[] E = {195, 227, 205, 204, 236, 210, 242, 213, 245, 123, 125, 92, 94, 95, 124, 126, 196, 228, 214, 246, 223, 165, 164, 9474, 197, 229, 216, 248, 9484, 9488, 9492, 9496};
    public static final boolean[] F = {false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false, false, true, true, false, true, false, false, true, false, true, true, false, true, false, false, true, true, false, false, true, false, true, true, false};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final x f32552g = new x();

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<C0338a> f32556l = new ArrayList<>();

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public C0338a f32557m = new C0338a(0, 4);

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public int f32565v = 0;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final long f32555k = 16000000;

    /* JADX INFO: renamed from: s6.a$a, reason: collision with other inner class name */
    public static final class C0338a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ArrayList f32568a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final ArrayList f32569b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final StringBuilder f32570c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public int f32571d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public int f32572e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public int f32573f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public int f32574g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public int f32575h;

        /* JADX INFO: renamed from: s6.a$a$a, reason: collision with other inner class name */
        public static class C0339a {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final int f32576a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final boolean f32577b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public int f32578c;

            public C0339a(int i10, int i11, boolean z10) {
                this.f32576a = i10;
                this.f32577b = z10;
                this.f32578c = i11;
            }
        }

        public C0338a(int i10, int i11) {
            ArrayList arrayList = new ArrayList();
            this.f32568a = arrayList;
            ArrayList arrayList2 = new ArrayList();
            this.f32569b = arrayList2;
            StringBuilder sb2 = new StringBuilder();
            this.f32570c = sb2;
            this.f32574g = i10;
            arrayList.clear();
            arrayList2.clear();
            sb2.setLength(0);
            this.f32571d = 15;
            this.f32572e = 0;
            this.f32573f = 0;
            this.f32575h = i11;
        }

        public final void a(char c10) {
            StringBuilder sb2 = this.f32570c;
            if (sb2.length() < 32) {
                sb2.append(c10);
            }
        }

        public final void b() {
            StringBuilder sb2 = this.f32570c;
            int length = sb2.length();
            if (length > 0) {
                sb2.delete(length - 1, length);
                ArrayList arrayList = this.f32568a;
                for (int size = arrayList.size() - 1; size >= 0; size--) {
                    C0339a c0339a = (C0339a) arrayList.get(size);
                    int i10 = c0339a.f32578c;
                    if (i10 != length) {
                        return;
                    }
                    c0339a.f32578c = i10 - 1;
                }
            }
        }

        public final r6.a c(int i10) {
            float f10;
            int i11 = this.f32572e + this.f32573f;
            int i12 = 32 - i11;
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder();
            int i13 = 0;
            while (true) {
                ArrayList arrayList = this.f32569b;
                if (i13 >= arrayList.size()) {
                    break;
                }
                CharSequence charSequenceSubSequence = (CharSequence) arrayList.get(i13);
                int i14 = j0.f21513a;
                if (charSequenceSubSequence.length() > i12) {
                    charSequenceSubSequence = charSequenceSubSequence.subSequence(0, i12);
                }
                spannableStringBuilder.append(charSequenceSubSequence);
                spannableStringBuilder.append('\n');
                i13++;
            }
            SpannableString spannableStringD = d();
            int i15 = j0.f21513a;
            int length = spannableStringD.length();
            SpannableString spannableStringSubSequence = spannableStringD;
            if (length > i12) {
                spannableStringSubSequence = spannableStringD.subSequence(0, i12);
            }
            spannableStringBuilder.append((CharSequence) spannableStringSubSequence);
            if (spannableStringBuilder.length() == 0) {
                return null;
            }
            int length2 = i12 - spannableStringBuilder.length();
            int i16 = i11 - length2;
            if (i10 == Integer.MIN_VALUE) {
                if (this.f32574g != 2 || (Math.abs(i16) >= 3 && length2 >= 0)) {
                    i10 = (this.f32574g != 2 || i16 <= 0) ? 0 : 2;
                } else {
                    i10 = 1;
                }
            }
            if (i10 != 1) {
                if (i10 == 2) {
                    i11 = 32 - length2;
                }
                f10 = ((i11 / 32.0f) * 0.8f) + 0.1f;
            } else {
                f10 = 0.5f;
            }
            int i17 = this.f32571d;
            if (i17 > 7) {
                i17 -= 17;
            } else if (this.f32574g == 1) {
                i17 -= this.f32575h - 1;
            }
            r6.a.C0327a c0327a = new r6.a.C0327a();
            c0327a.f32063a = spannableStringBuilder;
            c0327a.f32065c = Layout.Alignment.ALIGN_NORMAL;
            c0327a.f32067e = i17;
            c0327a.f32068f = 1;
            c0327a.f32070h = f10;
            c0327a.f32071i = i10;
            return c0327a.a();
        }

        public final SpannableString d() {
            SpannableStringBuilder spannableStringBuilder = new SpannableStringBuilder(this.f32570c);
            int length = spannableStringBuilder.length();
            int i10 = 0;
            int i11 = -1;
            int i12 = -1;
            int i13 = 0;
            int i14 = -1;
            int i15 = -1;
            boolean z10 = false;
            while (true) {
                ArrayList arrayList = this.f32568a;
                if (i10 >= arrayList.size()) {
                    break;
                }
                C0339a c0339a = (C0339a) arrayList.get(i10);
                boolean z11 = c0339a.f32577b;
                int i16 = c0339a.f32576a;
                if (i16 != 8) {
                    boolean z12 = i16 == 7;
                    if (i16 != 7) {
                        i15 = a.A[i16];
                    }
                    z10 = z12;
                }
                int i17 = c0339a.f32578c;
                i10++;
                if (i17 != (i10 < arrayList.size() ? ((C0339a) arrayList.get(i10)).f32578c : length)) {
                    if (i11 != -1 && !z11) {
                        spannableStringBuilder.setSpan(new UnderlineSpan(), i11, i17, 33);
                        i11 = -1;
                    } else if (i11 == -1 && z11) {
                        i11 = i17;
                    }
                    if (i12 != -1 && !z10) {
                        spannableStringBuilder.setSpan(new StyleSpan(2), i12, i17, 33);
                        i12 = -1;
                    } else if (i12 == -1 && z10) {
                        i12 = i17;
                    }
                    if (i15 != i14) {
                        if (i14 != -1) {
                            spannableStringBuilder.setSpan(new ForegroundColorSpan(i14), i13, i17, 33);
                        }
                        i14 = i15;
                        i13 = i17;
                    }
                }
            }
            if (i11 != -1 && i11 != length) {
                spannableStringBuilder.setSpan(new UnderlineSpan(), i11, length, 33);
            }
            if (i12 != -1 && i12 != length) {
                spannableStringBuilder.setSpan(new StyleSpan(2), i12, length, 33);
            }
            if (i13 != length && i14 != -1) {
                spannableStringBuilder.setSpan(new ForegroundColorSpan(i14), i13, length, 33);
            }
            return new SpannableString(spannableStringBuilder);
        }

        public final boolean e() {
            return this.f32568a.isEmpty() && this.f32569b.isEmpty() && this.f32570c.length() == 0;
        }
    }

    public a(String str, int i10) {
        this.f32553h = "application/x-mp4-cea-608".equals(str) ? 2 : 3;
        if (i10 == 1) {
            this.j = 0;
            this.f32554i = 0;
        } else if (i10 == 2) {
            this.j = 1;
            this.f32554i = 0;
        } else if (i10 == 3) {
            this.j = 0;
            this.f32554i = 1;
        } else if (i10 != 4) {
            p.f("Cea608Decoder", "Invalid channel. Defaulting to CC1.");
            this.j = 0;
            this.f32554i = 0;
        } else {
            this.j = 1;
            this.f32554i = 1;
        }
        h(0);
        g();
        this.f32566w = true;
        this.f32567x = -9223372036854775807L;
    }

    @Override // s6.d
    public final m b() {
        List<r6.a> list = this.f32558n;
        this.f32559o = list;
        list.getClass();
        return new m(list);
    }

    /* JADX WARN: Code duplicated, block: B:121:0x019b  */
    /* JADX WARN: Code duplicated, block: B:123:0x01a1 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:127:0x01af A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:128:0x01b1  */
    /* JADX WARN: Code duplicated, block: B:131:0x01b7  */
    /* JADX WARN: Code duplicated, block: B:133:0x01bb  */
    /* JADX WARN: Code duplicated, block: B:134:0x01be  */
    /* JADX WARN: Code duplicated, block: B:137:0x01c4 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:138:0x01c6  */
    /* JADX WARN: Code duplicated, block: B:140:0x01cb  */
    /* JADX WARN: Code duplicated, block: B:141:0x01d6  */
    /* JADX WARN: Code duplicated, block: B:142:0x01db  */
    /* JADX WARN: Code duplicated, block: B:143:0x01dd  */
    /* JADX WARN: Code duplicated, block: B:148:0x0208 A[LOOP:1: B:146:0x0202->B:148:0x0208, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:149:0x020c  */
    /* JADX WARN: Code duplicated, block: B:151:0x0212 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:152:0x0214  */
    /* JADX WARN: Code duplicated, block: B:153:0x0219  */
    /* JADX WARN: Code duplicated, block: B:154:0x0220  */
    /* JADX WARN: Code duplicated, block: B:155:0x022b  */
    /* JADX WARN: Code duplicated, block: B:156:0x0236  */
    /* JADX WARN: Code duplicated, block: B:157:0x0241  */
    /* JADX WARN: Code duplicated, block: B:158:0x0246  */
    /* JADX WARN: Code duplicated, block: B:159:0x024b  */
    /* JADX WARN: Code duplicated, block: B:161:0x025c  */
    /* JADX WARN: Code duplicated, block: B:179:0x0086 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:180:0x0081 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:181:0x007f A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:182:0x00af A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:183:0x00be A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:188:0x0014 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:189:0x0014 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:191:0x0014 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:26:0x005a  */
    /* JADX WARN: Code duplicated, block: B:49:0x0093  */
    /* JADX WARN: Code duplicated, block: B:51:0x0097  */
    /* JADX WARN: Code duplicated, block: B:52:0x0099  */
    /* JADX WARN: Code duplicated, block: B:58:0x00a7 A[FALL_THROUGH] */
    /* JADX WARN: Code duplicated, block: B:64:0x00b3  */
    /* JADX WARN: Code duplicated, block: B:68:0x00c0  */
    /* JADX WARN: Code duplicated, block: B:73:0x00d9  */
    /* JADX WARN: Code duplicated, block: B:75:0x00df  */
    /* JADX WARN: Code duplicated, block: B:83:0x0101 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:84:0x0103  */
    /* JADX WARN: Code duplicated, block: B:91:0x012b  */
    /* JADX WARN: Code duplicated, block: B:93:0x012f  */
    @Override // s6.d
    public final void c(d.a aVar) {
        boolean z10;
        int i10;
        int[] iArr;
        int i11;
        int i12;
        int i13;
        ArrayList arrayList;
        int iMin;
        ByteBuffer byteBuffer = aVar.f22713c;
        byteBuffer.getClass();
        byte[] bArrArray = byteBuffer.array();
        int iLimit = byteBuffer.limit();
        x xVar = this.f32552g;
        xVar.y(iLimit, bArrArray);
        boolean z11 = false;
        while (true) {
            int iA = xVar.a();
            int i14 = this.f32553h;
            if (iA < i14) {
                break;
            }
            byte bQ = i14 == 2 ? (byte) -4 : (byte) xVar.q();
            int iQ = xVar.q();
            int iQ2 = xVar.q();
            if ((bQ & 2) == 0 && (bQ & 1) == this.f32554i) {
                byte b10 = (byte) (iQ & 127);
                byte b11 = (byte) (iQ2 & 127);
                if (b10 != 0 || b11 != 0) {
                    boolean z12 = this.f32562r;
                    if ((bQ & 4) == 4) {
                        boolean[] zArr = F;
                        if (zArr[iQ] && zArr[iQ2]) {
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                    } else {
                        z10 = false;
                    }
                    this.f32562r = z10;
                    if (!z10 || (b10 & 240) != 16) {
                        this.f32563s = false;
                        if (!z10) {
                            if (1 > b10 && b10 <= 15) {
                                this.f32566w = false;
                            } else if ((b10 & 247) == 20) {
                                if (b11 == 32 && b11 != 47) {
                                    switch (b11) {
                                        default:
                                            switch (b11) {
                                                case 42:
                                                case 43:
                                                    this.f32566w = false;
                                                    break;
                                            }
                                        case 37:
                                        case 38:
                                        case 39:
                                            this.f32566w = true;
                                            break;
                                    }
                                } else {
                                    this.f32566w = true;
                                }
                            }
                            if (this.f32566w) {
                                i10 = b10 & 224;
                                if (i10 == 0) {
                                    this.f32565v = (b10 >> 3) & 1;
                                }
                                if (this.f32565v != this.j) {
                                    if (i10 == 0) {
                                        i11 = b10 & 247;
                                        if (i11 == 17 || (b11 & 240) != 48) {
                                            i12 = b10 & 246;
                                            if (i12 != 18 && (b11 & 224) == 32) {
                                                this.f32557m.b();
                                                this.f32557m.a((char) ((b10 & 1) == 0 ? D[b11 & 31] : E[b11 & 31]));
                                            } else if (i11 != 17 && (b11 & 240) == 32) {
                                                this.f32557m.a(' ');
                                                boolean z13 = (b11 & 1) == 1;
                                                C0338a c0338a = this.f32557m;
                                                c0338a.f32568a.add(new C0338a.C0339a((b11 >> 1) & 7, c0338a.f32570c.length(), z13));
                                            } else if ((b10 & 240) != 16 && (b11 & 192) == 64) {
                                                int i15 = f32550y[b10 & 7];
                                                if ((b11 & 32) != 0) {
                                                    i15++;
                                                }
                                                C0338a c0338a2 = this.f32557m;
                                                if (i15 != c0338a2.f32571d) {
                                                    if (this.f32560p != 1 && !c0338a2.e()) {
                                                        C0338a c0338a3 = new C0338a(this.f32560p, this.f32561q);
                                                        this.f32557m = c0338a3;
                                                        this.f32556l.add(c0338a3);
                                                    }
                                                    this.f32557m.f32571d = i15;
                                                }
                                                boolean z14 = (b11 & 16) == 16;
                                                boolean z15 = (b11 & 1) == 1;
                                                int i16 = (b11 >> 1) & 7;
                                                C0338a c0338a4 = this.f32557m;
                                                c0338a4.f32568a.add(new C0338a.C0339a(z14 ? 8 : i16, c0338a4.f32570c.length(), z15));
                                                if (z14) {
                                                    this.f32557m.f32572e = f32551z[i16];
                                                }
                                            } else if (i11 != 23 && b11 >= 33 && b11 <= 35) {
                                                this.f32557m.f32573f = b11 - 32;
                                            } else if (i12 == 20 && (b11 & 240) == 32) {
                                                if (b11 == 32) {
                                                    h(2);
                                                } else if (b11 != 41) {
                                                    switch (b11) {
                                                        case 37:
                                                            h(1);
                                                            this.f32561q = 2;
                                                            this.f32557m.f32575h = 2;
                                                            break;
                                                        case 38:
                                                            h(1);
                                                            this.f32561q = 3;
                                                            this.f32557m.f32575h = 3;
                                                            break;
                                                        case 39:
                                                            h(1);
                                                            this.f32561q = 4;
                                                            this.f32557m.f32575h = 4;
                                                            break;
                                                        default:
                                                            i13 = this.f32560p;
                                                            if (i13 != 0) {
                                                                if (b11 != 33) {
                                                                    switch (b11) {
                                                                        case 44:
                                                                            this.f32558n = Collections.EMPTY_LIST;
                                                                            if (i13 != 1 || i13 == 3) {
                                                                                g();
                                                                            }
                                                                            break;
                                                                        case 45:
                                                                            if (i13 == 1 && !this.f32557m.e()) {
                                                                                C0338a c0338a5 = this.f32557m;
                                                                                arrayList = c0338a5.f32569b;
                                                                                arrayList.add(c0338a5.d());
                                                                                c0338a5.f32570c.setLength(0);
                                                                                c0338a5.f32568a.clear();
                                                                                iMin = Math.min(c0338a5.f32575h, c0338a5.f32571d);
                                                                                while (arrayList.size() >= iMin) {
                                                                                    arrayList.remove(0);
                                                                                }
                                                                            }
                                                                            break;
                                                                        case 46:
                                                                            g();
                                                                            break;
                                                                        case 47:
                                                                            this.f32558n = f();
                                                                            g();
                                                                            break;
                                                                    }
                                                                } else {
                                                                    this.f32557m.b();
                                                                    break;
                                                                }
                                                            }
                                                            break;
                                                    }
                                                } else {
                                                    h(3);
                                                }
                                            }
                                        } else {
                                            this.f32557m.a((char) C[b11 & 15]);
                                        }
                                    } else {
                                        C0338a c0338a6 = this.f32557m;
                                        iArr = B;
                                        c0338a6.a((char) iArr[(b10 & 127) - 32]);
                                        if ((b11 & 224) != 0) {
                                            this.f32557m.a((char) iArr[(b11 & 127) - 32]);
                                        }
                                    }
                                    z11 = true;
                                }
                            }
                        } else if (z12) {
                            g();
                            z11 = true;
                        }
                    } else if (this.f32563s && this.f32564t == b10 && this.u == b11) {
                        this.f32563s = false;
                    } else {
                        this.f32563s = true;
                        this.f32564t = b10;
                        this.u = b11;
                        if (!z10) {
                            if (1 > b10) {
                                if ((b10 & 247) == 20) {
                                    if (b11 == 32) {
                                        this.f32566w = true;
                                    } else {
                                        this.f32566w = true;
                                    }
                                }
                            } else if ((b10 & 247) == 20) {
                                if (b11 == 32) {
                                    this.f32566w = true;
                                } else {
                                    this.f32566w = true;
                                }
                            }
                            if (this.f32566w) {
                                i10 = b10 & 224;
                                if (i10 == 0) {
                                    this.f32565v = (b10 >> 3) & 1;
                                }
                                if (this.f32565v != this.j) {
                                    if (i10 == 0) {
                                        i11 = b10 & 247;
                                        if (i11 == 17) {
                                            i12 = b10 & 246;
                                            if (i12 != 18) {
                                                if (i11 != 17) {
                                                    if ((b10 & 240) != 16) {
                                                        if (i11 != 23) {
                                                            if (i12 == 20) {
                                                                if (b11 == 32) {
                                                                    h(2);
                                                                } else if (b11 != 41) {
                                                                    switch (b11) {
                                                                        case 37:
                                                                            h(1);
                                                                            this.f32561q = 2;
                                                                            this.f32557m.f32575h = 2;
                                                                            break;
                                                                        case 38:
                                                                            h(1);
                                                                            this.f32561q = 3;
                                                                            this.f32557m.f32575h = 3;
                                                                            break;
                                                                        case 39:
                                                                            h(1);
                                                                            this.f32561q = 4;
                                                                            this.f32557m.f32575h = 4;
                                                                            break;
                                                                        default:
                                                                            i13 = this.f32560p;
                                                                            if (i13 != 0) {
                                                                                if (b11 != 33) {
                                                                                    switch (b11) {
                                                                                        case 44:
                                                                                            this.f32558n = Collections.EMPTY_LIST;
                                                                                            if (i13 != 1) {
                                                                                                g();
                                                                                            } else {
                                                                                                g();
                                                                                            }
                                                                                            break;
                                                                                        case 45:
                                                                                            if (i13 == 1) {
                                                                                                C0338a c0338a7 = this.f32557m;
                                                                                                arrayList = c0338a7.f32569b;
                                                                                                arrayList.add(c0338a7.d());
                                                                                                c0338a7.f32570c.setLength(0);
                                                                                                c0338a7.f32568a.clear();
                                                                                                iMin = Math.min(c0338a7.f32575h, c0338a7.f32571d);
                                                                                                while (arrayList.size() >= iMin) {
                                                                                                    arrayList.remove(0);
                                                                                                }
                                                                                            }
                                                                                            break;
                                                                                        case 46:
                                                                                            g();
                                                                                            break;
                                                                                        case 47:
                                                                                            this.f32558n = f();
                                                                                            g();
                                                                                            break;
                                                                                    }
                                                                                } else {
                                                                                    this.f32557m.b();
                                                                                    break;
                                                                                }
                                                                            }
                                                                            break;
                                                                    }
                                                                } else {
                                                                    h(3);
                                                                }
                                                            }
                                                        } else if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a8 = this.f32557m;
                                                                                            arrayList = c0338a8.f32569b;
                                                                                            arrayList.add(c0338a8.d());
                                                                                            c0338a8.f32570c.setLength(0);
                                                                                            c0338a8.f32568a.clear();
                                                                                            iMin = Math.min(c0338a8.f32575h, c0338a8.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a9 = this.f32557m;
                                                                                            arrayList = c0338a9.f32569b;
                                                                                            arrayList.add(c0338a9.d());
                                                                                            c0338a9.f32570c.setLength(0);
                                                                                            c0338a9.f32568a.clear();
                                                                                            iMin = Math.min(c0338a9.f32575h, c0338a9.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a10 = this.f32557m;
                                                                                        arrayList = c0338a10.f32569b;
                                                                                        arrayList.add(c0338a10.d());
                                                                                        c0338a10.f32570c.setLength(0);
                                                                                        c0338a10.f32568a.clear();
                                                                                        iMin = Math.min(c0338a10.f32575h, c0338a10.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if ((b10 & 240) != 16) {
                                                    if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a11 = this.f32557m;
                                                                                            arrayList = c0338a11.f32569b;
                                                                                            arrayList.add(c0338a11.d());
                                                                                            c0338a11.f32570c.setLength(0);
                                                                                            c0338a11.f32568a.clear();
                                                                                            iMin = Math.min(c0338a11.f32575h, c0338a11.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a12 = this.f32557m;
                                                                                        arrayList = c0338a12.f32569b;
                                                                                        arrayList.add(c0338a12.d());
                                                                                        c0338a12.f32570c.setLength(0);
                                                                                        c0338a12.f32568a.clear();
                                                                                        iMin = Math.min(c0338a12.f32575h, c0338a12.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a13 = this.f32557m;
                                                                                        arrayList = c0338a13.f32569b;
                                                                                        arrayList.add(c0338a13.d());
                                                                                        c0338a13.f32570c.setLength(0);
                                                                                        c0338a13.f32568a.clear();
                                                                                        iMin = Math.min(c0338a13.f32575h, c0338a13.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a14 = this.f32557m;
                                                                                    arrayList = c0338a14.f32569b;
                                                                                    arrayList.add(c0338a14.d());
                                                                                    c0338a14.f32570c.setLength(0);
                                                                                    c0338a14.f32568a.clear();
                                                                                    iMin = Math.min(c0338a14.f32575h, c0338a14.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i11 != 17) {
                                                if ((b10 & 240) != 16) {
                                                    if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a15 = this.f32557m;
                                                                                            arrayList = c0338a15.f32569b;
                                                                                            arrayList.add(c0338a15.d());
                                                                                            c0338a15.f32570c.setLength(0);
                                                                                            c0338a15.f32568a.clear();
                                                                                            iMin = Math.min(c0338a15.f32575h, c0338a15.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a16 = this.f32557m;
                                                                                        arrayList = c0338a16.f32569b;
                                                                                        arrayList.add(c0338a16.d());
                                                                                        c0338a16.f32570c.setLength(0);
                                                                                        c0338a16.f32568a.clear();
                                                                                        iMin = Math.min(c0338a16.f32575h, c0338a16.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a17 = this.f32557m;
                                                                                        arrayList = c0338a17.f32569b;
                                                                                        arrayList.add(c0338a17.d());
                                                                                        c0338a17.f32570c.setLength(0);
                                                                                        c0338a17.f32568a.clear();
                                                                                        iMin = Math.min(c0338a17.f32575h, c0338a17.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a18 = this.f32557m;
                                                                                    arrayList = c0338a18.f32569b;
                                                                                    arrayList.add(c0338a18.d());
                                                                                    c0338a18.f32570c.setLength(0);
                                                                                    c0338a18.f32568a.clear();
                                                                                    iMin = Math.min(c0338a18.f32575h, c0338a18.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if ((b10 & 240) != 16) {
                                                if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a19 = this.f32557m;
                                                                                        arrayList = c0338a19.f32569b;
                                                                                        arrayList.add(c0338a19.d());
                                                                                        c0338a19.f32570c.setLength(0);
                                                                                        c0338a19.f32568a.clear();
                                                                                        iMin = Math.min(c0338a19.f32575h, c0338a19.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a110 = this.f32557m;
                                                                                    arrayList = c0338a110.f32569b;
                                                                                    arrayList.add(c0338a110.d());
                                                                                    c0338a110.f32570c.setLength(0);
                                                                                    c0338a110.f32568a.clear();
                                                                                    iMin = Math.min(c0338a110.f32575h, c0338a110.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i11 != 23) {
                                                if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a111 = this.f32557m;
                                                                                    arrayList = c0338a111.f32569b;
                                                                                    arrayList.add(c0338a111.d());
                                                                                    c0338a111.f32570c.setLength(0);
                                                                                    c0338a111.f32568a.clear();
                                                                                    iMin = Math.min(c0338a111.f32575h, c0338a111.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i12 == 20) {
                                                if (b11 == 32) {
                                                    h(2);
                                                } else if (b11 != 41) {
                                                    switch (b11) {
                                                        case 37:
                                                            h(1);
                                                            this.f32561q = 2;
                                                            this.f32557m.f32575h = 2;
                                                            break;
                                                        case 38:
                                                            h(1);
                                                            this.f32561q = 3;
                                                            this.f32557m.f32575h = 3;
                                                            break;
                                                        case 39:
                                                            h(1);
                                                            this.f32561q = 4;
                                                            this.f32557m.f32575h = 4;
                                                            break;
                                                        default:
                                                            i13 = this.f32560p;
                                                            if (i13 != 0) {
                                                                if (b11 != 33) {
                                                                    switch (b11) {
                                                                        case 44:
                                                                            this.f32558n = Collections.EMPTY_LIST;
                                                                            if (i13 != 1) {
                                                                                g();
                                                                            } else {
                                                                                g();
                                                                            }
                                                                            break;
                                                                        case 45:
                                                                            if (i13 == 1) {
                                                                                C0338a c0338a112 = this.f32557m;
                                                                                arrayList = c0338a112.f32569b;
                                                                                arrayList.add(c0338a112.d());
                                                                                c0338a112.f32570c.setLength(0);
                                                                                c0338a112.f32568a.clear();
                                                                                iMin = Math.min(c0338a112.f32575h, c0338a112.f32571d);
                                                                                while (arrayList.size() >= iMin) {
                                                                                    arrayList.remove(0);
                                                                                }
                                                                            }
                                                                            break;
                                                                        case 46:
                                                                            g();
                                                                            break;
                                                                        case 47:
                                                                            this.f32558n = f();
                                                                            g();
                                                                            break;
                                                                    }
                                                                } else {
                                                                    this.f32557m.b();
                                                                    break;
                                                                }
                                                            }
                                                            break;
                                                    }
                                                } else {
                                                    h(3);
                                                }
                                            }
                                        } else {
                                            i12 = b10 & 246;
                                            if (i12 != 18) {
                                                if (i11 != 17) {
                                                    if ((b10 & 240) != 16) {
                                                        if (i11 != 23) {
                                                            if (i12 == 20) {
                                                                if (b11 == 32) {
                                                                    h(2);
                                                                } else if (b11 != 41) {
                                                                    switch (b11) {
                                                                        case 37:
                                                                            h(1);
                                                                            this.f32561q = 2;
                                                                            this.f32557m.f32575h = 2;
                                                                            break;
                                                                        case 38:
                                                                            h(1);
                                                                            this.f32561q = 3;
                                                                            this.f32557m.f32575h = 3;
                                                                            break;
                                                                        case 39:
                                                                            h(1);
                                                                            this.f32561q = 4;
                                                                            this.f32557m.f32575h = 4;
                                                                            break;
                                                                        default:
                                                                            i13 = this.f32560p;
                                                                            if (i13 != 0) {
                                                                                if (b11 != 33) {
                                                                                    switch (b11) {
                                                                                        case 44:
                                                                                            this.f32558n = Collections.EMPTY_LIST;
                                                                                            if (i13 != 1) {
                                                                                                g();
                                                                                            } else {
                                                                                                g();
                                                                                            }
                                                                                            break;
                                                                                        case 45:
                                                                                            if (i13 == 1) {
                                                                                                C0338a c0338a113 = this.f32557m;
                                                                                                arrayList = c0338a113.f32569b;
                                                                                                arrayList.add(c0338a113.d());
                                                                                                c0338a113.f32570c.setLength(0);
                                                                                                c0338a113.f32568a.clear();
                                                                                                iMin = Math.min(c0338a113.f32575h, c0338a113.f32571d);
                                                                                                while (arrayList.size() >= iMin) {
                                                                                                    arrayList.remove(0);
                                                                                                }
                                                                                            }
                                                                                            break;
                                                                                        case 46:
                                                                                            g();
                                                                                            break;
                                                                                        case 47:
                                                                                            this.f32558n = f();
                                                                                            g();
                                                                                            break;
                                                                                    }
                                                                                } else {
                                                                                    this.f32557m.b();
                                                                                    break;
                                                                                }
                                                                            }
                                                                            break;
                                                                    }
                                                                } else {
                                                                    h(3);
                                                                }
                                                            }
                                                        } else if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a114 = this.f32557m;
                                                                                            arrayList = c0338a114.f32569b;
                                                                                            arrayList.add(c0338a114.d());
                                                                                            c0338a114.f32570c.setLength(0);
                                                                                            c0338a114.f32568a.clear();
                                                                                            iMin = Math.min(c0338a114.f32575h, c0338a114.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a115 = this.f32557m;
                                                                                            arrayList = c0338a115.f32569b;
                                                                                            arrayList.add(c0338a115.d());
                                                                                            c0338a115.f32570c.setLength(0);
                                                                                            c0338a115.f32568a.clear();
                                                                                            iMin = Math.min(c0338a115.f32575h, c0338a115.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a116 = this.f32557m;
                                                                                        arrayList = c0338a116.f32569b;
                                                                                        arrayList.add(c0338a116.d());
                                                                                        c0338a116.f32570c.setLength(0);
                                                                                        c0338a116.f32568a.clear();
                                                                                        iMin = Math.min(c0338a116.f32575h, c0338a116.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if ((b10 & 240) != 16) {
                                                    if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a117 = this.f32557m;
                                                                                            arrayList = c0338a117.f32569b;
                                                                                            arrayList.add(c0338a117.d());
                                                                                            c0338a117.f32570c.setLength(0);
                                                                                            c0338a117.f32568a.clear();
                                                                                            iMin = Math.min(c0338a117.f32575h, c0338a117.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a118 = this.f32557m;
                                                                                        arrayList = c0338a118.f32569b;
                                                                                        arrayList.add(c0338a118.d());
                                                                                        c0338a118.f32570c.setLength(0);
                                                                                        c0338a118.f32568a.clear();
                                                                                        iMin = Math.min(c0338a118.f32575h, c0338a118.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a119 = this.f32557m;
                                                                                        arrayList = c0338a119.f32569b;
                                                                                        arrayList.add(c0338a119.d());
                                                                                        c0338a119.f32570c.setLength(0);
                                                                                        c0338a119.f32568a.clear();
                                                                                        iMin = Math.min(c0338a119.f32575h, c0338a119.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a1110 = this.f32557m;
                                                                                    arrayList = c0338a1110.f32569b;
                                                                                    arrayList.add(c0338a1110.d());
                                                                                    c0338a1110.f32570c.setLength(0);
                                                                                    c0338a1110.f32568a.clear();
                                                                                    iMin = Math.min(c0338a1110.f32575h, c0338a1110.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i11 != 17) {
                                                if ((b10 & 240) != 16) {
                                                    if (i11 != 23) {
                                                        if (i12 == 20) {
                                                            if (b11 == 32) {
                                                                h(2);
                                                            } else if (b11 != 41) {
                                                                switch (b11) {
                                                                    case 37:
                                                                        h(1);
                                                                        this.f32561q = 2;
                                                                        this.f32557m.f32575h = 2;
                                                                        break;
                                                                    case 38:
                                                                        h(1);
                                                                        this.f32561q = 3;
                                                                        this.f32557m.f32575h = 3;
                                                                        break;
                                                                    case 39:
                                                                        h(1);
                                                                        this.f32561q = 4;
                                                                        this.f32557m.f32575h = 4;
                                                                        break;
                                                                    default:
                                                                        i13 = this.f32560p;
                                                                        if (i13 != 0) {
                                                                            if (b11 != 33) {
                                                                                switch (b11) {
                                                                                    case 44:
                                                                                        this.f32558n = Collections.EMPTY_LIST;
                                                                                        if (i13 != 1) {
                                                                                            g();
                                                                                        } else {
                                                                                            g();
                                                                                        }
                                                                                        break;
                                                                                    case 45:
                                                                                        if (i13 == 1) {
                                                                                            C0338a c0338a1111 = this.f32557m;
                                                                                            arrayList = c0338a1111.f32569b;
                                                                                            arrayList.add(c0338a1111.d());
                                                                                            c0338a1111.f32570c.setLength(0);
                                                                                            c0338a1111.f32568a.clear();
                                                                                            iMin = Math.min(c0338a1111.f32575h, c0338a1111.f32571d);
                                                                                            while (arrayList.size() >= iMin) {
                                                                                                arrayList.remove(0);
                                                                                            }
                                                                                        }
                                                                                        break;
                                                                                    case 46:
                                                                                        g();
                                                                                        break;
                                                                                    case 47:
                                                                                        this.f32558n = f();
                                                                                        g();
                                                                                        break;
                                                                                }
                                                                            } else {
                                                                                this.f32557m.b();
                                                                                break;
                                                                            }
                                                                        }
                                                                        break;
                                                                }
                                                            } else {
                                                                h(3);
                                                            }
                                                        }
                                                    } else if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a1112 = this.f32557m;
                                                                                        arrayList = c0338a1112.f32569b;
                                                                                        arrayList.add(c0338a1112.d());
                                                                                        c0338a1112.f32570c.setLength(0);
                                                                                        c0338a1112.f32568a.clear();
                                                                                        iMin = Math.min(c0338a1112.f32575h, c0338a1112.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a1113 = this.f32557m;
                                                                                        arrayList = c0338a1113.f32569b;
                                                                                        arrayList.add(c0338a1113.d());
                                                                                        c0338a1113.f32570c.setLength(0);
                                                                                        c0338a1113.f32568a.clear();
                                                                                        iMin = Math.min(c0338a1113.f32575h, c0338a1113.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a1114 = this.f32557m;
                                                                                    arrayList = c0338a1114.f32569b;
                                                                                    arrayList.add(c0338a1114.d());
                                                                                    c0338a1114.f32570c.setLength(0);
                                                                                    c0338a1114.f32568a.clear();
                                                                                    iMin = Math.min(c0338a1114.f32575h, c0338a1114.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if ((b10 & 240) != 16) {
                                                if (i11 != 23) {
                                                    if (i12 == 20) {
                                                        if (b11 == 32) {
                                                            h(2);
                                                        } else if (b11 != 41) {
                                                            switch (b11) {
                                                                case 37:
                                                                    h(1);
                                                                    this.f32561q = 2;
                                                                    this.f32557m.f32575h = 2;
                                                                    break;
                                                                case 38:
                                                                    h(1);
                                                                    this.f32561q = 3;
                                                                    this.f32557m.f32575h = 3;
                                                                    break;
                                                                case 39:
                                                                    h(1);
                                                                    this.f32561q = 4;
                                                                    this.f32557m.f32575h = 4;
                                                                    break;
                                                                default:
                                                                    i13 = this.f32560p;
                                                                    if (i13 != 0) {
                                                                        if (b11 != 33) {
                                                                            switch (b11) {
                                                                                case 44:
                                                                                    this.f32558n = Collections.EMPTY_LIST;
                                                                                    if (i13 != 1) {
                                                                                        g();
                                                                                    } else {
                                                                                        g();
                                                                                    }
                                                                                    break;
                                                                                case 45:
                                                                                    if (i13 == 1) {
                                                                                        C0338a c0338a1115 = this.f32557m;
                                                                                        arrayList = c0338a1115.f32569b;
                                                                                        arrayList.add(c0338a1115.d());
                                                                                        c0338a1115.f32570c.setLength(0);
                                                                                        c0338a1115.f32568a.clear();
                                                                                        iMin = Math.min(c0338a1115.f32575h, c0338a1115.f32571d);
                                                                                        while (arrayList.size() >= iMin) {
                                                                                            arrayList.remove(0);
                                                                                        }
                                                                                    }
                                                                                    break;
                                                                                case 46:
                                                                                    g();
                                                                                    break;
                                                                                case 47:
                                                                                    this.f32558n = f();
                                                                                    g();
                                                                                    break;
                                                                            }
                                                                        } else {
                                                                            this.f32557m.b();
                                                                            break;
                                                                        }
                                                                    }
                                                                    break;
                                                            }
                                                        } else {
                                                            h(3);
                                                        }
                                                    }
                                                } else if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a1116 = this.f32557m;
                                                                                    arrayList = c0338a1116.f32569b;
                                                                                    arrayList.add(c0338a1116.d());
                                                                                    c0338a1116.f32570c.setLength(0);
                                                                                    c0338a1116.f32568a.clear();
                                                                                    iMin = Math.min(c0338a1116.f32575h, c0338a1116.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i11 != 23) {
                                                if (i12 == 20) {
                                                    if (b11 == 32) {
                                                        h(2);
                                                    } else if (b11 != 41) {
                                                        switch (b11) {
                                                            case 37:
                                                                h(1);
                                                                this.f32561q = 2;
                                                                this.f32557m.f32575h = 2;
                                                                break;
                                                            case 38:
                                                                h(1);
                                                                this.f32561q = 3;
                                                                this.f32557m.f32575h = 3;
                                                                break;
                                                            case 39:
                                                                h(1);
                                                                this.f32561q = 4;
                                                                this.f32557m.f32575h = 4;
                                                                break;
                                                            default:
                                                                i13 = this.f32560p;
                                                                if (i13 != 0) {
                                                                    if (b11 != 33) {
                                                                        switch (b11) {
                                                                            case 44:
                                                                                this.f32558n = Collections.EMPTY_LIST;
                                                                                if (i13 != 1) {
                                                                                    g();
                                                                                } else {
                                                                                    g();
                                                                                }
                                                                                break;
                                                                            case 45:
                                                                                if (i13 == 1) {
                                                                                    C0338a c0338a1117 = this.f32557m;
                                                                                    arrayList = c0338a1117.f32569b;
                                                                                    arrayList.add(c0338a1117.d());
                                                                                    c0338a1117.f32570c.setLength(0);
                                                                                    c0338a1117.f32568a.clear();
                                                                                    iMin = Math.min(c0338a1117.f32575h, c0338a1117.f32571d);
                                                                                    while (arrayList.size() >= iMin) {
                                                                                        arrayList.remove(0);
                                                                                    }
                                                                                }
                                                                                break;
                                                                            case 46:
                                                                                g();
                                                                                break;
                                                                            case 47:
                                                                                this.f32558n = f();
                                                                                g();
                                                                                break;
                                                                        }
                                                                    } else {
                                                                        this.f32557m.b();
                                                                        break;
                                                                    }
                                                                }
                                                                break;
                                                        }
                                                    } else {
                                                        h(3);
                                                    }
                                                }
                                            } else if (i12 == 20) {
                                                if (b11 == 32) {
                                                    h(2);
                                                } else if (b11 != 41) {
                                                    switch (b11) {
                                                        case 37:
                                                            h(1);
                                                            this.f32561q = 2;
                                                            this.f32557m.f32575h = 2;
                                                            break;
                                                        case 38:
                                                            h(1);
                                                            this.f32561q = 3;
                                                            this.f32557m.f32575h = 3;
                                                            break;
                                                        case 39:
                                                            h(1);
                                                            this.f32561q = 4;
                                                            this.f32557m.f32575h = 4;
                                                            break;
                                                        default:
                                                            i13 = this.f32560p;
                                                            if (i13 != 0) {
                                                                if (b11 != 33) {
                                                                    switch (b11) {
                                                                        case 44:
                                                                            this.f32558n = Collections.EMPTY_LIST;
                                                                            if (i13 != 1) {
                                                                                g();
                                                                            } else {
                                                                                g();
                                                                            }
                                                                            break;
                                                                        case 45:
                                                                            if (i13 == 1) {
                                                                                C0338a c0338a1118 = this.f32557m;
                                                                                arrayList = c0338a1118.f32569b;
                                                                                arrayList.add(c0338a1118.d());
                                                                                c0338a1118.f32570c.setLength(0);
                                                                                c0338a1118.f32568a.clear();
                                                                                iMin = Math.min(c0338a1118.f32575h, c0338a1118.f32571d);
                                                                                while (arrayList.size() >= iMin) {
                                                                                    arrayList.remove(0);
                                                                                }
                                                                            }
                                                                            break;
                                                                        case 46:
                                                                            g();
                                                                            break;
                                                                        case 47:
                                                                            this.f32558n = f();
                                                                            g();
                                                                            break;
                                                                    }
                                                                } else {
                                                                    this.f32557m.b();
                                                                    break;
                                                                }
                                                            }
                                                            break;
                                                    }
                                                } else {
                                                    h(3);
                                                }
                                            }
                                        }
                                    } else {
                                        C0338a c0338a20 = this.f32557m;
                                        iArr = B;
                                        c0338a20.a((char) iArr[(b10 & 127) - 32]);
                                        if ((b11 & 224) != 0) {
                                            this.f32557m.a((char) iArr[(b11 & 127) - 32]);
                                        }
                                    }
                                    z11 = true;
                                }
                            }
                        } else if (z12) {
                            g();
                            z11 = true;
                        }
                    }
                }
            }
        }
        if (z11) {
            int i17 = this.f32560p;
            if (i17 == 1 || i17 == 3) {
                this.f32558n = f();
                this.f32567x = this.f32622e;
            }
        }
    }

    @Override // s6.d, f5.d
    /* JADX INFO: renamed from: d */
    public final i dequeueOutputBuffer() throws f {
        i iVarPollFirst;
        i iVarDequeueOutputBuffer = super.dequeueOutputBuffer();
        if (iVarDequeueOutputBuffer != null) {
            return iVarDequeueOutputBuffer;
        }
        long j = this.f32555k;
        if (j == -9223372036854775807L) {
            return null;
        }
        long j10 = this.f32567x;
        if (j10 == -9223372036854775807L || this.f32622e - j10 < j || (iVarPollFirst = this.f32619b.pollFirst()) == null) {
            return null;
        }
        this.f32558n = Collections.EMPTY_LIST;
        this.f32567x = -9223372036854775807L;
        m mVarB = b();
        long j11 = this.f32622e;
        iVarPollFirst.f22724b = j11;
        iVarPollFirst.f32083d = mVarB;
        iVarPollFirst.f32084e = j11;
        return iVarPollFirst;
    }

    @Override // s6.d
    public final boolean e() {
        return this.f32558n != this.f32559o;
    }

    public final ArrayList f() {
        ArrayList<C0338a> arrayList = this.f32556l;
        int size = arrayList.size();
        ArrayList arrayList2 = new ArrayList(size);
        int iMin = 2;
        for (int i10 = 0; i10 < size; i10++) {
            r6.a aVarC = arrayList.get(i10).c(Integer.MIN_VALUE);
            arrayList2.add(aVarC);
            if (aVarC != null) {
                iMin = Math.min(iMin, aVarC.f32055i);
            }
        }
        ArrayList arrayList3 = new ArrayList(size);
        for (int i11 = 0; i11 < size; i11++) {
            r6.a aVarC2 = (r6.a) arrayList2.get(i11);
            if (aVarC2 != null) {
                if (aVarC2.f32055i != iMin) {
                    aVarC2 = arrayList.get(i11).c(iMin);
                    aVarC2.getClass();
                }
                arrayList3.add(aVarC2);
            }
        }
        return arrayList3;
    }

    @Override // s6.d, f5.d
    public final void flush() {
        super.flush();
        this.f32558n = null;
        this.f32559o = null;
        h(0);
        this.f32561q = 4;
        this.f32557m.f32575h = 4;
        g();
        this.f32562r = false;
        this.f32563s = false;
        this.f32564t = (byte) 0;
        this.u = (byte) 0;
        this.f32565v = 0;
        this.f32566w = true;
        this.f32567x = -9223372036854775807L;
    }

    public final void g() {
        C0338a c0338a = this.f32557m;
        c0338a.f32574g = this.f32560p;
        c0338a.f32568a.clear();
        c0338a.f32569b.clear();
        c0338a.f32570c.setLength(0);
        c0338a.f32571d = 15;
        c0338a.f32572e = 0;
        c0338a.f32573f = 0;
        ArrayList<C0338a> arrayList = this.f32556l;
        arrayList.clear();
        arrayList.add(this.f32557m);
    }

    @Override // f5.d
    public final String getName() {
        return "Cea608Decoder";
    }

    public final void h(int i10) {
        int i11 = this.f32560p;
        if (i11 == i10) {
            return;
        }
        this.f32560p = i10;
        if (i10 != 3) {
            g();
            if (i11 == 3 || i10 == 1 || i10 == 0) {
                this.f32558n = Collections.EMPTY_LIST;
                return;
            }
            return;
        }
        int i12 = 0;
        while (true) {
            ArrayList<C0338a> arrayList = this.f32556l;
            if (i12 >= arrayList.size()) {
                return;
            }
            arrayList.get(i12).f32574g = i10;
            i12++;
        }
    }

    @Override // s6.d, f5.d
    public final void release() {
    }
}
