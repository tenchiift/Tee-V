package q4;

import android.net.Uri;
import android.os.Handler;
import android.os.SystemClock;
import android.text.TextUtils;
import android.util.Log;
import android.util.SparseArray;
import c4.a0;
import c4.c0;
import c4.d0;
import com.google.android.exoplayer.MediaFormat;
import com.unity3d.services.core.device.MimeTypes;
import com.unity3d.services.core.di.ServiceProvider;
import java.io.IOException;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.LinkedList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class p implements d0, d0.a, a5.p.a {
    public r A;
    public r B;
    public a5.p C;
    public IOException D;
    public int E;
    public long F;
    public long G;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final d f31262a;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f31264c;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f31266e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final c4.f f31267f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final Handler f31268g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final a f31269h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public int f31270i;
    public boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public boolean f31271k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public int f31272l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public int f31273m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public e4.o f31274n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public MediaFormat[] f31275o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    public boolean[] f31276p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    public boolean[] f31277q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    public MediaFormat[] f31278r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    public int[] f31279s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    public int[] f31280t;
    public boolean[] u;

    /* JADX INFO: renamed from: v, reason: collision with root package name */
    public long f31281v;

    /* JADX INFO: renamed from: w, reason: collision with root package name */
    public long f31282w;

    /* JADX INFO: renamed from: y, reason: collision with root package name */
    public boolean f31284y;

    /* JADX INFO: renamed from: z, reason: collision with root package name */
    public e4.c f31285z;

    /* JADX INFO: renamed from: x, reason: collision with root package name */
    public long f31283x = Long.MIN_VALUE;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final LinkedList<e> f31263b = new LinkedList<>();

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final e4.e f31265d = new e4.e();

    public interface a extends e4.a {
    }

    public p(d dVar, c4.f fVar, int i10, Handler handler, a aVar, int i11) {
        this.f31262a = dVar;
        this.f31267f = fVar;
        this.f31264c = i10;
        this.f31268g = handler;
        this.f31269h = aVar;
        this.f31266e = i11;
    }

    @Override // c4.d0.a
    public final void a() throws IOException {
        IOException iOException;
        IOException iOException2 = this.D;
        if (iOException2 != null && this.E > 3) {
            throw iOException2;
        }
        if (this.f31285z == null && (iOException = this.f31262a.f31178t) != null) {
            throw iOException;
        }
    }

    @Override // c4.d0.a
    public final MediaFormat b(int i10) {
        a1.h.f(this.j);
        return this.f31275o[i10];
    }

    @Override // c4.d0.a
    public final void c(long j) {
        a1.h.f(this.j);
        a1.h.f(this.f31273m > 0);
        d dVar = this.f31262a;
        if (dVar.f31176r) {
            j = 0;
        }
        long j10 = f() ? this.f31283x : this.f31281v;
        this.f31281v = j;
        this.f31282w = j;
        if (j10 == j) {
            return;
        }
        this.f31282w = j;
        this.f31281v = j;
        Arrays.fill(this.f31277q, true);
        if (dVar.f31160a) {
            ((SparseArray) dVar.f31166g.f4584a).clear();
        }
        s(j);
    }

    public final void d() {
        int i10 = 0;
        while (true) {
            LinkedList<e> linkedList = this.f31263b;
            if (i10 >= linkedList.size()) {
                linkedList.clear();
                this.A = null;
                this.f31285z = null;
                this.D = null;
                this.E = 0;
                this.B = null;
                return;
            }
            linkedList.get(i10).a();
            i10++;
        }
    }

    public final e e() {
        e eVar;
        LinkedList<e> linkedList = this.f31263b;
        e first = linkedList.getFirst();
        loop0: while (true) {
            eVar = first;
            if (linkedList.size() <= 1) {
                break;
            }
            if (eVar.g()) {
                int i10 = 0;
                while (true) {
                    boolean[] zArr = this.u;
                    if (i10 >= zArr.length) {
                        break;
                    }
                    if (zArr[i10] && eVar.c(i10)) {
                        break loop0;
                    }
                    i10++;
                }
            }
            linkedList.removeFirst().a();
            first = linkedList.getFirst();
        }
        return eVar;
    }

    public final boolean f() {
        return this.f31283x != Long.MIN_VALUE;
    }

    @Override // c4.d0.a
    public final long g() {
        a1.h.f(this.j);
        a1.h.f(this.f31273m > 0);
        if (f()) {
            return this.f31283x;
        }
        if (this.f31284y) {
            return -3L;
        }
        LinkedList<e> linkedList = this.f31263b;
        long jB = linkedList.getLast().b();
        if (linkedList.size() > 1) {
            jB = Math.max(jB, linkedList.get(linkedList.size() - 2).b());
        }
        return jB == Long.MIN_VALUE ? this.f31281v : jB;
    }

    @Override // c4.d0.a
    public final int getTrackCount() {
        a1.h.f(this.j);
        return this.f31272l;
    }

    @Override // c4.d0.a
    public final long h(int i10) {
        boolean[] zArr = this.f31277q;
        if (!zArr[i10]) {
            return Long.MIN_VALUE;
        }
        zArr[i10] = false;
        return this.f31282w;
    }

    @Override // a5.p.a
    public final void i(a5.p.c cVar) {
        this.f31285z.e();
        Handler handler = this.f31268g;
        if (handler != null) {
            handler.post(new m());
        }
        if (this.f31273m > 0) {
            s(this.f31283x);
        } else {
            d();
            this.f31267f.b();
        }
    }

    /* JADX WARN: Code duplicated, block: B:55:0x0157  */
    /* JADX WARN: Code duplicated, block: B:57:0x015a  */
    /* JADX WARN: Code duplicated, block: B:59:0x016e  */
    /* JADX WARN: Code duplicated, block: B:60:0x0171  */
    /* JADX WARN: Code duplicated, block: B:63:0x0178  */
    /* JADX WARN: Code duplicated, block: B:64:0x0182  */
    /* JADX WARN: Code duplicated, block: B:66:0x0189  */
    /* JADX WARN: Code duplicated, block: B:67:0x018c  */
    /* JADX WARN: Code duplicated, block: B:70:0x0192  */
    /* JADX WARN: Code duplicated, block: B:71:0x0195  */
    /* JADX WARN: Code duplicated, block: B:74:0x019b  */
    /* JADX WARN: Code duplicated, block: B:75:0x019e  */
    /* JADX WARN: Code duplicated, block: B:79:0x0204  */
    @Override // c4.d0.a
    public final boolean j(long j) {
        boolean z10;
        String str;
        String str2;
        int i10;
        int i11;
        s[] sVarArr;
        s sVar;
        int i12;
        int i13;
        int i14;
        int i15;
        String str3;
        String str4;
        MediaFormat mediaFormat;
        char c10;
        d dVar = this.f31262a;
        ArrayList<d.b> arrayList = dVar.f31168i;
        f fVar = dVar.f31163d;
        if (this.j) {
            return true;
        }
        if (!dVar.f31174p) {
            dVar.f31174p = true;
            try {
                dVar.f31164e.a(fVar, dVar);
                dVar.d(0);
            } catch (IOException e10) {
                dVar.f31178t = e10;
            }
        }
        if (dVar.f31178t != null) {
            return false;
        }
        LinkedList<e> linkedList = this.f31263b;
        if (!linkedList.isEmpty()) {
            while (true) {
                e first = linkedList.getFirst();
                if (first.g()) {
                    a1.h.f(first.g());
                    int size = first.f31195d.size();
                    int i16 = -1;
                    char c11 = 0;
                    for (int i17 = 0; i17 < size; i17++) {
                        a1.h.f(first.g());
                        String str5 = first.f31199h[i17].f9386b;
                        if (b5.i.d(str5).equals(MimeTypes.BASE_TYPE_VIDEO)) {
                            c10 = 3;
                        } else if (b5.i.d(str5).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                            c10 = 2;
                        } else {
                            c10 = b5.i.d(str5).equals("text") ? (char) 1 : (char) 0;
                        }
                        if (c10 > c11) {
                            i16 = i17;
                            c11 = c10;
                        } else if (c10 == c11 && i16 != -1) {
                            i16 = -1;
                        }
                    }
                    int size2 = arrayList.size();
                    boolean z11 = i16 != -1;
                    this.f31272l = size;
                    if (z11) {
                        this.f31272l = (size2 - 1) + size;
                    }
                    int i18 = this.f31272l;
                    this.f31275o = new MediaFormat[i18];
                    this.f31276p = new boolean[i18];
                    this.f31277q = new boolean[i18];
                    this.f31278r = new MediaFormat[i18];
                    this.f31279s = new int[i18];
                    this.f31280t = new int[i18];
                    this.u = new boolean[size];
                    long j10 = dVar.f31177s;
                    int i19 = 0;
                    int i20 = 0;
                    while (i19 < size) {
                        a1.h.f(first.g());
                        MediaFormat mediaFormat2 = first.f31199h[i19];
                        long j11 = j10;
                        String str6 = mediaFormat2.f9385a;
                        int i21 = size;
                        MediaFormat mediaFormat3 = new MediaFormat(str6, mediaFormat2.f9386b, mediaFormat2.f9387c, mediaFormat2.f9388d, j11, mediaFormat2.f9392h, mediaFormat2.f9393i, mediaFormat2.f9395l, mediaFormat2.f9396m, mediaFormat2.f9400q, mediaFormat2.f9401r, mediaFormat2.f9404v, mediaFormat2.f9405w, mediaFormat2.f9390f, mediaFormat2.f9391g, mediaFormat2.j, mediaFormat2.f9394k, mediaFormat2.f9402s, mediaFormat2.f9403t, mediaFormat2.u, mediaFormat2.f9398o, mediaFormat2.f9397n, mediaFormat2.f9399p);
                        String str7 = mediaFormat3.f9386b;
                        if (b5.i.d(str7).equals(MimeTypes.BASE_TYPE_AUDIO)) {
                            str2 = fVar.f31206f;
                        } else {
                            if ("application/eia-608".equals(str7)) {
                                str2 = fVar.f31207g;
                            } else {
                                str = null;
                            }
                            if (i19 == i16) {
                                i11 = 0;
                                while (i11 < size2) {
                                    this.f31280t[i20] = i19;
                                    this.f31279s[i20] = i11;
                                    sVarArr = arrayList.get(i11).f31184a;
                                    if (sVarArr.length == 1) {
                                        sVar = sVarArr[0];
                                    } else {
                                        sVar = null;
                                    }
                                    MediaFormat[] mediaFormatArr = this.f31275o;
                                    int i22 = i20 + 1;
                                    if (sVar == null) {
                                        mediaFormat = mediaFormat3.a();
                                    } else {
                                        e4.o oVar = sVar.f31292b;
                                        i12 = oVar.f22105d;
                                        if (i12 == -1) {
                                            i13 = -1;
                                        } else {
                                            i13 = i12;
                                        }
                                        i14 = oVar.f22106e;
                                        if (i14 == -1) {
                                            i15 = -1;
                                        } else {
                                            i15 = i14;
                                        }
                                        str3 = oVar.j;
                                        if (str3 == null) {
                                            str4 = str;
                                        } else {
                                            str4 = str3;
                                        }
                                        mediaFormat = new MediaFormat(oVar.f22102a, mediaFormat3.f9386b, oVar.f22104c, mediaFormat3.f9388d, mediaFormat3.f9389e, i13, i15, mediaFormat3.f9395l, mediaFormat3.f9396m, mediaFormat3.f9400q, mediaFormat3.f9401r, str4, mediaFormat3.f9405w, mediaFormat3.f9390f, mediaFormat3.f9391g, -1, -1, mediaFormat3.f9402s, mediaFormat3.f9403t, mediaFormat3.u, mediaFormat3.f9398o, mediaFormat3.f9397n, mediaFormat3.f9399p);
                                    }
                                    mediaFormatArr[i20] = mediaFormat;
                                    i11++;
                                    i20 = i22;
                                    size2 = size2;
                                }
                                i10 = size2;
                            } else {
                                i10 = size2;
                                this.f31280t[i20] = i19;
                                this.f31279s[i20] = -1;
                                this.f31275o[i20] = new MediaFormat(str6, mediaFormat3.f9386b, mediaFormat3.f9387c, mediaFormat3.f9388d, mediaFormat3.f9389e, mediaFormat3.f9392h, mediaFormat3.f9393i, mediaFormat3.f9395l, mediaFormat3.f9396m, mediaFormat3.f9400q, mediaFormat3.f9401r, str, mediaFormat3.f9405w, mediaFormat3.f9390f, mediaFormat3.f9391g, mediaFormat3.j, mediaFormat3.f9394k, mediaFormat3.f9402s, mediaFormat3.f9403t, mediaFormat3.u, mediaFormat3.f9398o, mediaFormat3.f9397n, mediaFormat3.f9399p);
                                i20++;
                            }
                            i19++;
                            size = i21;
                            j10 = j11;
                            size2 = i10;
                        }
                        str = str2;
                        if (i19 == i16) {
                            i11 = 0;
                            while (i11 < size2) {
                                this.f31280t[i20] = i19;
                                this.f31279s[i20] = i11;
                                sVarArr = arrayList.get(i11).f31184a;
                                if (sVarArr.length == 1) {
                                    sVar = sVarArr[0];
                                } else {
                                    sVar = null;
                                }
                                MediaFormat[] mediaFormatArr2 = this.f31275o;
                                int i23 = i20 + 1;
                                if (sVar == null) {
                                    mediaFormat = mediaFormat3.a();
                                } else {
                                    e4.o oVar2 = sVar.f31292b;
                                    i12 = oVar2.f22105d;
                                    if (i12 == -1) {
                                        i13 = -1;
                                    } else {
                                        i13 = i12;
                                    }
                                    i14 = oVar2.f22106e;
                                    if (i14 == -1) {
                                        i15 = -1;
                                    } else {
                                        i15 = i14;
                                    }
                                    str3 = oVar2.j;
                                    if (str3 == null) {
                                        str4 = str;
                                    } else {
                                        str4 = str3;
                                    }
                                    mediaFormat = new MediaFormat(oVar2.f22102a, mediaFormat3.f9386b, oVar2.f22104c, mediaFormat3.f9388d, mediaFormat3.f9389e, i13, i15, mediaFormat3.f9395l, mediaFormat3.f9396m, mediaFormat3.f9400q, mediaFormat3.f9401r, str4, mediaFormat3.f9405w, mediaFormat3.f9390f, mediaFormat3.f9391g, -1, -1, mediaFormat3.f9402s, mediaFormat3.f9403t, mediaFormat3.u, mediaFormat3.f9398o, mediaFormat3.f9397n, mediaFormat3.f9399p);
                                }
                                mediaFormatArr2[i20] = mediaFormat;
                                i11++;
                                i20 = i23;
                                size2 = size2;
                            }
                            i10 = size2;
                        } else {
                            i10 = size2;
                            this.f31280t[i20] = i19;
                            this.f31279s[i20] = -1;
                            this.f31275o[i20] = new MediaFormat(str6, mediaFormat3.f9386b, mediaFormat3.f9387c, mediaFormat3.f9388d, mediaFormat3.f9389e, mediaFormat3.f9392h, mediaFormat3.f9393i, mediaFormat3.f9395l, mediaFormat3.f9396m, mediaFormat3.f9400q, mediaFormat3.f9401r, str, mediaFormat3.f9405w, mediaFormat3.f9390f, mediaFormat3.f9391g, mediaFormat3.j, mediaFormat3.f9394k, mediaFormat3.f9402s, mediaFormat3.f9403t, mediaFormat3.u, mediaFormat3.f9398o, mediaFormat3.f9397n, mediaFormat3.f9399p);
                            i20++;
                        }
                        i19++;
                        size = i21;
                        j10 = j11;
                        size2 = i10;
                    }
                    this.j = true;
                    k();
                    return true;
                }
                z10 = false;
                if (linkedList.size() <= 1) {
                    break;
                }
                linkedList.removeFirst().a();
            }
        } else {
            z10 = false;
        }
        if (this.C == null) {
            this.C = new a5.p("Loader:HLS");
            this.f31267f.a(this.f31264c, this);
            this.f31271k = true;
        }
        if (!this.C.f395c) {
            this.f31283x = j;
            this.f31281v = j;
        }
        k();
        return z10;
    }

    /* JADX WARN: Code duplicated, block: B:100:0x0163  */
    /* JADX WARN: Code duplicated, block: B:101:0x0169  */
    /* JADX WARN: Code duplicated, block: B:103:0x0175 A[EDGE_INSN: B:103:0x0175->B:117:0x01e2 BREAK  A[LOOP:2: B:112:0x01cb->B:116:0x01df]] */
    /* JADX WARN: Code duplicated, block: B:104:0x0178  */
    /* JADX WARN: Code duplicated, block: B:107:0x0183 A[LOOP:1: B:105:0x017d->B:107:0x0183, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:110:0x01bd  */
    /* JADX WARN: Code duplicated, block: B:111:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:113:0x01cd  */
    /* JADX WARN: Code duplicated, block: B:116:0x01df A[LOOP:2: B:112:0x01cb->B:116:0x01df, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:118:0x01e4  */
    /* JADX WARN: Code duplicated, block: B:120:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:122:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:124:0x0200  */
    /* JADX WARN: Code duplicated, block: B:127:0x020a A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:128:0x020c  */
    /* JADX WARN: Code duplicated, block: B:130:0x021a  */
    /* JADX WARN: Code duplicated, block: B:132:0x0223  */
    /* JADX WARN: Code duplicated, block: B:135:0x0230  */
    /* JADX WARN: Code duplicated, block: B:137:0x0234  */
    /* JADX WARN: Code duplicated, block: B:138:0x0239  */
    /* JADX WARN: Code duplicated, block: B:140:0x0253  */
    /* JADX WARN: Code duplicated, block: B:141:0x025d  */
    /* JADX WARN: Code duplicated, block: B:143:0x0271  */
    /* JADX WARN: Code duplicated, block: B:145:0x027f  */
    /* JADX WARN: Code duplicated, block: B:146:0x02ab  */
    /* JADX WARN: Code duplicated, block: B:148:0x02b5  */
    /* JADX WARN: Code duplicated, block: B:149:0x02bb  */
    /* JADX WARN: Code duplicated, block: B:152:0x02e0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:154:0x02e5  */
    /* JADX WARN: Code duplicated, block: B:156:0x02e9  */
    /* JADX WARN: Code duplicated, block: B:157:0x02f2  */
    /* JADX WARN: Code duplicated, block: B:159:0x02f7  */
    /* JADX WARN: Code duplicated, block: B:162:0x031b  */
    /* JADX WARN: Code duplicated, block: B:164:0x0333  */
    /* JADX WARN: Code duplicated, block: B:166:0x033d  */
    /* JADX WARN: Code duplicated, block: B:167:0x0350  */
    /* JADX WARN: Code duplicated, block: B:169:0x035a  */
    /* JADX WARN: Code duplicated, block: B:171:0x0362  */
    /* JADX WARN: Code duplicated, block: B:193:0x03cc  */
    /* JADX WARN: Code duplicated, block: B:194:0x03cf  */
    /* JADX WARN: Code duplicated, block: B:198:0x040a  */
    /* JADX WARN: Code duplicated, block: B:200:0x0419  */
    /* JADX WARN: Code duplicated, block: B:203:0x0420  */
    /* JADX WARN: Code duplicated, block: B:205:0x042a  */
    /* JADX WARN: Code duplicated, block: B:207:0x0433  */
    /* JADX WARN: Code duplicated, block: B:20:0x002d  */
    /* JADX WARN: Code duplicated, block: B:210:0x0441  */
    /* JADX WARN: Code duplicated, block: B:212:0x0447  */
    /* JADX WARN: Code duplicated, block: B:215:0x0463  */
    /* JADX WARN: Code duplicated, block: B:217:0x046e  */
    /* JADX WARN: Code duplicated, block: B:219:0x047c  */
    /* JADX WARN: Code duplicated, block: B:21:0x002f  */
    /* JADX WARN: Code duplicated, block: B:222:0x00c7 A[EDGE_INSN: B:222:0x00c7->B:60:0x00c7 BREAK  A[LOOP:0: B:52:0x00ab->B:59:0x00c3], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:227:0x0175 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:228:0x01dd A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:230:? A[RETURN, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:27:0x003b  */
    /* JADX WARN: Code duplicated, block: B:30:0x0049  */
    /* JADX WARN: Code duplicated, block: B:32:0x0060  */
    /* JADX WARN: Code duplicated, block: B:35:0x006d  */
    /* JADX WARN: Code duplicated, block: B:46:0x0090  */
    /* JADX WARN: Code duplicated, block: B:49:0x009a  */
    /* JADX WARN: Code duplicated, block: B:50:0x009e  */
    /* JADX WARN: Code duplicated, block: B:54:0x00b2  */
    /* JADX WARN: Code duplicated, block: B:62:0x00d8  */
    /* JADX WARN: Code duplicated, block: B:64:0x00df  */
    /* JADX WARN: Code duplicated, block: B:71:0x00ef  */
    /* JADX WARN: Code duplicated, block: B:72:0x00f1  */
    /* JADX WARN: Code duplicated, block: B:83:0x011e A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:85:0x0123  */
    /* JADX WARN: Code duplicated, block: B:88:0x012d  */
    /* JADX WARN: Code duplicated, block: B:90:0x0138  */
    /* JADX WARN: Code duplicated, block: B:92:0x0148 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:93:0x014a  */
    /* JADX WARN: Code duplicated, block: B:95:0x0151  */
    /* JADX WARN: Code duplicated, block: B:96:0x0157  */
    /* JADX WARN: Code duplicated, block: B:98:0x015f  */
    public final void k() {
        long j;
        long j10;
        boolean z10;
        boolean z11;
        c4.f fVar;
        d dVar;
        a5.l lVar;
        r rVar;
        long j11;
        boolean z12;
        bb.a aVar;
        int iA;
        int i10;
        long[] jArr;
        long j12;
        int i11;
        long jA;
        long[] jArr2;
        int iB;
        int i12;
        long j13;
        boolean z13;
        g[] gVarArr;
        g gVar;
        e4.e eVar;
        int i13;
        List<g.a> list;
        c4.f fVar2;
        String str;
        a5.l lVar2;
        int size;
        int iBinarySearch;
        int iMax;
        int iBinarySearch2;
        int i14;
        int i15;
        g.a aVar2;
        String str2;
        int i16;
        a5.l lVar3;
        long j14;
        e4.o oVar;
        String lastPathSegment;
        e4.o oVar2;
        n4.m mVarN;
        e eVar2;
        long j15;
        e4.e eVar3;
        e eVar4;
        Uri uriO;
        int i17;
        int i18;
        int i19;
        List<g.a> list2;
        int i20;
        double d10;
        double d11;
        int size2;
        int size3;
        boolean z14;
        e4.c cVar;
        c4.f fVar3;
        boolean z15;
        Handler handler;
        long j16;
        int i21;
        int i22;
        e4.o oVar3;
        e eVar5;
        LinkedList<e> linkedList;
        long j17;
        int i23;
        int i24;
        e4.o oVar4;
        long j18;
        long j19;
        long j20;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        if (!f()) {
            if (this.f31284y || (this.j && this.f31273m == 0)) {
                j = -1;
            } else {
                r rVar2 = this.A;
                if (rVar2 == null) {
                    rVar2 = this.B;
                }
                j10 = rVar2.f22124h;
            }
            if (this.D != null) {
                z10 = true;
            } else {
                z10 = false;
            }
            if (!this.C.f395c || z10) {
                z11 = true;
            } else {
                z11 = false;
            }
            long j21 = this.f31281v;
            fVar = this.f31267f;
            boolean zD = fVar.d(j21, j, this, z11);
            if (z10) {
                if (jElapsedRealtime - this.F >= Math.min((((long) this.E) - 1) * 1000, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT)) {
                    this.D = null;
                    this.C.c(this.f31285z, this);
                }
            } else if (!this.C.f395c && zD && (!this.j || this.f31273m != 0)) {
                dVar = this.f31262a;
                lVar = dVar.f31161b;
                rVar = this.B;
                j11 = this.f31283x;
                if (j11 == Long.MIN_VALUE) {
                    j11 = this.f31281v;
                }
                z12 = dVar.f31160a;
                aVar = dVar.f31166g;
                if (rVar == null) {
                    iA = -1;
                } else {
                    iA = dVar.a(rVar.f22033c);
                }
                long jElapsedRealtime2 = SystemClock.elapsedRealtime();
                i10 = 0;
                while (true) {
                    jArr = dVar.f31172n;
                    j12 = 0;
                    if (i10 < jArr.length) {
                        break;
                    }
                    j20 = jArr[i10];
                    if (j20 == 0 && jElapsedRealtime2 - j20 > 60000) {
                        jArr[i10] = 0;
                    }
                    i10++;
                }
                i11 = iA;
                jA = dVar.f31165f.a();
                jArr2 = dVar.f31172n;
                iB = dVar.f31173o;
                if (jArr2[iB] != 0) {
                    if (rVar != null && jA != -1) {
                        iB = dVar.b(jA);
                        i12 = dVar.f31173o;
                        if (iB == i12) {
                            iB = i12;
                        } else {
                            j13 = j11;
                            long j22 = (rVar.f31289n - (rVar.f22124h - rVar.f22123g)) - j13;
                            if (dVar.f31172n[i12] == 0 && ((iB <= i12 || j22 >= 20000000) && (iB >= i12 || j22 <= 5000000))) {
                                iB = i12;
                            }
                        }
                    }
                    if (rVar != null || i11 == iB) {
                        z13 = false;
                    } else {
                        z13 = true;
                    }
                    gVarArr = dVar.f31170l;
                    gVar = gVarArr[iB];
                    eVar = this.f31265d;
                    if (gVar == null) {
                        eVar.f22043b = dVar.c(iB);
                        fVar2 = fVar;
                    } else {
                        i13 = gVar.f31208c;
                        list = gVar.f31210e;
                        fVar2 = fVar;
                        str = gVar.f31222a;
                        dVar.f31173o = iB;
                        if (dVar.f31176r) {
                            lVar2 = lVar;
                            if (rVar == null) {
                                Long lValueOf = Long.valueOf(j13);
                                int i25 = b5.r.f4539a;
                                iBinarySearch2 = Collections.binarySearch(list, lValueOf);
                                if (iBinarySearch2 < 0) {
                                    iBinarySearch2 = -(iBinarySearch2 + 2);
                                }
                                iMax = Math.max(0, iBinarySearch2);
                            } else if (z13) {
                                Long lValueOf2 = Long.valueOf(rVar.f22123g);
                                int i26 = b5.r.f4539a;
                                iBinarySearch = Collections.binarySearch(list, lValueOf2);
                                if (iBinarySearch < 0) {
                                    iBinarySearch = -(iBinarySearch + 2);
                                }
                                iMax = Math.max(0, iBinarySearch);
                            } else {
                                size = rVar.f22125i + 1;
                            }
                            size = iMax + i13;
                        } else if (rVar == null) {
                            if (list.size() > 3) {
                                size3 = list.size() - 3;
                            } else {
                                size3 = 0;
                            }
                            i14 = size3 + i13;
                            lVar2 = lVar;
                            i15 = i14 - i13;
                            if (i15 >= list.size()) {
                                aVar2 = list.get(i15);
                                String str3 = aVar2.f31213a;
                                str2 = aVar2.f31219g;
                                i16 = aVar2.f31215c;
                                Uri uriO2 = a4.c.o(str, str3);
                                if (aVar2.f31217e) {
                                    uriO = a4.c.o(str, aVar2.f31218f);
                                    if (uriO.equals(dVar.u)) {
                                        lVar3 = lVar2;
                                        if (!b5.r.a(str2, dVar.f31180w)) {
                                            dVar.e(uriO, str2, dVar.f31179v);
                                        }
                                    } else {
                                        eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                                    }
                                } else {
                                    lVar3 = lVar2;
                                    dVar.u = null;
                                    dVar.f31179v = null;
                                    dVar.f31180w = null;
                                    dVar.f31181x = null;
                                }
                                long j23 = aVar2.f31220h;
                                a5.g gVar2 = new a5.g(uriO2, j23, j23, aVar2.f31221i, null, 0);
                                if (dVar.f31176r) {
                                    if (rVar != null) {
                                        long j24 = rVar.f31289n;
                                        if (z13) {
                                            j12 = rVar.f22124h - rVar.f22123g;
                                        }
                                        j12 = j24 - j12;
                                    }
                                    j14 = j12;
                                } else {
                                    j14 = aVar2.f31216d;
                                }
                                long j25 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                                oVar = dVar.f31169k[dVar.f31173o].f31292b;
                                lastPathSegment = uriO2.getLastPathSegment();
                                if (lastPathSegment.endsWith(".aac")) {
                                    j15 = j14;
                                    oVar2 = oVar;
                                    eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                                } else {
                                    oVar2 = oVar;
                                    if (lastPathSegment.endsWith(".mp3")) {
                                        if (!lastPathSegment.endsWith(".webvtt") || lastPathSegment.endsWith(".vtt")) {
                                            oVar2 = oVar2;
                                            mVarN = aVar.n(i16, j14, z12);
                                            if (mVarN == null) {
                                                eVar3 = eVar;
                                            } else {
                                                j15 = j14;
                                                eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                            }
                                        } else {
                                            if (rVar != null && rVar.j == i16 && oVar2.equals(rVar.f22033c)) {
                                                oVar2 = oVar2;
                                                eVar4 = rVar.f31286k;
                                                j15 = j14;
                                            } else {
                                                n4.m mVarN2 = aVar.n(i16, j14, z12);
                                                if (mVarN2 == null) {
                                                    eVar3 = eVar;
                                                } else {
                                                    String str4 = oVar2.f22110i;
                                                    int i27 = 16;
                                                    if (!TextUtils.isEmpty(str4)) {
                                                        i27 = b5.i.c(str4) != "audio/mp4a-latm" ? 18 : 16;
                                                        if (b5.i.e(str4) != MimeTypes.VIDEO_H264) {
                                                            i27 |= 4;
                                                        }
                                                    }
                                                    n4.n nVar = new n4.n(mVarN2, i27);
                                                    d.b bVar = dVar.f31168i.get(dVar.j);
                                                    oVar2 = oVar2;
                                                    j15 = j14;
                                                    eVar2 = new e(oVar2, j15, nVar, z13, bVar.f31186c, bVar.f31187d);
                                                }
                                            }
                                            eVar3 = eVar;
                                            eVar3.f22043b = new r(lVar3, gVar2, oVar2, j15, j25, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                                        }
                                        z14 = eVar3.f22044c;
                                        cVar = eVar3.f22043b;
                                        eVar3.f22042a = 0;
                                        eVar3.f22043b = null;
                                        eVar3.f22044c = false;
                                        if (z14) {
                                            this.f31284y = true;
                                            fVar2.d(this.f31281v, -1L, this, false);
                                            return;
                                        }
                                        fVar3 = fVar2;
                                        if (cVar == null) {
                                            return;
                                        }
                                        this.G = jElapsedRealtime;
                                        this.f31285z = cVar;
                                        z15 = cVar instanceof r;
                                        handler = this.f31268g;
                                        if (z15) {
                                            r rVar3 = (r) cVar;
                                            if (f()) {
                                                this.f31283x = Long.MIN_VALUE;
                                            }
                                            eVar5 = rVar3.f31286k;
                                            linkedList = this.f31263b;
                                            if (linkedList.isEmpty() || linkedList.getLast() != eVar5) {
                                                eVar5.f31200i = fVar3.f4768a;
                                                eVar5.f31194c.f(eVar5);
                                                linkedList.addLast(eVar5);
                                            }
                                            j17 = rVar3.f22034d.f350d;
                                            i23 = rVar3.f22031a;
                                            i24 = rVar3.f22032b;
                                            oVar4 = rVar3.f22033c;
                                            j18 = rVar3.f22123g;
                                            j19 = rVar3.f22124h;
                                            if (handler != null) {
                                                handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                            }
                                            this.A = rVar3;
                                        } else {
                                            j16 = cVar.f22034d.f350d;
                                            i21 = cVar.f22031a;
                                            i22 = cVar.f22032b;
                                            oVar3 = cVar.f22033c;
                                            if (handler != null) {
                                                handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                            }
                                        }
                                        this.C.c(this.f31285z, this);
                                    }
                                    j15 = j14;
                                    eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                                }
                                eVar4 = eVar2;
                                eVar3 = eVar;
                                eVar3.f22043b = new r(lVar3, gVar2, oVar2, j15, j25, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                                z14 = eVar3.f22044c;
                                cVar = eVar3.f22043b;
                                eVar3.f22042a = 0;
                                eVar3.f22043b = null;
                                eVar3.f22044c = false;
                                if (z14) {
                                    this.f31284y = true;
                                    fVar2.d(this.f31281v, -1L, this, false);
                                    return;
                                }
                                fVar3 = fVar2;
                                if (cVar == null) {
                                    return;
                                }
                                this.G = jElapsedRealtime;
                                this.f31285z = cVar;
                                z15 = cVar instanceof r;
                                handler = this.f31268g;
                                if (z15) {
                                    r rVar4 = (r) cVar;
                                    if (f()) {
                                        this.f31283x = Long.MIN_VALUE;
                                    }
                                    eVar5 = rVar4.f31286k;
                                    linkedList = this.f31263b;
                                    if (linkedList.isEmpty()) {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    } else {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    }
                                    j17 = rVar4.f22034d.f350d;
                                    i23 = rVar4.f22031a;
                                    i24 = rVar4.f22032b;
                                    oVar4 = rVar4.f22033c;
                                    j18 = rVar4.f22123g;
                                    j19 = rVar4.f22124h;
                                    if (handler != null) {
                                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                    }
                                    this.A = rVar4;
                                } else {
                                    j16 = cVar.f22034d.f350d;
                                    i21 = cVar.f22031a;
                                    i22 = cVar.f22032b;
                                    oVar3 = cVar.f22033c;
                                    if (handler != null) {
                                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                    }
                                }
                                this.C.c(this.f31285z, this);
                            }
                            if (gVar.f31211f) {
                                i17 = dVar.f31173o;
                                if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                                    eVar.f22043b = dVar.c(dVar.f31173o);
                                }
                            } else {
                                eVar.f22044c = true;
                            }
                        } else {
                            i18 = rVar.f22125i;
                            if (i11 == iB) {
                                g gVar3 = gVarArr[i11];
                                lVar2 = lVar;
                                i19 = gVar3.f31208c;
                                if (i18 < i19) {
                                    size = i13 - 1;
                                    break;
                                }
                                i20 = i18 - i19;
                                d10 = 0.0d;
                                for (list2 = gVar3.f31210e; i20 < list2.size(); list2 = list2) {
                                    d10 += list2.get(i20).f31214b;
                                    i20++;
                                }
                                long jElapsedRealtime3 = SystemClock.elapsedRealtime();
                                long[] jArr3 = dVar.f31171m;
                                d11 = ((((jElapsedRealtime3 - jArr3[i11]) / 1000.0d) + d10) + 2.0d) - ((jElapsedRealtime3 - jArr3[iB]) / 1000.0d);
                                if (d11 < 0.0d) {
                                    size2 = list.size() - 1;
                                    while (true) {
                                        if (size2 >= 0) {
                                            size = i13 - 1;
                                            break;
                                        }
                                        d11 -= list.get(size2).f31214b;
                                        if (d11 < 0.0d) {
                                            size = size2 + i13;
                                            break;
                                        }
                                        size2--;
                                    }
                                } else {
                                    size = list.size() + i13 + 1;
                                }
                            } else {
                                size = i18 + 1;
                                lVar2 = lVar;
                            }
                            if (size < i13) {
                                dVar.f31178t = new c4.a();
                            }
                        }
                        i14 = size;
                        i15 = i14 - i13;
                        if (i15 >= list.size()) {
                            aVar2 = list.get(i15);
                            String str5 = aVar2.f31213a;
                            str2 = aVar2.f31219g;
                            i16 = aVar2.f31215c;
                            Uri uriO3 = a4.c.o(str, str5);
                            if (aVar2.f31217e) {
                                uriO = a4.c.o(str, aVar2.f31218f);
                                if (uriO.equals(dVar.u)) {
                                    eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                                } else {
                                    lVar3 = lVar2;
                                    if (!b5.r.a(str2, dVar.f31180w)) {
                                        dVar.e(uriO, str2, dVar.f31179v);
                                    }
                                }
                            } else {
                                lVar3 = lVar2;
                                dVar.u = null;
                                dVar.f31179v = null;
                                dVar.f31180w = null;
                                dVar.f31181x = null;
                            }
                            long j26 = aVar2.f31220h;
                            a5.g gVar4 = new a5.g(uriO3, j26, j26, aVar2.f31221i, null, 0);
                            if (dVar.f31176r) {
                                if (rVar != null) {
                                    long j27 = rVar.f31289n;
                                    if (z13) {
                                        j12 = rVar.f22124h - rVar.f22123g;
                                    }
                                    j12 = j27 - j12;
                                }
                                j14 = j12;
                            } else {
                                j14 = aVar2.f31216d;
                            }
                            long j28 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                            oVar = dVar.f31169k[dVar.f31173o].f31292b;
                            lastPathSegment = uriO3.getLastPathSegment();
                            if (lastPathSegment.endsWith(".aac")) {
                                j15 = j14;
                                oVar2 = oVar;
                                eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                            } else {
                                oVar2 = oVar;
                                if (lastPathSegment.endsWith(".mp3")) {
                                    if (lastPathSegment.endsWith(".webvtt")) {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    } else {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    }
                                    z14 = eVar3.f22044c;
                                    cVar = eVar3.f22043b;
                                    eVar3.f22042a = 0;
                                    eVar3.f22043b = null;
                                    eVar3.f22044c = false;
                                    if (z14) {
                                        this.f31284y = true;
                                        fVar2.d(this.f31281v, -1L, this, false);
                                        return;
                                    }
                                    fVar3 = fVar2;
                                    if (cVar == null) {
                                        return;
                                    }
                                    this.G = jElapsedRealtime;
                                    this.f31285z = cVar;
                                    z15 = cVar instanceof r;
                                    handler = this.f31268g;
                                    if (z15) {
                                        r rVar5 = (r) cVar;
                                        if (f()) {
                                            this.f31283x = Long.MIN_VALUE;
                                        }
                                        eVar5 = rVar5.f31286k;
                                        linkedList = this.f31263b;
                                        if (linkedList.isEmpty()) {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        } else {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        }
                                        j17 = rVar5.f22034d.f350d;
                                        i23 = rVar5.f22031a;
                                        i24 = rVar5.f22032b;
                                        oVar4 = rVar5.f22033c;
                                        j18 = rVar5.f22123g;
                                        j19 = rVar5.f22124h;
                                        if (handler != null) {
                                            handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                        }
                                        this.A = rVar5;
                                    } else {
                                        j16 = cVar.f22034d.f350d;
                                        i21 = cVar.f22031a;
                                        i22 = cVar.f22032b;
                                        oVar3 = cVar.f22033c;
                                        if (handler != null) {
                                            handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                        }
                                    }
                                    this.C.c(this.f31285z, this);
                                }
                                j15 = j14;
                                eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                            }
                            eVar4 = eVar2;
                            eVar3 = eVar;
                            eVar3.f22043b = new r(lVar3, gVar4, oVar2, j15, j28, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                            z14 = eVar3.f22044c;
                            cVar = eVar3.f22043b;
                            eVar3.f22042a = 0;
                            eVar3.f22043b = null;
                            eVar3.f22044c = false;
                            if (z14) {
                                this.f31284y = true;
                                fVar2.d(this.f31281v, -1L, this, false);
                                return;
                            }
                            fVar3 = fVar2;
                            if (cVar == null) {
                                return;
                            }
                            this.G = jElapsedRealtime;
                            this.f31285z = cVar;
                            z15 = cVar instanceof r;
                            handler = this.f31268g;
                            if (z15) {
                                r rVar6 = (r) cVar;
                                if (f()) {
                                    this.f31283x = Long.MIN_VALUE;
                                }
                                eVar5 = rVar6.f31286k;
                                linkedList = this.f31263b;
                                if (linkedList.isEmpty()) {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                } else {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                }
                                j17 = rVar6.f22034d.f350d;
                                i23 = rVar6.f22031a;
                                i24 = rVar6.f22032b;
                                oVar4 = rVar6.f22033c;
                                j18 = rVar6.f22123g;
                                j19 = rVar6.f22124h;
                                if (handler != null) {
                                    handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                }
                                this.A = rVar6;
                            } else {
                                j16 = cVar.f22034d.f350d;
                                i21 = cVar.f22031a;
                                i22 = cVar.f22032b;
                                oVar3 = cVar.f22033c;
                                if (handler != null) {
                                    handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                }
                            }
                            this.C.c(this.f31285z, this);
                        }
                        if (gVar.f31211f) {
                            eVar.f22044c = true;
                        } else {
                            i17 = dVar.f31173o;
                            if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                                eVar.f22043b = dVar.c(dVar.f31173o);
                            }
                        }
                    }
                    eVar3 = eVar;
                    z14 = eVar3.f22044c;
                    cVar = eVar3.f22043b;
                    eVar3.f22042a = 0;
                    eVar3.f22043b = null;
                    eVar3.f22044c = false;
                    if (z14) {
                        this.f31284y = true;
                        fVar2.d(this.f31281v, -1L, this, false);
                        return;
                    }
                    fVar3 = fVar2;
                    if (cVar == null) {
                        return;
                    }
                    this.G = jElapsedRealtime;
                    this.f31285z = cVar;
                    z15 = cVar instanceof r;
                    handler = this.f31268g;
                    if (z15) {
                        r rVar7 = (r) cVar;
                        if (f()) {
                            this.f31283x = Long.MIN_VALUE;
                        }
                        eVar5 = rVar7.f31286k;
                        linkedList = this.f31263b;
                        if (linkedList.isEmpty()) {
                            eVar5.f31200i = fVar3.f4768a;
                            eVar5.f31194c.f(eVar5);
                            linkedList.addLast(eVar5);
                        } else {
                            eVar5.f31200i = fVar3.f4768a;
                            eVar5.f31194c.f(eVar5);
                            linkedList.addLast(eVar5);
                        }
                        j17 = rVar7.f22034d.f350d;
                        i23 = rVar7.f22031a;
                        i24 = rVar7.f22032b;
                        oVar4 = rVar7.f22033c;
                        j18 = rVar7.f22123g;
                        j19 = rVar7.f22124h;
                        if (handler != null) {
                            handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                        }
                        this.A = rVar7;
                    } else {
                        j16 = cVar.f22034d.f350d;
                        i21 = cVar.f22031a;
                        i22 = cVar.f22032b;
                        oVar3 = cVar.f22033c;
                        if (handler != null) {
                            handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                        }
                    }
                    this.C.c(this.f31285z, this);
                }
                iB = dVar.b(jA);
                j13 = j11;
                if (rVar != null) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                gVarArr = dVar.f31170l;
                gVar = gVarArr[iB];
                eVar = this.f31265d;
                if (gVar == null) {
                    eVar.f22043b = dVar.c(iB);
                    fVar2 = fVar;
                } else {
                    i13 = gVar.f31208c;
                    list = gVar.f31210e;
                    fVar2 = fVar;
                    str = gVar.f31222a;
                    dVar.f31173o = iB;
                    if (dVar.f31176r) {
                        lVar2 = lVar;
                        if (rVar == null) {
                            Long lValueOf3 = Long.valueOf(j13);
                            int i28 = b5.r.f4539a;
                            iBinarySearch2 = Collections.binarySearch(list, lValueOf3);
                            if (iBinarySearch2 < 0) {
                                iBinarySearch2 = -(iBinarySearch2 + 2);
                            }
                            iMax = Math.max(0, iBinarySearch2);
                        } else if (z13) {
                            Long lValueOf4 = Long.valueOf(rVar.f22123g);
                            int i29 = b5.r.f4539a;
                            iBinarySearch = Collections.binarySearch(list, lValueOf4);
                            if (iBinarySearch < 0) {
                                iBinarySearch = -(iBinarySearch + 2);
                            }
                            iMax = Math.max(0, iBinarySearch);
                        } else {
                            size = rVar.f22125i + 1;
                        }
                        size = iMax + i13;
                    } else if (rVar == null) {
                        if (list.size() > 3) {
                            size3 = list.size() - 3;
                        } else {
                            size3 = 0;
                        }
                        i14 = size3 + i13;
                        lVar2 = lVar;
                        i15 = i14 - i13;
                        if (i15 >= list.size()) {
                            aVar2 = list.get(i15);
                            String str6 = aVar2.f31213a;
                            str2 = aVar2.f31219g;
                            i16 = aVar2.f31215c;
                            Uri uriO4 = a4.c.o(str, str6);
                            if (aVar2.f31217e) {
                                uriO = a4.c.o(str, aVar2.f31218f);
                                if (uriO.equals(dVar.u)) {
                                    eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                                } else {
                                    lVar3 = lVar2;
                                    if (!b5.r.a(str2, dVar.f31180w)) {
                                        dVar.e(uriO, str2, dVar.f31179v);
                                    }
                                }
                            } else {
                                lVar3 = lVar2;
                                dVar.u = null;
                                dVar.f31179v = null;
                                dVar.f31180w = null;
                                dVar.f31181x = null;
                            }
                            long j29 = aVar2.f31220h;
                            a5.g gVar5 = new a5.g(uriO4, j29, j29, aVar2.f31221i, null, 0);
                            if (dVar.f31176r) {
                                if (rVar != null) {
                                    long j210 = rVar.f31289n;
                                    if (z13) {
                                        j12 = rVar.f22124h - rVar.f22123g;
                                    }
                                    j12 = j210 - j12;
                                }
                                j14 = j12;
                            } else {
                                j14 = aVar2.f31216d;
                            }
                            long j211 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                            oVar = dVar.f31169k[dVar.f31173o].f31292b;
                            lastPathSegment = uriO4.getLastPathSegment();
                            if (lastPathSegment.endsWith(".aac")) {
                                j15 = j14;
                                oVar2 = oVar;
                                eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                            } else {
                                oVar2 = oVar;
                                if (lastPathSegment.endsWith(".mp3")) {
                                    if (lastPathSegment.endsWith(".webvtt")) {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    } else {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    }
                                    z14 = eVar3.f22044c;
                                    cVar = eVar3.f22043b;
                                    eVar3.f22042a = 0;
                                    eVar3.f22043b = null;
                                    eVar3.f22044c = false;
                                    if (z14) {
                                        this.f31284y = true;
                                        fVar2.d(this.f31281v, -1L, this, false);
                                        return;
                                    }
                                    fVar3 = fVar2;
                                    if (cVar == null) {
                                        return;
                                    }
                                    this.G = jElapsedRealtime;
                                    this.f31285z = cVar;
                                    z15 = cVar instanceof r;
                                    handler = this.f31268g;
                                    if (z15) {
                                        r rVar8 = (r) cVar;
                                        if (f()) {
                                            this.f31283x = Long.MIN_VALUE;
                                        }
                                        eVar5 = rVar8.f31286k;
                                        linkedList = this.f31263b;
                                        if (linkedList.isEmpty()) {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        } else {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        }
                                        j17 = rVar8.f22034d.f350d;
                                        i23 = rVar8.f22031a;
                                        i24 = rVar8.f22032b;
                                        oVar4 = rVar8.f22033c;
                                        j18 = rVar8.f22123g;
                                        j19 = rVar8.f22124h;
                                        if (handler != null) {
                                            handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                        }
                                        this.A = rVar8;
                                    } else {
                                        j16 = cVar.f22034d.f350d;
                                        i21 = cVar.f22031a;
                                        i22 = cVar.f22032b;
                                        oVar3 = cVar.f22033c;
                                        if (handler != null) {
                                            handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                        }
                                    }
                                    this.C.c(this.f31285z, this);
                                }
                                j15 = j14;
                                eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                            }
                            eVar4 = eVar2;
                            eVar3 = eVar;
                            eVar3.f22043b = new r(lVar3, gVar5, oVar2, j15, j211, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                            z14 = eVar3.f22044c;
                            cVar = eVar3.f22043b;
                            eVar3.f22042a = 0;
                            eVar3.f22043b = null;
                            eVar3.f22044c = false;
                            if (z14) {
                                this.f31284y = true;
                                fVar2.d(this.f31281v, -1L, this, false);
                                return;
                            }
                            fVar3 = fVar2;
                            if (cVar == null) {
                                return;
                            }
                            this.G = jElapsedRealtime;
                            this.f31285z = cVar;
                            z15 = cVar instanceof r;
                            handler = this.f31268g;
                            if (z15) {
                                r rVar9 = (r) cVar;
                                if (f()) {
                                    this.f31283x = Long.MIN_VALUE;
                                }
                                eVar5 = rVar9.f31286k;
                                linkedList = this.f31263b;
                                if (linkedList.isEmpty()) {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                } else {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                }
                                j17 = rVar9.f22034d.f350d;
                                i23 = rVar9.f22031a;
                                i24 = rVar9.f22032b;
                                oVar4 = rVar9.f22033c;
                                j18 = rVar9.f22123g;
                                j19 = rVar9.f22124h;
                                if (handler != null) {
                                    handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                }
                                this.A = rVar9;
                            } else {
                                j16 = cVar.f22034d.f350d;
                                i21 = cVar.f22031a;
                                i22 = cVar.f22032b;
                                oVar3 = cVar.f22033c;
                                if (handler != null) {
                                    handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                }
                            }
                            this.C.c(this.f31285z, this);
                        }
                        if (gVar.f31211f) {
                            eVar.f22044c = true;
                        } else {
                            i17 = dVar.f31173o;
                            if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                                eVar.f22043b = dVar.c(dVar.f31173o);
                            }
                        }
                    } else {
                        i18 = rVar.f22125i;
                        if (i11 == iB) {
                            g gVar6 = gVarArr[i11];
                            lVar2 = lVar;
                            i19 = gVar6.f31208c;
                            if (i18 < i19) {
                                size = i13 - 1;
                                break;
                            }
                            i20 = i18 - i19;
                            d10 = 0.0d;
                            while (i20 < list2.size()) {
                                d10 += list2.get(i20).f31214b;
                                i20++;
                            }
                            long jElapsedRealtime4 = SystemClock.elapsedRealtime();
                            long[] jArr4 = dVar.f31171m;
                            d11 = ((((jElapsedRealtime4 - jArr4[i11]) / 1000.0d) + d10) + 2.0d) - ((jElapsedRealtime4 - jArr4[iB]) / 1000.0d);
                            if (d11 < 0.0d) {
                                size2 = list.size() - 1;
                                while (true) {
                                    if (size2 >= 0) {
                                        size = i13 - 1;
                                        break;
                                    }
                                    d11 -= list.get(size2).f31214b;
                                    if (d11 < 0.0d) {
                                        size = size2 + i13;
                                        break;
                                    }
                                    size2--;
                                }
                            } else {
                                size = list.size() + i13 + 1;
                            }
                        } else {
                            size = i18 + 1;
                            lVar2 = lVar;
                        }
                        if (size < i13) {
                            dVar.f31178t = new c4.a();
                        }
                    }
                    i14 = size;
                    i15 = i14 - i13;
                    if (i15 >= list.size()) {
                        aVar2 = list.get(i15);
                        String str7 = aVar2.f31213a;
                        str2 = aVar2.f31219g;
                        i16 = aVar2.f31215c;
                        Uri uriO5 = a4.c.o(str, str7);
                        if (aVar2.f31217e) {
                            uriO = a4.c.o(str, aVar2.f31218f);
                            if (uriO.equals(dVar.u)) {
                                eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                            } else {
                                lVar3 = lVar2;
                                if (!b5.r.a(str2, dVar.f31180w)) {
                                    dVar.e(uriO, str2, dVar.f31179v);
                                }
                            }
                        } else {
                            lVar3 = lVar2;
                            dVar.u = null;
                            dVar.f31179v = null;
                            dVar.f31180w = null;
                            dVar.f31181x = null;
                        }
                        long j212 = aVar2.f31220h;
                        a5.g gVar7 = new a5.g(uriO5, j212, j212, aVar2.f31221i, null, 0);
                        if (dVar.f31176r) {
                            if (rVar != null) {
                                long j213 = rVar.f31289n;
                                if (z13) {
                                    j12 = rVar.f22124h - rVar.f22123g;
                                }
                                j12 = j213 - j12;
                            }
                            j14 = j12;
                        } else {
                            j14 = aVar2.f31216d;
                        }
                        long j214 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                        oVar = dVar.f31169k[dVar.f31173o].f31292b;
                        lastPathSegment = uriO5.getLastPathSegment();
                        if (lastPathSegment.endsWith(".aac")) {
                            j15 = j14;
                            oVar2 = oVar;
                            eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                        } else {
                            oVar2 = oVar;
                            if (lastPathSegment.endsWith(".mp3")) {
                                if (lastPathSegment.endsWith(".webvtt")) {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                } else {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                }
                                z14 = eVar3.f22044c;
                                cVar = eVar3.f22043b;
                                eVar3.f22042a = 0;
                                eVar3.f22043b = null;
                                eVar3.f22044c = false;
                                if (z14) {
                                    this.f31284y = true;
                                    fVar2.d(this.f31281v, -1L, this, false);
                                    return;
                                }
                                fVar3 = fVar2;
                                if (cVar == null) {
                                    return;
                                }
                                this.G = jElapsedRealtime;
                                this.f31285z = cVar;
                                z15 = cVar instanceof r;
                                handler = this.f31268g;
                                if (z15) {
                                    r rVar10 = (r) cVar;
                                    if (f()) {
                                        this.f31283x = Long.MIN_VALUE;
                                    }
                                    eVar5 = rVar10.f31286k;
                                    linkedList = this.f31263b;
                                    if (linkedList.isEmpty()) {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    } else {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    }
                                    j17 = rVar10.f22034d.f350d;
                                    i23 = rVar10.f22031a;
                                    i24 = rVar10.f22032b;
                                    oVar4 = rVar10.f22033c;
                                    j18 = rVar10.f22123g;
                                    j19 = rVar10.f22124h;
                                    if (handler != null) {
                                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                    }
                                    this.A = rVar10;
                                } else {
                                    j16 = cVar.f22034d.f350d;
                                    i21 = cVar.f22031a;
                                    i22 = cVar.f22032b;
                                    oVar3 = cVar.f22033c;
                                    if (handler != null) {
                                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                    }
                                }
                                this.C.c(this.f31285z, this);
                            }
                            j15 = j14;
                            eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                        }
                        eVar4 = eVar2;
                        eVar3 = eVar;
                        eVar3.f22043b = new r(lVar3, gVar7, oVar2, j15, j214, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                        z14 = eVar3.f22044c;
                        cVar = eVar3.f22043b;
                        eVar3.f22042a = 0;
                        eVar3.f22043b = null;
                        eVar3.f22044c = false;
                        if (z14) {
                            this.f31284y = true;
                            fVar2.d(this.f31281v, -1L, this, false);
                            return;
                        }
                        fVar3 = fVar2;
                        if (cVar == null) {
                            return;
                        }
                        this.G = jElapsedRealtime;
                        this.f31285z = cVar;
                        z15 = cVar instanceof r;
                        handler = this.f31268g;
                        if (z15) {
                            r rVar11 = (r) cVar;
                            if (f()) {
                                this.f31283x = Long.MIN_VALUE;
                            }
                            eVar5 = rVar11.f31286k;
                            linkedList = this.f31263b;
                            if (linkedList.isEmpty()) {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            } else {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            }
                            j17 = rVar11.f22034d.f350d;
                            i23 = rVar11.f22031a;
                            i24 = rVar11.f22032b;
                            oVar4 = rVar11.f22033c;
                            j18 = rVar11.f22123g;
                            j19 = rVar11.f22124h;
                            if (handler != null) {
                                handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                            }
                            this.A = rVar11;
                        } else {
                            j16 = cVar.f22034d.f350d;
                            i21 = cVar.f22031a;
                            i22 = cVar.f22032b;
                            oVar3 = cVar.f22033c;
                            if (handler != null) {
                                handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                            }
                        }
                        this.C.c(this.f31285z, this);
                    }
                    if (gVar.f31211f) {
                        eVar.f22044c = true;
                    } else {
                        i17 = dVar.f31173o;
                        if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                            eVar.f22043b = dVar.c(dVar.f31173o);
                        }
                    }
                }
                eVar3 = eVar;
                z14 = eVar3.f22044c;
                cVar = eVar3.f22043b;
                eVar3.f22042a = 0;
                eVar3.f22043b = null;
                eVar3.f22044c = false;
                if (z14) {
                    this.f31284y = true;
                    fVar2.d(this.f31281v, -1L, this, false);
                    return;
                }
                fVar3 = fVar2;
                if (cVar == null) {
                    return;
                }
                this.G = jElapsedRealtime;
                this.f31285z = cVar;
                z15 = cVar instanceof r;
                handler = this.f31268g;
                if (z15) {
                    r rVar12 = (r) cVar;
                    if (f()) {
                        this.f31283x = Long.MIN_VALUE;
                    }
                    eVar5 = rVar12.f31286k;
                    linkedList = this.f31263b;
                    if (linkedList.isEmpty()) {
                        eVar5.f31200i = fVar3.f4768a;
                        eVar5.f31194c.f(eVar5);
                        linkedList.addLast(eVar5);
                    } else {
                        eVar5.f31200i = fVar3.f4768a;
                        eVar5.f31194c.f(eVar5);
                        linkedList.addLast(eVar5);
                    }
                    j17 = rVar12.f22034d.f350d;
                    i23 = rVar12.f22031a;
                    i24 = rVar12.f22032b;
                    oVar4 = rVar12.f22033c;
                    j18 = rVar12.f22123g;
                    j19 = rVar12.f22124h;
                    if (handler != null) {
                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                    }
                    this.A = rVar12;
                } else {
                    j16 = cVar.f22034d.f350d;
                    i21 = cVar.f22031a;
                    i22 = cVar.f22032b;
                    oVar3 = cVar.f22033c;
                    if (handler != null) {
                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                    }
                }
                this.C.c(this.f31285z, this);
            }
        }
        j10 = this.f31283x;
        j = j10;
        if (this.D != null) {
            z10 = true;
        } else {
            z10 = false;
        }
        if (this.C.f395c) {
            z11 = true;
        } else {
            z11 = true;
        }
        long j215 = this.f31281v;
        fVar = this.f31267f;
        boolean zD2 = fVar.d(j215, j, this, z11);
        if (z10) {
            if (jElapsedRealtime - this.F >= Math.min((((long) this.E) - 1) * 1000, ServiceProvider.SCAR_VERSION_FETCH_TIMEOUT)) {
                this.D = null;
                this.C.c(this.f31285z, this);
            }
        } else if (!this.C.f395c) {
            dVar = this.f31262a;
            lVar = dVar.f31161b;
            rVar = this.B;
            j11 = this.f31283x;
            if (j11 == Long.MIN_VALUE) {
                j11 = this.f31281v;
            }
            z12 = dVar.f31160a;
            aVar = dVar.f31166g;
            if (rVar == null) {
                iA = -1;
            } else {
                iA = dVar.a(rVar.f22033c);
            }
            long jElapsedRealtime5 = SystemClock.elapsedRealtime();
            i10 = 0;
            while (true) {
                jArr = dVar.f31172n;
                j12 = 0;
                if (i10 < jArr.length) {
                    break;
                    break;
                } else {
                    j20 = jArr[i10];
                    if (j20 == 0) {
                    }
                    i10++;
                }
            }
            i11 = iA;
            jA = dVar.f31165f.a();
            jArr2 = dVar.f31172n;
            iB = dVar.f31173o;
            if (jArr2[iB] != 0) {
                if (rVar != null) {
                    iB = dVar.b(jA);
                    i12 = dVar.f31173o;
                    if (iB == i12) {
                        iB = i12;
                    } else {
                        j13 = j11;
                        long j216 = (rVar.f31289n - (rVar.f22124h - rVar.f22123g)) - j13;
                        if (dVar.f31172n[i12] == 0) {
                            iB = i12;
                        }
                    }
                }
                if (rVar != null) {
                    z13 = false;
                } else {
                    z13 = false;
                }
                gVarArr = dVar.f31170l;
                gVar = gVarArr[iB];
                eVar = this.f31265d;
                if (gVar == null) {
                    eVar.f22043b = dVar.c(iB);
                    fVar2 = fVar;
                } else {
                    i13 = gVar.f31208c;
                    list = gVar.f31210e;
                    fVar2 = fVar;
                    str = gVar.f31222a;
                    dVar.f31173o = iB;
                    if (dVar.f31176r) {
                        lVar2 = lVar;
                        if (rVar == null) {
                            Long lValueOf5 = Long.valueOf(j13);
                            int i210 = b5.r.f4539a;
                            iBinarySearch2 = Collections.binarySearch(list, lValueOf5);
                            if (iBinarySearch2 < 0) {
                                iBinarySearch2 = -(iBinarySearch2 + 2);
                            }
                            iMax = Math.max(0, iBinarySearch2);
                        } else if (z13) {
                            Long lValueOf6 = Long.valueOf(rVar.f22123g);
                            int i211 = b5.r.f4539a;
                            iBinarySearch = Collections.binarySearch(list, lValueOf6);
                            if (iBinarySearch < 0) {
                                iBinarySearch = -(iBinarySearch + 2);
                            }
                            iMax = Math.max(0, iBinarySearch);
                        } else {
                            size = rVar.f22125i + 1;
                        }
                        size = iMax + i13;
                    } else if (rVar == null) {
                        if (list.size() > 3) {
                            size3 = list.size() - 3;
                        } else {
                            size3 = 0;
                        }
                        i14 = size3 + i13;
                        lVar2 = lVar;
                        i15 = i14 - i13;
                        if (i15 >= list.size()) {
                            aVar2 = list.get(i15);
                            String str8 = aVar2.f31213a;
                            str2 = aVar2.f31219g;
                            i16 = aVar2.f31215c;
                            Uri uriO6 = a4.c.o(str, str8);
                            if (aVar2.f31217e) {
                                uriO = a4.c.o(str, aVar2.f31218f);
                                if (uriO.equals(dVar.u)) {
                                    eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                                } else {
                                    lVar3 = lVar2;
                                    if (!b5.r.a(str2, dVar.f31180w)) {
                                        dVar.e(uriO, str2, dVar.f31179v);
                                    }
                                }
                            } else {
                                lVar3 = lVar2;
                                dVar.u = null;
                                dVar.f31179v = null;
                                dVar.f31180w = null;
                                dVar.f31181x = null;
                            }
                            long j217 = aVar2.f31220h;
                            a5.g gVar8 = new a5.g(uriO6, j217, j217, aVar2.f31221i, null, 0);
                            if (dVar.f31176r) {
                                if (rVar != null) {
                                    long j218 = rVar.f31289n;
                                    if (z13) {
                                        j12 = rVar.f22124h - rVar.f22123g;
                                    }
                                    j12 = j218 - j12;
                                }
                                j14 = j12;
                            } else {
                                j14 = aVar2.f31216d;
                            }
                            long j219 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                            oVar = dVar.f31169k[dVar.f31173o].f31292b;
                            lastPathSegment = uriO6.getLastPathSegment();
                            if (lastPathSegment.endsWith(".aac")) {
                                j15 = j14;
                                oVar2 = oVar;
                                eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                            } else {
                                oVar2 = oVar;
                                if (lastPathSegment.endsWith(".mp3")) {
                                    if (lastPathSegment.endsWith(".webvtt")) {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    } else {
                                        oVar2 = oVar2;
                                        mVarN = aVar.n(i16, j14, z12);
                                        if (mVarN == null) {
                                            eVar3 = eVar;
                                        } else {
                                            j15 = j14;
                                            eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                        }
                                    }
                                    z14 = eVar3.f22044c;
                                    cVar = eVar3.f22043b;
                                    eVar3.f22042a = 0;
                                    eVar3.f22043b = null;
                                    eVar3.f22044c = false;
                                    if (z14) {
                                        this.f31284y = true;
                                        fVar2.d(this.f31281v, -1L, this, false);
                                        return;
                                    }
                                    fVar3 = fVar2;
                                    if (cVar == null) {
                                        return;
                                    }
                                    this.G = jElapsedRealtime;
                                    this.f31285z = cVar;
                                    z15 = cVar instanceof r;
                                    handler = this.f31268g;
                                    if (z15) {
                                        r rVar13 = (r) cVar;
                                        if (f()) {
                                            this.f31283x = Long.MIN_VALUE;
                                        }
                                        eVar5 = rVar13.f31286k;
                                        linkedList = this.f31263b;
                                        if (linkedList.isEmpty()) {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        } else {
                                            eVar5.f31200i = fVar3.f4768a;
                                            eVar5.f31194c.f(eVar5);
                                            linkedList.addLast(eVar5);
                                        }
                                        j17 = rVar13.f22034d.f350d;
                                        i23 = rVar13.f22031a;
                                        i24 = rVar13.f22032b;
                                        oVar4 = rVar13.f22033c;
                                        j18 = rVar13.f22123g;
                                        j19 = rVar13.f22124h;
                                        if (handler != null) {
                                            handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                        }
                                        this.A = rVar13;
                                    } else {
                                        j16 = cVar.f22034d.f350d;
                                        i21 = cVar.f22031a;
                                        i22 = cVar.f22032b;
                                        oVar3 = cVar.f22033c;
                                        if (handler != null) {
                                            handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                        }
                                    }
                                    this.C.c(this.f31285z, this);
                                }
                                j15 = j14;
                                eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                            }
                            eVar4 = eVar2;
                            eVar3 = eVar;
                            eVar3.f22043b = new r(lVar3, gVar8, oVar2, j15, j219, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                            z14 = eVar3.f22044c;
                            cVar = eVar3.f22043b;
                            eVar3.f22042a = 0;
                            eVar3.f22043b = null;
                            eVar3.f22044c = false;
                            if (z14) {
                                this.f31284y = true;
                                fVar2.d(this.f31281v, -1L, this, false);
                                return;
                            }
                            fVar3 = fVar2;
                            if (cVar == null) {
                                return;
                            }
                            this.G = jElapsedRealtime;
                            this.f31285z = cVar;
                            z15 = cVar instanceof r;
                            handler = this.f31268g;
                            if (z15) {
                                r rVar14 = (r) cVar;
                                if (f()) {
                                    this.f31283x = Long.MIN_VALUE;
                                }
                                eVar5 = rVar14.f31286k;
                                linkedList = this.f31263b;
                                if (linkedList.isEmpty()) {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                } else {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                }
                                j17 = rVar14.f22034d.f350d;
                                i23 = rVar14.f22031a;
                                i24 = rVar14.f22032b;
                                oVar4 = rVar14.f22033c;
                                j18 = rVar14.f22123g;
                                j19 = rVar14.f22124h;
                                if (handler != null) {
                                    handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                }
                                this.A = rVar14;
                            } else {
                                j16 = cVar.f22034d.f350d;
                                i21 = cVar.f22031a;
                                i22 = cVar.f22032b;
                                oVar3 = cVar.f22033c;
                                if (handler != null) {
                                    handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                }
                            }
                            this.C.c(this.f31285z, this);
                        }
                        if (gVar.f31211f) {
                            eVar.f22044c = true;
                        } else {
                            i17 = dVar.f31173o;
                            if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                                eVar.f22043b = dVar.c(dVar.f31173o);
                            }
                        }
                    } else {
                        i18 = rVar.f22125i;
                        if (i11 == iB) {
                            g gVar9 = gVarArr[i11];
                            lVar2 = lVar;
                            i19 = gVar9.f31208c;
                            if (i18 < i19) {
                                size = i13 - 1;
                                break;
                            }
                            i20 = i18 - i19;
                            d10 = 0.0d;
                            while (i20 < list2.size()) {
                                d10 += list2.get(i20).f31214b;
                                i20++;
                            }
                            long jElapsedRealtime6 = SystemClock.elapsedRealtime();
                            long[] jArr5 = dVar.f31171m;
                            d11 = ((((jElapsedRealtime6 - jArr5[i11]) / 1000.0d) + d10) + 2.0d) - ((jElapsedRealtime6 - jArr5[iB]) / 1000.0d);
                            if (d11 < 0.0d) {
                                size2 = list.size() - 1;
                                while (true) {
                                    if (size2 >= 0) {
                                        size = i13 - 1;
                                        break;
                                    }
                                    d11 -= list.get(size2).f31214b;
                                    if (d11 < 0.0d) {
                                        size = size2 + i13;
                                        break;
                                    }
                                    size2--;
                                }
                            } else {
                                size = list.size() + i13 + 1;
                            }
                        } else {
                            size = i18 + 1;
                            lVar2 = lVar;
                        }
                        if (size < i13) {
                            dVar.f31178t = new c4.a();
                        }
                    }
                    i14 = size;
                    i15 = i14 - i13;
                    if (i15 >= list.size()) {
                        aVar2 = list.get(i15);
                        String str9 = aVar2.f31213a;
                        str2 = aVar2.f31219g;
                        i16 = aVar2.f31215c;
                        Uri uriO7 = a4.c.o(str, str9);
                        if (aVar2.f31217e) {
                            uriO = a4.c.o(str, aVar2.f31218f);
                            if (uriO.equals(dVar.u)) {
                                eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                            } else {
                                lVar3 = lVar2;
                                if (!b5.r.a(str2, dVar.f31180w)) {
                                    dVar.e(uriO, str2, dVar.f31179v);
                                }
                            }
                        } else {
                            lVar3 = lVar2;
                            dVar.u = null;
                            dVar.f31179v = null;
                            dVar.f31180w = null;
                            dVar.f31181x = null;
                        }
                        long j2110 = aVar2.f31220h;
                        a5.g gVar10 = new a5.g(uriO7, j2110, j2110, aVar2.f31221i, null, 0);
                        if (dVar.f31176r) {
                            if (rVar != null) {
                                long j2111 = rVar.f31289n;
                                if (z13) {
                                    j12 = rVar.f22124h - rVar.f22123g;
                                }
                                j12 = j2111 - j12;
                            }
                            j14 = j12;
                        } else {
                            j14 = aVar2.f31216d;
                        }
                        long j2112 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                        oVar = dVar.f31169k[dVar.f31173o].f31292b;
                        lastPathSegment = uriO7.getLastPathSegment();
                        if (lastPathSegment.endsWith(".aac")) {
                            j15 = j14;
                            oVar2 = oVar;
                            eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                        } else {
                            oVar2 = oVar;
                            if (lastPathSegment.endsWith(".mp3")) {
                                if (lastPathSegment.endsWith(".webvtt")) {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                } else {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                }
                                z14 = eVar3.f22044c;
                                cVar = eVar3.f22043b;
                                eVar3.f22042a = 0;
                                eVar3.f22043b = null;
                                eVar3.f22044c = false;
                                if (z14) {
                                    this.f31284y = true;
                                    fVar2.d(this.f31281v, -1L, this, false);
                                    return;
                                }
                                fVar3 = fVar2;
                                if (cVar == null) {
                                    return;
                                }
                                this.G = jElapsedRealtime;
                                this.f31285z = cVar;
                                z15 = cVar instanceof r;
                                handler = this.f31268g;
                                if (z15) {
                                    r rVar15 = (r) cVar;
                                    if (f()) {
                                        this.f31283x = Long.MIN_VALUE;
                                    }
                                    eVar5 = rVar15.f31286k;
                                    linkedList = this.f31263b;
                                    if (linkedList.isEmpty()) {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    } else {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    }
                                    j17 = rVar15.f22034d.f350d;
                                    i23 = rVar15.f22031a;
                                    i24 = rVar15.f22032b;
                                    oVar4 = rVar15.f22033c;
                                    j18 = rVar15.f22123g;
                                    j19 = rVar15.f22124h;
                                    if (handler != null) {
                                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                    }
                                    this.A = rVar15;
                                } else {
                                    j16 = cVar.f22034d.f350d;
                                    i21 = cVar.f22031a;
                                    i22 = cVar.f22032b;
                                    oVar3 = cVar.f22033c;
                                    if (handler != null) {
                                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                    }
                                }
                                this.C.c(this.f31285z, this);
                            }
                            j15 = j14;
                            eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                        }
                        eVar4 = eVar2;
                        eVar3 = eVar;
                        eVar3.f22043b = new r(lVar3, gVar10, oVar2, j15, j2112, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                        z14 = eVar3.f22044c;
                        cVar = eVar3.f22043b;
                        eVar3.f22042a = 0;
                        eVar3.f22043b = null;
                        eVar3.f22044c = false;
                        if (z14) {
                            this.f31284y = true;
                            fVar2.d(this.f31281v, -1L, this, false);
                            return;
                        }
                        fVar3 = fVar2;
                        if (cVar == null) {
                            return;
                        }
                        this.G = jElapsedRealtime;
                        this.f31285z = cVar;
                        z15 = cVar instanceof r;
                        handler = this.f31268g;
                        if (z15) {
                            r rVar16 = (r) cVar;
                            if (f()) {
                                this.f31283x = Long.MIN_VALUE;
                            }
                            eVar5 = rVar16.f31286k;
                            linkedList = this.f31263b;
                            if (linkedList.isEmpty()) {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            } else {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            }
                            j17 = rVar16.f22034d.f350d;
                            i23 = rVar16.f22031a;
                            i24 = rVar16.f22032b;
                            oVar4 = rVar16.f22033c;
                            j18 = rVar16.f22123g;
                            j19 = rVar16.f22124h;
                            if (handler != null) {
                                handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                            }
                            this.A = rVar16;
                        } else {
                            j16 = cVar.f22034d.f350d;
                            i21 = cVar.f22031a;
                            i22 = cVar.f22032b;
                            oVar3 = cVar.f22033c;
                            if (handler != null) {
                                handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                            }
                        }
                        this.C.c(this.f31285z, this);
                    }
                    if (gVar.f31211f) {
                        eVar.f22044c = true;
                    } else {
                        i17 = dVar.f31173o;
                        if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                            eVar.f22043b = dVar.c(dVar.f31173o);
                        }
                    }
                }
                eVar3 = eVar;
                z14 = eVar3.f22044c;
                cVar = eVar3.f22043b;
                eVar3.f22042a = 0;
                eVar3.f22043b = null;
                eVar3.f22044c = false;
                if (z14) {
                    this.f31284y = true;
                    fVar2.d(this.f31281v, -1L, this, false);
                    return;
                }
                fVar3 = fVar2;
                if (cVar == null) {
                    return;
                }
                this.G = jElapsedRealtime;
                this.f31285z = cVar;
                z15 = cVar instanceof r;
                handler = this.f31268g;
                if (z15) {
                    r rVar17 = (r) cVar;
                    if (f()) {
                        this.f31283x = Long.MIN_VALUE;
                    }
                    eVar5 = rVar17.f31286k;
                    linkedList = this.f31263b;
                    if (linkedList.isEmpty()) {
                        eVar5.f31200i = fVar3.f4768a;
                        eVar5.f31194c.f(eVar5);
                        linkedList.addLast(eVar5);
                    } else {
                        eVar5.f31200i = fVar3.f4768a;
                        eVar5.f31194c.f(eVar5);
                        linkedList.addLast(eVar5);
                    }
                    j17 = rVar17.f22034d.f350d;
                    i23 = rVar17.f22031a;
                    i24 = rVar17.f22032b;
                    oVar4 = rVar17.f22033c;
                    j18 = rVar17.f22123g;
                    j19 = rVar17.f22124h;
                    if (handler != null) {
                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                    }
                    this.A = rVar17;
                } else {
                    j16 = cVar.f22034d.f350d;
                    i21 = cVar.f22031a;
                    i22 = cVar.f22032b;
                    oVar3 = cVar.f22033c;
                    if (handler != null) {
                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                    }
                }
                this.C.c(this.f31285z, this);
            }
            iB = dVar.b(jA);
            j13 = j11;
            if (rVar != null) {
                z13 = false;
            } else {
                z13 = false;
            }
            gVarArr = dVar.f31170l;
            gVar = gVarArr[iB];
            eVar = this.f31265d;
            if (gVar == null) {
                eVar.f22043b = dVar.c(iB);
                fVar2 = fVar;
            } else {
                i13 = gVar.f31208c;
                list = gVar.f31210e;
                fVar2 = fVar;
                str = gVar.f31222a;
                dVar.f31173o = iB;
                if (dVar.f31176r) {
                    lVar2 = lVar;
                    if (rVar == null) {
                        Long lValueOf7 = Long.valueOf(j13);
                        int i212 = b5.r.f4539a;
                        iBinarySearch2 = Collections.binarySearch(list, lValueOf7);
                        if (iBinarySearch2 < 0) {
                            iBinarySearch2 = -(iBinarySearch2 + 2);
                        }
                        iMax = Math.max(0, iBinarySearch2);
                    } else if (z13) {
                        Long lValueOf8 = Long.valueOf(rVar.f22123g);
                        int i213 = b5.r.f4539a;
                        iBinarySearch = Collections.binarySearch(list, lValueOf8);
                        if (iBinarySearch < 0) {
                            iBinarySearch = -(iBinarySearch + 2);
                        }
                        iMax = Math.max(0, iBinarySearch);
                    } else {
                        size = rVar.f22125i + 1;
                    }
                    size = iMax + i13;
                } else if (rVar == null) {
                    if (list.size() > 3) {
                        size3 = list.size() - 3;
                    } else {
                        size3 = 0;
                    }
                    i14 = size3 + i13;
                    lVar2 = lVar;
                    i15 = i14 - i13;
                    if (i15 >= list.size()) {
                        aVar2 = list.get(i15);
                        String str10 = aVar2.f31213a;
                        str2 = aVar2.f31219g;
                        i16 = aVar2.f31215c;
                        Uri uriO8 = a4.c.o(str, str10);
                        if (aVar2.f31217e) {
                            uriO = a4.c.o(str, aVar2.f31218f);
                            if (uriO.equals(dVar.u)) {
                                eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                            } else {
                                lVar3 = lVar2;
                                if (!b5.r.a(str2, dVar.f31180w)) {
                                    dVar.e(uriO, str2, dVar.f31179v);
                                }
                            }
                        } else {
                            lVar3 = lVar2;
                            dVar.u = null;
                            dVar.f31179v = null;
                            dVar.f31180w = null;
                            dVar.f31181x = null;
                        }
                        long j2113 = aVar2.f31220h;
                        a5.g gVar11 = new a5.g(uriO8, j2113, j2113, aVar2.f31221i, null, 0);
                        if (dVar.f31176r) {
                            if (rVar != null) {
                                long j2114 = rVar.f31289n;
                                if (z13) {
                                    j12 = rVar.f22124h - rVar.f22123g;
                                }
                                j12 = j2114 - j12;
                            }
                            j14 = j12;
                        } else {
                            j14 = aVar2.f31216d;
                        }
                        long j2115 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                        oVar = dVar.f31169k[dVar.f31173o].f31292b;
                        lastPathSegment = uriO8.getLastPathSegment();
                        if (lastPathSegment.endsWith(".aac")) {
                            j15 = j14;
                            oVar2 = oVar;
                            eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                        } else {
                            oVar2 = oVar;
                            if (lastPathSegment.endsWith(".mp3")) {
                                if (lastPathSegment.endsWith(".webvtt")) {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                } else {
                                    oVar2 = oVar2;
                                    mVarN = aVar.n(i16, j14, z12);
                                    if (mVarN == null) {
                                        eVar3 = eVar;
                                    } else {
                                        j15 = j14;
                                        eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                    }
                                }
                                z14 = eVar3.f22044c;
                                cVar = eVar3.f22043b;
                                eVar3.f22042a = 0;
                                eVar3.f22043b = null;
                                eVar3.f22044c = false;
                                if (z14) {
                                    this.f31284y = true;
                                    fVar2.d(this.f31281v, -1L, this, false);
                                    return;
                                }
                                fVar3 = fVar2;
                                if (cVar == null) {
                                    return;
                                }
                                this.G = jElapsedRealtime;
                                this.f31285z = cVar;
                                z15 = cVar instanceof r;
                                handler = this.f31268g;
                                if (z15) {
                                    r rVar18 = (r) cVar;
                                    if (f()) {
                                        this.f31283x = Long.MIN_VALUE;
                                    }
                                    eVar5 = rVar18.f31286k;
                                    linkedList = this.f31263b;
                                    if (linkedList.isEmpty()) {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    } else {
                                        eVar5.f31200i = fVar3.f4768a;
                                        eVar5.f31194c.f(eVar5);
                                        linkedList.addLast(eVar5);
                                    }
                                    j17 = rVar18.f22034d.f350d;
                                    i23 = rVar18.f22031a;
                                    i24 = rVar18.f22032b;
                                    oVar4 = rVar18.f22033c;
                                    j18 = rVar18.f22123g;
                                    j19 = rVar18.f22124h;
                                    if (handler != null) {
                                        handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                    }
                                    this.A = rVar18;
                                } else {
                                    j16 = cVar.f22034d.f350d;
                                    i21 = cVar.f22031a;
                                    i22 = cVar.f22032b;
                                    oVar3 = cVar.f22033c;
                                    if (handler != null) {
                                        handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                    }
                                }
                                this.C.c(this.f31285z, this);
                            }
                            j15 = j14;
                            eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                        }
                        eVar4 = eVar2;
                        eVar3 = eVar;
                        eVar3.f22043b = new r(lVar3, gVar11, oVar2, j15, j2115, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                        z14 = eVar3.f22044c;
                        cVar = eVar3.f22043b;
                        eVar3.f22042a = 0;
                        eVar3.f22043b = null;
                        eVar3.f22044c = false;
                        if (z14) {
                            this.f31284y = true;
                            fVar2.d(this.f31281v, -1L, this, false);
                            return;
                        }
                        fVar3 = fVar2;
                        if (cVar == null) {
                            return;
                        }
                        this.G = jElapsedRealtime;
                        this.f31285z = cVar;
                        z15 = cVar instanceof r;
                        handler = this.f31268g;
                        if (z15) {
                            r rVar19 = (r) cVar;
                            if (f()) {
                                this.f31283x = Long.MIN_VALUE;
                            }
                            eVar5 = rVar19.f31286k;
                            linkedList = this.f31263b;
                            if (linkedList.isEmpty()) {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            } else {
                                eVar5.f31200i = fVar3.f4768a;
                                eVar5.f31194c.f(eVar5);
                                linkedList.addLast(eVar5);
                            }
                            j17 = rVar19.f22034d.f350d;
                            i23 = rVar19.f22031a;
                            i24 = rVar19.f22032b;
                            oVar4 = rVar19.f22033c;
                            j18 = rVar19.f22123g;
                            j19 = rVar19.f22124h;
                            if (handler != null) {
                                handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                            }
                            this.A = rVar19;
                        } else {
                            j16 = cVar.f22034d.f350d;
                            i21 = cVar.f22031a;
                            i22 = cVar.f22032b;
                            oVar3 = cVar.f22033c;
                            if (handler != null) {
                                handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                            }
                        }
                        this.C.c(this.f31285z, this);
                    }
                    if (gVar.f31211f) {
                        eVar.f22044c = true;
                    } else {
                        i17 = dVar.f31173o;
                        if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                            eVar.f22043b = dVar.c(dVar.f31173o);
                        }
                    }
                } else {
                    i18 = rVar.f22125i;
                    if (i11 == iB) {
                        g gVar12 = gVarArr[i11];
                        lVar2 = lVar;
                        i19 = gVar12.f31208c;
                        if (i18 < i19) {
                            size = i13 - 1;
                            break;
                        }
                        i20 = i18 - i19;
                        d10 = 0.0d;
                        while (i20 < list2.size()) {
                            d10 += list2.get(i20).f31214b;
                            i20++;
                        }
                        long jElapsedRealtime7 = SystemClock.elapsedRealtime();
                        long[] jArr6 = dVar.f31171m;
                        d11 = ((((jElapsedRealtime7 - jArr6[i11]) / 1000.0d) + d10) + 2.0d) - ((jElapsedRealtime7 - jArr6[iB]) / 1000.0d);
                        if (d11 < 0.0d) {
                            size2 = list.size() - 1;
                            while (true) {
                                if (size2 >= 0) {
                                    size = i13 - 1;
                                    break;
                                }
                                d11 -= list.get(size2).f31214b;
                                if (d11 < 0.0d) {
                                    size = size2 + i13;
                                    break;
                                }
                                size2--;
                            }
                        } else {
                            size = list.size() + i13 + 1;
                        }
                    } else {
                        size = i18 + 1;
                        lVar2 = lVar;
                    }
                    if (size < i13) {
                        dVar.f31178t = new c4.a();
                    }
                }
                i14 = size;
                i15 = i14 - i13;
                if (i15 >= list.size()) {
                    aVar2 = list.get(i15);
                    String str11 = aVar2.f31213a;
                    str2 = aVar2.f31219g;
                    i16 = aVar2.f31215c;
                    Uri uriO9 = a4.c.o(str, str11);
                    if (aVar2.f31217e) {
                        uriO = a4.c.o(str, aVar2.f31218f);
                        if (uriO.equals(dVar.u)) {
                            eVar.f22043b = new d.a(lVar2, new a5.g(uriO, 0L, 0L, -1L, null, 1), dVar.f31175q, aVar2.f31219g, dVar.f31173o);
                        } else {
                            lVar3 = lVar2;
                            if (!b5.r.a(str2, dVar.f31180w)) {
                                dVar.e(uriO, str2, dVar.f31179v);
                            }
                        }
                    } else {
                        lVar3 = lVar2;
                        dVar.u = null;
                        dVar.f31179v = null;
                        dVar.f31180w = null;
                        dVar.f31181x = null;
                    }
                    long j2116 = aVar2.f31220h;
                    a5.g gVar13 = new a5.g(uriO9, j2116, j2116, aVar2.f31221i, null, 0);
                    if (dVar.f31176r) {
                        if (rVar != null) {
                            long j2117 = rVar.f31289n;
                            if (z13) {
                                j12 = rVar.f22124h - rVar.f22123g;
                            }
                            j12 = j2117 - j12;
                        }
                        j14 = j12;
                    } else {
                        j14 = aVar2.f31216d;
                    }
                    long j2118 = j14 + ((long) (aVar2.f31214b * 1000000.0d));
                    oVar = dVar.f31169k[dVar.f31173o].f31292b;
                    lastPathSegment = uriO9.getLastPathSegment();
                    if (lastPathSegment.endsWith(".aac")) {
                        j15 = j14;
                        oVar2 = oVar;
                        eVar2 = new e(oVar2, j15, new n4.b(j14), z13, -1, -1);
                    } else {
                        oVar2 = oVar;
                        if (lastPathSegment.endsWith(".mp3")) {
                            if (lastPathSegment.endsWith(".webvtt")) {
                                oVar2 = oVar2;
                                mVarN = aVar.n(i16, j14, z12);
                                if (mVarN == null) {
                                    eVar3 = eVar;
                                } else {
                                    j15 = j14;
                                    eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                }
                            } else {
                                oVar2 = oVar2;
                                mVarN = aVar.n(i16, j14, z12);
                                if (mVarN == null) {
                                    eVar3 = eVar;
                                } else {
                                    j15 = j14;
                                    eVar2 = new e(oVar2, j15, new t(mVarN), z13, -1, -1);
                                }
                            }
                            z14 = eVar3.f22044c;
                            cVar = eVar3.f22043b;
                            eVar3.f22042a = 0;
                            eVar3.f22043b = null;
                            eVar3.f22044c = false;
                            if (z14) {
                                this.f31284y = true;
                                fVar2.d(this.f31281v, -1L, this, false);
                                return;
                            }
                            fVar3 = fVar2;
                            if (cVar == null) {
                                return;
                            }
                            this.G = jElapsedRealtime;
                            this.f31285z = cVar;
                            z15 = cVar instanceof r;
                            handler = this.f31268g;
                            if (z15) {
                                r rVar110 = (r) cVar;
                                if (f()) {
                                    this.f31283x = Long.MIN_VALUE;
                                }
                                eVar5 = rVar110.f31286k;
                                linkedList = this.f31263b;
                                if (linkedList.isEmpty()) {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                } else {
                                    eVar5.f31200i = fVar3.f4768a;
                                    eVar5.f31194c.f(eVar5);
                                    linkedList.addLast(eVar5);
                                }
                                j17 = rVar110.f22034d.f350d;
                                i23 = rVar110.f22031a;
                                i24 = rVar110.f22032b;
                                oVar4 = rVar110.f22033c;
                                j18 = rVar110.f22123g;
                                j19 = rVar110.f22124h;
                                if (handler != null) {
                                    handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                                }
                                this.A = rVar110;
                            } else {
                                j16 = cVar.f22034d.f350d;
                                i21 = cVar.f22031a;
                                i22 = cVar.f22032b;
                                oVar3 = cVar.f22033c;
                                if (handler != null) {
                                    handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                                }
                            }
                            this.C.c(this.f31285z, this);
                        }
                        j15 = j14;
                        eVar2 = new e(oVar2, j15, new k4.c(j14), z13, -1, -1);
                    }
                    eVar4 = eVar2;
                    eVar3 = eVar;
                    eVar3.f22043b = new r(lVar3, gVar13, oVar2, j15, j2118, i14, aVar2.f31215c, eVar4, dVar.f31179v, dVar.f31181x);
                    z14 = eVar3.f22044c;
                    cVar = eVar3.f22043b;
                    eVar3.f22042a = 0;
                    eVar3.f22043b = null;
                    eVar3.f22044c = false;
                    if (z14) {
                        this.f31284y = true;
                        fVar2.d(this.f31281v, -1L, this, false);
                        return;
                    }
                    fVar3 = fVar2;
                    if (cVar == null) {
                        return;
                    }
                    this.G = jElapsedRealtime;
                    this.f31285z = cVar;
                    z15 = cVar instanceof r;
                    handler = this.f31268g;
                    if (z15) {
                        r rVar111 = (r) cVar;
                        if (f()) {
                            this.f31283x = Long.MIN_VALUE;
                        }
                        eVar5 = rVar111.f31286k;
                        linkedList = this.f31263b;
                        if (linkedList.isEmpty()) {
                            eVar5.f31200i = fVar3.f4768a;
                            eVar5.f31194c.f(eVar5);
                            linkedList.addLast(eVar5);
                        } else {
                            eVar5.f31200i = fVar3.f4768a;
                            eVar5.f31194c.f(eVar5);
                            linkedList.addLast(eVar5);
                        }
                        j17 = rVar111.f22034d.f350d;
                        i23 = rVar111.f22031a;
                        i24 = rVar111.f22032b;
                        oVar4 = rVar111.f22033c;
                        j18 = rVar111.f22123g;
                        j19 = rVar111.f22124h;
                        if (handler != null) {
                            handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                        }
                        this.A = rVar111;
                    } else {
                        j16 = cVar.f22034d.f350d;
                        i21 = cVar.f22031a;
                        i22 = cVar.f22032b;
                        oVar3 = cVar.f22033c;
                        if (handler != null) {
                            handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                        }
                    }
                    this.C.c(this.f31285z, this);
                }
                if (gVar.f31211f) {
                    eVar.f22044c = true;
                } else {
                    i17 = dVar.f31173o;
                    if (SystemClock.elapsedRealtime() - dVar.f31171m[i17] >= (dVar.f31170l[i17].f31209d * 1000) / 2) {
                        eVar.f22043b = dVar.c(dVar.f31173o);
                    }
                }
            }
            eVar3 = eVar;
            z14 = eVar3.f22044c;
            cVar = eVar3.f22043b;
            eVar3.f22042a = 0;
            eVar3.f22043b = null;
            eVar3.f22044c = false;
            if (z14) {
                this.f31284y = true;
                fVar2.d(this.f31281v, -1L, this, false);
                return;
            }
            fVar3 = fVar2;
            if (cVar == null) {
                return;
            }
            this.G = jElapsedRealtime;
            this.f31285z = cVar;
            z15 = cVar instanceof r;
            handler = this.f31268g;
            if (z15) {
                r rVar112 = (r) cVar;
                if (f()) {
                    this.f31283x = Long.MIN_VALUE;
                }
                eVar5 = rVar112.f31286k;
                linkedList = this.f31263b;
                if (linkedList.isEmpty()) {
                    eVar5.f31200i = fVar3.f4768a;
                    eVar5.f31194c.f(eVar5);
                    linkedList.addLast(eVar5);
                } else {
                    eVar5.f31200i = fVar3.f4768a;
                    eVar5.f31194c.f(eVar5);
                    linkedList.addLast(eVar5);
                }
                j17 = rVar112.f22034d.f350d;
                i23 = rVar112.f22031a;
                i24 = rVar112.f22032b;
                oVar4 = rVar112.f22033c;
                j18 = rVar112.f22123g;
                j19 = rVar112.f22124h;
                if (handler != null) {
                    handler.post(new k(this, j17, i23, i24, oVar4, j18, j19));
                }
                this.A = rVar112;
            } else {
                j16 = cVar.f22034d.f350d;
                i21 = cVar.f22031a;
                i22 = cVar.f22032b;
                oVar3 = cVar.f22033c;
                if (handler != null) {
                    handler.post(new k(this, j16, i21, i22, oVar3, -1L, -1L));
                }
            }
            this.C.c(this.f31285z, this);
        }
    }

    @Override // a5.p.a
    public final void l(a5.p.c cVar, IOException iOException) {
        boolean z10;
        int i10;
        int iA;
        e4.c cVar2 = this.f31285z;
        long jE = cVar2.e();
        Uri uri = cVar2.f22034d.f347a;
        if (jE != 0 || ((!((z10 = cVar2 instanceof r)) && !(cVar2 instanceof d.c) && !(cVar2 instanceof d.a)) || !(iOException instanceof a5.o) || ((i10 = ((a5.o) iOException).f392a) != 404 && i10 != 410))) {
            this.D = iOException;
            this.E++;
            this.F = SystemClock.elapsedRealtime();
            break;
        }
        d dVar = this.f31262a;
        if (z10) {
            iA = dVar.a(((r) cVar2).f22033c);
        } else {
            iA = cVar2 instanceof d.c ? ((d.c) cVar2).j : ((d.a) cVar2).f31182k;
        }
        long[] jArr = dVar.f31172n;
        boolean z11 = jArr[iA] != 0;
        jArr[iA] = SystemClock.elapsedRealtime();
        if (z11) {
            Log.w("HlsChunkSource", "Already blacklisted variant (" + i10 + "): " + uri);
        } else {
            long[] jArr2 = dVar.f31172n;
            int length = jArr2.length;
            int i11 = 0;
            while (true) {
                if (i11 >= length) {
                    Log.w("HlsChunkSource", "Final variant not blacklisted (" + i10 + "): " + uri);
                    dVar.f31172n[iA] = 0;
                } else {
                    if (jArr2[i11] == 0) {
                        Log.w("HlsChunkSource", "Blacklisted variant (" + i10 + "): " + uri);
                        if (this.B == null && !f()) {
                            this.f31283x = this.f31282w;
                        }
                        this.A = null;
                        this.f31285z = null;
                        this.D = null;
                        this.E = 0;
                        break;
                    }
                    i11++;
                }
            }
        }
        this.D = iOException;
        this.E++;
        this.F = SystemClock.elapsedRealtime();
        break;
        Handler handler = this.f31268g;
        if (handler != null) {
            handler.post(new n(this, iOException));
        }
        k();
    }

    @Override // c4.d0.a
    public final void m(int i10) {
        a1.h.f(this.j);
        t(i10, false);
        if (this.f31273m == 0) {
            this.f31262a.f31178t = null;
            this.f31281v = Long.MIN_VALUE;
            boolean z10 = this.f31271k;
            c4.f fVar = this.f31267f;
            if (z10) {
                fVar.c(this);
                this.f31271k = false;
            }
            a5.p pVar = this.C;
            if (pVar.f395c) {
                pVar.a();
            } else {
                d();
                fVar.b();
            }
        }
    }

    @Override // c4.d0.a
    public final void n(int i10, long j) {
        a1.h.f(this.j);
        t(i10, true);
        this.f31278r[i10] = null;
        this.f31277q[i10] = false;
        this.f31274n = null;
        boolean z10 = this.f31271k;
        if (!z10) {
            this.f31267f.a(this.f31264c, this);
            this.f31271k = true;
        }
        d dVar = this.f31262a;
        if (dVar.f31176r) {
            j = 0;
        }
        int i11 = this.f31279s[i10];
        if (i11 != -1 && i11 != dVar.j) {
            dVar.d(i11);
            this.f31282w = j;
            this.f31281v = j;
            Arrays.fill(this.f31277q, true);
            if (dVar.f31160a) {
                ((SparseArray) dVar.f31166g.f4584a).clear();
            }
            s(j);
            return;
        }
        if (this.f31273m == 1) {
            this.f31282w = j;
            if (z10 && this.f31281v == j) {
                k();
            } else {
                this.f31281v = j;
                s(j);
            }
        }
    }

    @Override // c4.d0
    public final d0.a o() {
        this.f31270i++;
        return this;
    }

    /* JADX WARN: Code duplicated, block: B:48:0x00dd  */
    @Override // c4.d0.a
    public final int p(int i10, long j, a0 a0Var, c0 c0Var) {
        a1.h.f(this.j);
        this.f31281v = j;
        if (this.f31277q[i10] || f()) {
            return -2;
        }
        e eVarE = e();
        boolean zG = eVarE.g();
        SparseArray<i4.c> sparseArray = eVarE.f31195d;
        if (!zG) {
            return -2;
        }
        e4.o oVar = eVarE.f31192a;
        if (!oVar.equals(this.f31274n)) {
            long j10 = eVarE.f31193b;
            Handler handler = this.f31268g;
            if (handler != null) {
                handler.post(new o(this, oVar, j10));
            }
        }
        this.f31274n = oVar;
        LinkedList<e> linkedList = this.f31263b;
        boolean z10 = true;
        if (linkedList.size() > 1) {
            e eVar = linkedList.get(1);
            a1.h.f(eVarE.g());
            if (!eVarE.f31202l && eVar.f31196e && eVar.g()) {
                a1.h.f(eVarE.g());
                int size = sparseArray.size();
                int i11 = 0;
                boolean z11 = true;
                while (i11 < size) {
                    i4.c cVarValueAt = sparseArray.valueAt(i11);
                    i4.c cVarValueAt2 = eVar.f31195d.valueAt(i11);
                    c0 c0Var2 = cVarValueAt.f24220b;
                    if (cVarValueAt.f24223e == Long.MIN_VALUE) {
                        long j11 = cVarValueAt.f24219a.b(c0Var2) ? c0Var2.f4753e : cVarValueAt.f24222d + 1;
                        i4.k kVar = cVarValueAt2.f24219a;
                        while (kVar.b(c0Var2) && (c0Var2.f4753e < j11 || (c0Var2.f4752d & 1) == 0)) {
                            kVar.a(kVar.f24268c.a());
                        }
                        if (kVar.b(c0Var2)) {
                            cVarValueAt.f24223e = c0Var2.f4753e;
                            z10 = true;
                        } else {
                            z10 = false;
                        }
                    }
                    z11 &= z10;
                    i11++;
                    z10 = true;
                }
                eVarE.f31202l = z11;
            }
        }
        int i12 = this.f31280t[i10];
        int i13 = 0;
        do {
            i13++;
            if (linkedList.size() <= i13 || eVarE.c(i12)) {
                a1.h.f(eVarE.g());
                MediaFormat mediaFormat = eVarE.f31199h[i12];
                if (mediaFormat != null) {
                    if (!mediaFormat.equals(this.f31278r[i10])) {
                        a0Var.f4745a = mediaFormat;
                        this.f31278r[i10] = mediaFormat;
                        return -4;
                    }
                    this.f31278r[i10] = mediaFormat;
                }
                a1.h.f(eVarE.g());
                if (!eVarE.f31195d.valueAt(i12).c(c0Var)) {
                    return this.f31284y ? -1 : -2;
                }
                c0Var.f4752d |= (c0Var.f4753e > this.f31282w ? 1 : (c0Var.f4753e == this.f31282w ? 0 : -1)) < 0 ? 134217728 : 0;
                return -3;
            }
            eVarE = linkedList.get(i13);
        } while (eVarE.g());
        return -2;
    }

    @Override // c4.d0.a
    public final boolean q(int i10, long j) {
        a1.h.f(this.j);
        a1.h.f(this.f31276p[i10]);
        this.f31281v = j;
        LinkedList<e> linkedList = this.f31263b;
        if (!linkedList.isEmpty()) {
            e eVarE = e();
            long j10 = this.f31281v;
            if (eVarE.g()) {
                int i11 = 0;
                while (true) {
                    boolean[] zArr = this.u;
                    if (i11 >= zArr.length) {
                        break;
                    }
                    if (!zArr[i11]) {
                        a1.h.f(eVarE.g());
                        i4.c cVarValueAt = eVarE.f31195d.valueAt(i11);
                        c0 c0Var = cVarValueAt.f24220b;
                        i4.k kVar = cVarValueAt.f24219a;
                        while (kVar.b(c0Var) && c0Var.f4753e < j10) {
                            kVar.a(kVar.f24268c.a());
                            cVarValueAt.f24221c = true;
                        }
                        cVarValueAt.f24222d = Long.MIN_VALUE;
                    }
                    i11++;
                }
            }
        }
        k();
        if (!this.f31284y) {
            if (!f() && !linkedList.isEmpty()) {
                for (int i12 = 0; i12 < linkedList.size(); i12++) {
                    e eVar = linkedList.get(i12);
                    if (!eVar.g()) {
                        break;
                    }
                    if (!eVar.c(this.f31280t[i10])) {
                    }
                }
            }
            return false;
        }
        return true;
    }

    @Override // a5.p.a
    public final void r(a5.p.c cVar) {
        p pVar = this;
        a1.h.f(cVar == pVar.f31285z);
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        long j = jElapsedRealtime - pVar.G;
        e4.c cVar2 = pVar.f31285z;
        boolean z10 = cVar2 instanceof d.c;
        d dVar = pVar.f31262a;
        if (z10) {
            d.c cVar3 = (d.c) cVar2;
            dVar.f31175q = cVar3.f22099g;
            int i10 = cVar3.j;
            g gVar = cVar3.f31191n;
            dVar.f31171m[i10] = SystemClock.elapsedRealtime();
            dVar.f31170l[i10] = gVar;
            boolean z11 = dVar.f31176r | gVar.f31211f;
            dVar.f31176r = z11;
            dVar.f31177s = z11 ? -1L : gVar.f31212g;
        } else if (cVar2 instanceof d.a) {
            d.a aVar = (d.a) cVar2;
            dVar.f31175q = aVar.f22099g;
            dVar.e(aVar.f22034d.f347a, aVar.j, aVar.f31183l);
        }
        e4.c cVar4 = pVar.f31285z;
        boolean z12 = cVar4 instanceof r;
        Handler handler = pVar.f31268g;
        if (z12) {
            a1.h.f(cVar4 == pVar.A);
            pVar.B = pVar.A;
            long jE = pVar.f31285z.e();
            r rVar = pVar.A;
            int i11 = rVar.f22031a;
            int i12 = rVar.f22032b;
            e4.o oVar = rVar.f22033c;
            long j10 = rVar.f22123g;
            long j11 = rVar.f22124h;
            if (handler != null) {
                pVar = this;
                handler.post(new l(pVar, jE, i11, i12, oVar, j10, j11, jElapsedRealtime, j));
            } else {
                pVar = this;
            }
        } else {
            long jE2 = cVar4.e();
            e4.c cVar5 = pVar.f31285z;
            int i13 = cVar5.f22031a;
            int i14 = cVar5.f22032b;
            e4.o oVar2 = cVar5.f22033c;
            if (handler != null) {
                handler.post(new l(pVar, jE2, i13, i14, oVar2, -1L, -1L, jElapsedRealtime, j));
            }
        }
        pVar.A = null;
        pVar.f31285z = null;
        pVar.D = null;
        pVar.E = 0;
        pVar.k();
    }

    @Override // c4.d0.a
    public final void release() {
        a1.h.f(this.f31270i > 0);
        int i10 = this.f31270i - 1;
        this.f31270i = i10;
        if (i10 != 0 || this.C == null) {
            return;
        }
        if (this.f31271k) {
            this.f31267f.c(this);
            this.f31271k = false;
        }
        this.C.b(null);
        this.C = null;
    }

    public final void s(long j) {
        this.f31283x = j;
        this.f31284y = false;
        a5.p pVar = this.C;
        if (pVar.f395c) {
            pVar.a();
        } else {
            d();
            k();
        }
    }

    public final void t(int i10, boolean z10) {
        a1.h.f(this.f31276p[i10] != z10);
        int i11 = this.f31280t[i10];
        a1.h.f(this.u[i11] != z10);
        this.f31276p[i10] = z10;
        this.u[i11] = z10;
        this.f31273m += z10 ? 1 : -1;
    }
}
