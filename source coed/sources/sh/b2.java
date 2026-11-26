package sh;

import android.app.Activity;
import android.content.ClipData;
import android.content.ClipboardManager;
import android.os.Handler;
import android.widget.ImageView;
import android.widget.TextView;
import java.util.regex.Pattern;
import org.iq80.snappy.SnappyFramed;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes4.dex */
public final class b2 extends d {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f32715e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f32716f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final boolean f32717g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final ag.a0 f32718h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final pc.l<b2, cc.r> f32719i;
    public final cc.n j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public b f32720k;

    public static final class a implements Runnable {
        public a() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            try {
                b2 b2Var = b2.this;
                b bVar = b2Var.new b();
                ((Handler) b2Var.j.getValue()).postDelayed(bVar, 1000L);
                b2Var.f32720k = bVar;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
            }
        }
    }

    public static final class b implements Runnable {
        public b() {
        }

        @Override // java.lang.Runnable
        public final void run() {
            b2 b2Var = b2.this;
            w4 w4Var = b2Var.f32751b;
            if (w4Var == null) {
                w4Var = null;
            }
            if (w4Var.isShowing()) {
                b2Var.f32719i.invoke(b2Var);
                b bVar = b2Var.f32720k;
                if (bVar != null) {
                    Handler handler = (Handler) b2Var.j.getValue();
                    ag.a0 a0Var = b2Var.f32718h;
                    handler.postDelayed(bVar, a0Var != null ? a0Var.f565a : 1000L);
                }
            }
        }
    }

    public b2() {
        throw null;
    }

    public /* synthetic */ b2(String str, String str2, boolean z10) {
        this(str, str2, z10, null, null);
    }

    public b2(String str, String str2, boolean z10, ag.a0 a0Var, oh.n2 n2Var) {
        super(13);
        this.f32715e = str;
        this.f32716f = str2;
        this.f32717g = z10;
        this.f32718h = a0Var;
        this.f32719i = n2Var;
        this.j = new cc.n(new ah.x1(13));
    }

    @Override // sh.d
    public final void d() {
        if (this.f32719i != null) {
            b bVar = this.f32720k;
            if (bVar != null) {
                ((Handler) this.j.getValue()).removeCallbacks(bVar);
            }
            this.f32720k = null;
        }
        super.d();
    }

    @Override // sh.d
    public final boolean g() {
        return false;
    }

    @Override // sh.d
    public final int h() {
        return R.layout.w_qr;
    }

    @Override // sh.d
    public final void i() {
        if (this.f32719i != null) {
            b bVar = this.f32720k;
            if (bVar != null) {
                ((Handler) this.j.getValue()).removeCallbacks(bVar);
            }
            this.f32720k = null;
        }
    }

    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r12v50, types: [zb.e] */
    /* JADX WARN: Type inference failed for: r13v4, types: [zb.e[][]] */
    /* JADX WARN: Type inference failed for: r14v14, types: [zb.e] */
    /* JADX WARN: Type inference failed for: r15v14, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r15v18 */
    /* JADX WARN: Type inference failed for: r15v34 */
    /* JADX WARN: Type inference failed for: r18v2 */
    /* JADX WARN: Type inference failed for: r18v3 */
    /* JADX WARN: Type inference failed for: r18v4 */
    /* JADX WARN: Type inference failed for: r18v6 */
    /* JADX WARN: Type inference failed for: r18v7 */
    /* JADX WARN: Type inference failed for: r18v8 */
    /* JADX WARN: Type inference failed for: r19v24 */
    /* JADX WARN: Type inference failed for: r19v25 */
    /* JADX WARN: Type inference failed for: r20v1 */
    /* JADX WARN: Type inference failed for: r2v58 */
    /* JADX WARN: Type inference failed for: r2v59, types: [sh.w4] */
    /* JADX WARN: Type inference failed for: r2v60 */
    /* JADX WARN: Type inference failed for: r3v17 */
    /* JADX WARN: Type inference failed for: r3v18 */
    /* JADX WARN: Type inference failed for: r3v19, types: [yb.a] */
    /* JADX WARN: Type inference failed for: r3v20 */
    /* JADX WARN: Type inference failed for: r3v21 */
    /* JADX WARN: Type inference failed for: r3v22 */
    /* JADX WARN: Type inference failed for: r3v23 */
    /* JADX WARN: Type inference failed for: r3v24 */
    /* JADX WARN: Type inference failed for: r3v25, types: [android.graphics.Paint] */
    /* JADX WARN: Type inference failed for: r3v33 */
    /* JADX WARN: Type inference failed for: r3v38, types: [zb.e[]] */
    /* JADX WARN: Type inference failed for: r3v40 */
    /* JADX WARN: Type inference failed for: r3v41 */
    /* JADX WARN: Type inference failed for: r3v42 */
    /* JADX WARN: Type inference failed for: r3v43 */
    /* JADX WARN: Type inference failed for: r7v25, types: [android.graphics.Canvas] */
    /* JADX WARN: Type inference failed for: r7v59, types: [zb.e] */
    /* JADX WARN: Type inference failed for: r8v77 */
    /* JADX WARN: Type inference failed for: r8v78 */
    /* JADX WARN: Type inference failed for: r9v13 */
    /* JADX WARN: Type inference failed for: r9v24 */
    /* JADX WARN: Type inference failed for: r9v38 */
    /* JADX WARN: Type inference failed for: r9v41 */
    @Override // sh.d
    public final void m(Activity activity) {
        zb.h jVar;
        zb.h jVar2;
        Throwable th2;
        zb.d dVar;
        boolean z10;
        zb.g gVar;
        zb.l[] lVarArr;
        int i10;
        int i11;
        boolean z11;
        ?? r10;
        ?? r18;
        ?? r11;
        ?? r12;
        int i12;
        int i13;
        int i14;
        int[] iArr;
        int i15;
        int i16;
        int i17;
        long jDoubleValue;
        ClipboardManager clipboardManager;
        super.m(activity);
        cc.n nVar = ag.g0.f588c;
        w4 w4Var = this.f32751b;
        if (w4Var == null) {
            w4Var = null;
        }
        TextView textView = (TextView) w4Var.findViewById(R.id.qr_code_title);
        String str = this.f32715e;
        if (str == null || xc.n.J(str)) {
            textView.setVisibility(8);
        } else {
            textView.setText(str);
        }
        w4 w4Var2 = this.f32751b;
        if (w4Var2 == null) {
            w4Var2 = null;
        }
        TextView textView2 = (TextView) w4Var2.findViewById(R.id.qr_code_text);
        int i18 = 0;
        String str2 = this.f32716f;
        boolean z12 = this.f32717g;
        if (z12) {
            textView2.setText(xc.l.t(str2, "  ", "\n", false));
        } else {
            textView2.setVisibility(8);
        }
        w4 w4Var3 = this.f32751b;
        if (w4Var3 == null) {
            w4Var3 = null;
        }
        ImageView imageView = (ImageView) w4Var3.findViewById(R.id.qr_code_image);
        if (z12) {
            imageView.setVisibility(8);
            z10 = z12;
            r10 = 0;
        } else {
            int iA = t1.d.a(3);
            if (iA == 0) {
                jVar = new zb.j(1, str2);
            } else if (iA == 1) {
                jVar = new zb.c(2, str2);
            } else {
                if (iA != 2) {
                    throw new cc.h();
                }
                jVar = new zb.b(str2);
            }
            int i19 = Pattern.compile("^[0-9A-Z $%*+\\-./:]+$").matcher(str2).matches() ? Pattern.compile("^\\d+$").matcher(str2).matches() ? 1 : 2 : 3;
            int iA2 = t1.d.a(i19);
            if (iA2 == 0) {
                jVar2 = new zb.j(1, str2);
            } else if (iA2 == 1) {
                jVar2 = new zb.c(2, str2);
            } else {
                if (iA2 != 2) {
                    throw new cc.h();
                }
                jVar2 = new zb.b(str2);
            }
            int iA3 = jVar2.a();
            int i20 = 1;
            while (true) {
                if (i20 >= 25) {
                    th2 = null;
                    i20 = 40;
                    break;
                } else {
                    th2 = null;
                    if (iA3 <= zb.k.f37461b[i20 - 1][t1.d.a(2)][t1.d.a(i19)]) {
                        break;
                    } else {
                        i20++;
                    }
                }
            }
            int i21 = i20 * 4;
            int i22 = i21 + 17;
            ?? r13 = new zb.e[i22][];
            for (int i23 = 0; i23 < i22; i23++) {
                ?? r14 = new zb.e[i22];
                for (int i24 = 0; i24 < i22; i24++) {
                    r14[i24] = th2;
                }
                r13[i23] = r14;
            }
            h3.k.h(0, 0, r13);
            int i25 = i21 + 10;
            h3.k.h(i25, 0, r13);
            h3.k.h(0, i25, r13);
            int i26 = i20 - 1;
            int[] iArr2 = zb.k.f37460a[i26];
            int length = iArr2.length;
            while (true) {
                dVar = zb.d.f37441k;
                if (i18 >= length) {
                    break;
                }
                int length2 = iArr2.length;
                int i27 = i21;
                int i28 = 0;
                while (i28 < length2) {
                    int i29 = iArr2[i18];
                    int i30 = iArr2[i28];
                    if (r13[i29][i30] == 0) {
                        int i31 = -2;
                        while (true) {
                            i17 = i18;
                            if (i31 >= 3) {
                                break;
                            }
                            int i32 = -2;
                            for (int i33 = 3; i32 < i33; i33 = 3) {
                                int i34 = i29 + i31;
                                int i35 = i30 + i32;
                                boolean z13 = z12;
                                r13[i34][i35] = new zb.e(i31 == -2 || i31 == 2 || i32 == -2 || i32 == 2 || (i31 == 0 && i32 == 0), i34, i35, i22, new zb.f(zb.g.f37451b, dVar));
                                i32++;
                                z12 = z13;
                            }
                            i31++;
                            i18 = i17;
                        }
                    } else {
                        i17 = i18;
                    }
                    i28++;
                    i22 = i22;
                    z12 = z12;
                    i26 = i26;
                    i18 = i17;
                }
                i18++;
                i21 = i27;
            }
            int i36 = i21;
            int i37 = i26;
            z10 = z12;
            int i38 = i22;
            int i39 = i36 + 9;
            int i40 = 8;
            while (true) {
                gVar = zb.g.f37452c;
                if (i40 >= i39) {
                    break;
                }
                ?? r15 = r13[i40];
                if (r15[6] != 0) {
                    i16 = i40;
                } else {
                    i16 = i40;
                    r15[6] = new zb.e(i40 % 2 == 0, i16, 6, i38, new zb.f(gVar, dVar));
                }
                i40 = i16 + 1;
            }
            int i41 = 8;
            while (i41 < i39) {
                ?? r16 = r13[6];
                if (r16[i41] != 0) {
                    i15 = i41;
                } else {
                    i15 = i41;
                    r16[i15] = new zb.e(i41 % 2 == 0, 6, i15, i38, new zb.f(gVar, dVar));
                }
                i41 = i15 + 1;
            }
            int i42 = 0 << 13;
            int i43 = i42;
            while (true) {
                int i44 = 0;
                for (int i45 = i43; i45 != 0; i45 >>>= 1) {
                    i44++;
                }
                int i46 = 0;
                for (int i47 = 1335; i47 != 0; i47 >>>= 1) {
                    i46++;
                }
                if (i44 - i46 < 0) {
                    break;
                }
                int i48 = 0;
                for (int i49 = i43; i49 != 0; i49 >>>= 1) {
                    i48++;
                }
                int i50 = 0;
                for (int i51 = 1335; i51 != 0; i51 >>>= 1) {
                    i50++;
                }
                i43 ^= 1335 << (i48 - i50);
            }
            int i52 = (i42 | i43) ^ 21522;
            for (int i53 = 0; i53 < 15; i53++) {
                boolean z14 = ((i52 >> i53) & 1) == 1;
                if (i53 < 6) {
                    h3.k.g(i53, 8, z14, r13);
                } else if (i53 < 8) {
                    h3.k.g(i53 + 1, 8, z14, r13);
                } else {
                    h3.k.g(i36 + 2 + i53, 8, z14, r13);
                }
            }
            for (int i54 = 0; i54 < 15; i54++) {
                boolean z15 = ((i52 >> i54) & 1) == 1;
                if (i54 < 8) {
                    h3.k.g(8, (i38 - i54) - 1, z15, r13);
                } else if (i54 < 9) {
                    h3.k.g(8, 15 - i54, z15, r13);
                } else {
                    h3.k.g(8, 14 - i54, z15, r13);
                }
            }
            h3.k.g(i39, 8, true, r13);
            zb.g gVar2 = zb.g.f37453d;
            if (i20 >= 7) {
                int i55 = i20 << 12;
                int i56 = i55;
                while (true) {
                    int i57 = 0;
                    for (int i58 = i56; i58 != 0; i58 >>>= 1) {
                        i57++;
                    }
                    int i59 = 0;
                    for (int i60 = 7973; i60 != 0; i60 >>>= 1) {
                        i59++;
                    }
                    if (i57 - i59 < 0) {
                        break;
                    }
                    int i61 = 0;
                    for (int i62 = i56; i62 != 0; i62 >>>= 1) {
                        i61++;
                    }
                    int i63 = 0;
                    for (int i64 = 7973; i64 != 0; i64 >>>= 1) {
                        i63++;
                    }
                    i56 ^= 7973 << (i61 - i63);
                }
                int i65 = i55 | i56;
                for (int i66 = 0; i66 < 18; i66++) {
                    boolean z16 = ((i65 >> i66) & 1) == 1;
                    int i67 = i66 / 3;
                    int i68 = ((i66 % 3) + i38) - 11;
                    ?? r17 = r13[i67];
                    ?? r19 = r17[i68];
                    if (r19 != 0) {
                        r19.f37443a = z16;
                    } else {
                        r17[i68] = new zb.e(z16, i67, i68, i38, new zb.f(gVar2, dVar));
                    }
                }
                for (int i69 = 0; i69 < 18; i69++) {
                    boolean z17 = ((i65 >> i69) & 1) == 1;
                    int i70 = ((i69 % 3) + i38) - 11;
                    int i71 = i69 / 3;
                    ?? r20 = r13[i70];
                    ?? r110 = r20[i71];
                    if (r110 != 0) {
                        r110.f37443a = z17;
                    } else {
                        r20[i71] = new zb.e(z17, i70, i71, i38, new zb.f(gVar2, dVar));
                    }
                }
            }
            int[] iArr3 = zb.l.f37462c[t1.d.a(2) + (i37 * 4)];
            if (iArr3.length == 3) {
                zb.l lVar = new zb.l(iArr3[1], iArr3[2]);
                int i72 = iArr3[0];
                lVarArr = new zb.l[i72];
                for (int i73 = 0; i73 < i72; i73++) {
                    lVarArr[i73] = lVar;
                }
            } else {
                int i74 = iArr3[0] + iArr3[3];
                zb.l lVar2 = new zb.l(iArr3[1], iArr3[2]);
                zb.l lVar3 = new zb.l(iArr3[4], iArr3[5]);
                zb.l[] lVarArr2 = new zb.l[i74];
                int i75 = 0;
                while (i75 < i74) {
                    lVarArr2[i75] = i75 < iArr3[0] ? lVar2 : lVar3;
                    i75++;
                }
                lVarArr = lVarArr2;
            }
            zb.a aVar = new zb.a();
            aVar.f37429a = new int[32];
            aVar.f37430b = 0;
            int i76 = jVar.f37456a;
            if (i76 == 1) {
                i10 = 1;
            } else if (i76 == 2) {
                i10 = 2;
            } else {
                if (i76 != 3) {
                    throw th2;
                }
                i10 = 4;
            }
            aVar.a(i10, 4);
            int iA4 = jVar.a();
            if (1 <= i20 && i20 < 10) {
                int iA5 = t1.d.a(i76);
                if (iA5 == 0) {
                    i11 = 10;
                } else if (iA5 == 1) {
                    i11 = 9;
                } else {
                    if (iA5 != 2) {
                        throw new cc.h();
                    }
                    i11 = 8;
                }
            } else if (1 <= i20 && i20 < 27) {
                int iA6 = t1.d.a(i76);
                if (iA6 == 0) {
                    i11 = 12;
                } else if (iA6 != 1) {
                    if (iA6 != 2) {
                        throw new cc.h();
                    }
                    i11 = 16;
                } else {
                    i11 = 11;
                }
            } else {
                if (1 > i20 || i20 >= 41) {
                    throw new IllegalArgumentException(androidx.appcompat.view.menu.r.f(i20, "'type' must be greater than 0 and cannot be greater than 40: "));
                }
                int iA7 = t1.d.a(i76);
                if (iA7 == 0) {
                    i11 = 14;
                } else if (iA7 != 1) {
                    if (iA7 != 2) {
                        throw new cc.h();
                    }
                    i11 = 16;
                } else {
                    i11 = 13;
                }
            }
            aVar.a(iA4, i11);
            jVar.b(aVar);
            int i77 = 0;
            for (zb.l lVar4 : lVarArr) {
                i77 += lVar4.f37464b;
            }
            int i78 = 8;
            int i79 = i77 * 8;
            int i80 = aVar.f37430b;
            if (i80 > i79) {
                throw new IllegalArgumentException("Code length overflow (" + aVar.f37430b + " > " + i79 + ')');
            }
            if (i80 + 4 <= i79) {
                z11 = false;
                aVar.a(0, 4);
            } else {
                z11 = false;
            }
            while (aVar.f37430b % 8 != 0) {
                aVar.b(z11);
            }
            while (aVar.f37430b < i79) {
                aVar.a(236, i78);
                if (aVar.f37430b >= i79) {
                    break;
                }
                aVar.a(17, 8);
                gVar2 = gVar2;
                i78 = 8;
            }
            int length3 = lVarArr.length;
            int[][] iArr4 = new int[length3][];
            for (int i81 = 0; i81 < length3; i81++) {
                iArr4[i81] = new int[0];
            }
            int i82 = 0;
            int length4 = lVarArr.length;
            int[][] iArr5 = new int[length4][];
            int i83 = 0;
            while (i83 < length4) {
                iArr5[i83] = new int[i82];
                i83++;
                i82 = 0;
            }
            int length5 = lVarArr.length;
            int i84 = 0;
            int i85 = 0;
            int i86 = 0;
            int i87 = 0;
            int i88 = 0;
            int i89 = 0;
            while (i85 < length5) {
                int i90 = length5;
                zb.l lVar5 = lVarArr[i85];
                int i91 = i88 + 1;
                int[][] iArr6 = iArr5;
                int i92 = lVar5.f37464b;
                int i93 = lVar5.f37463a;
                int i94 = i93 - i92;
                int i95 = i86 + i93;
                if (i87 < i92) {
                    i87 = i92;
                }
                int i96 = i84 < i94 ? i94 : i84;
                int[] iArr7 = new int[i92];
                int i97 = 0;
                while (i97 < i92) {
                    int i98 = i97;
                    iArr7[i98] = aVar.f37429a[i98 + i89] & SnappyFramed.STREAM_IDENTIFIER_FLAG;
                    i97 = i98 + 1;
                }
                iArr4[i88] = iArr7;
                i89 += i92;
                int i99 = i85;
                g4.c cVar = new g4.c(0, new int[]{1});
                int i100 = 0;
                while (true) {
                    iArr = (int[]) cVar.f23118b;
                    if (i100 >= i94) {
                        break;
                    }
                    int i101 = i94;
                    int i102 = i100;
                    g4.c cVar2 = new g4.c(0, new int[]{1, zb.i.a(i100)});
                    int length6 = iArr.length;
                    int[] iArr8 = (int[]) cVar2.f23118b;
                    int i103 = 0;
                    int length7 = (length6 + iArr8.length) - 1;
                    int[] iArr9 = new int[length7];
                    int i104 = i95;
                    int i105 = 0;
                    while (i105 < length7) {
                        iArr9[i105] = i103;
                        i105++;
                        i103 = 0;
                    }
                    int length8 = iArr.length;
                    int i106 = 0;
                    while (i106 < length8) {
                        int i107 = length8;
                        int length9 = iArr8.length;
                        int[] iArr10 = iArr8;
                        for (int i108 = 0; i108 < length9; i108++) {
                            int i109 = i106 + i108;
                            int i110 = iArr9[i109];
                            int i111 = iArr[i106];
                            int[] iArr11 = zb.i.f37459b;
                            iArr9[i109] = i110 ^ zb.i.a(iArr11[i111] + iArr11[iArr10[i108]]);
                        }
                        i106++;
                        length8 = i107;
                        iArr8 = iArr10;
                    }
                    cVar = new g4.c(0, iArr9);
                    i100 = i102 + 1;
                    i94 = i101;
                    i95 = i104;
                }
                int i112 = i95;
                g4.c cVarO = new g4.c(iArr.length - 1, iArr4[i88]).o(cVar);
                int length10 = iArr.length - 1;
                int[] iArr12 = new int[length10];
                int i113 = 0;
                while (i113 < length10) {
                    int[] iArr13 = (int[]) cVarO.f23118b;
                    g4.c cVar3 = cVarO;
                    int length11 = (iArr13.length + i113) - length10;
                    iArr12[i113] = length11 >= 0 ? iArr13[length11] : 0;
                    i113++;
                    cVarO = cVar3;
                }
                iArr6[i88] = iArr12;
                i85 = i99 + 1;
                length5 = i90;
                i88 = i91;
                iArr5 = iArr6;
                i84 = i96;
                i86 = i112;
            }
            int[][] iArr14 = iArr5;
            int[] iArr15 = new int[i86];
            int i114 = 0;
            int i115 = 0;
            while (i114 < i87) {
                int length12 = lVarArr.length;
                int i116 = i115;
                int i117 = 0;
                while (i117 < length12) {
                    int[] iArr16 = iArr15;
                    int[] iArr17 = iArr4[i117];
                    int i118 = i117;
                    if (i114 < iArr17.length) {
                        iArr16[i116] = iArr17[i114];
                        i116++;
                    }
                    i117 = i118 + 1;
                    iArr15 = iArr16;
                }
                i114++;
                i115 = i116;
            }
            int[] iArr18 = iArr15;
            int i119 = 0;
            while (i119 < i84) {
                int length13 = lVarArr.length;
                int i120 = i115;
                for (int i121 = 0; i121 < length13; i121++) {
                    int[] iArr19 = iArr14[i121];
                    if (i119 < iArr19.length) {
                        iArr18[i120] = iArr19[i119];
                        i120++;
                    }
                }
                i119++;
                i115 = i120;
            }
            int i122 = i36 + 16;
            int i123 = i122;
            int i124 = 0;
            int i125 = -1;
            int i126 = 7;
            while (i122 > 0) {
                if (i122 == 6) {
                    i122--;
                }
                int i127 = i123;
                while (true) {
                    int i128 = 0;
                    while (i128 < 2) {
                        ?? r111 = r13[i127];
                        int i129 = i122 - i128;
                        ?? r112 = r111[i129];
                        if (r112 == 0) {
                            boolean z18 = i124 < i86 ? ((iArr18[i124] >>> i126) & 1) == 1 : false;
                            if ((i127 + i129) % 2 == 0) {
                                z18 = !z18;
                            }
                            if (r112 != 0) {
                                r112.f37443a = z18;
                            } else {
                                r111[i129] = new zb.e(z18, i127, i129, i38, new zb.f(gVar2, dVar));
                            }
                            i126--;
                            if (i126 == -1) {
                                i124++;
                                i126 = 7;
                            }
                        } else {
                            i122 = i122;
                            i38 = i38;
                        }
                        i128++;
                        i38 = i38;
                        i122 = i122;
                    }
                    i12 = i122;
                    i13 = i38;
                    i14 = i127 + i125;
                    if (i14 < 0 || i13 <= i14) {
                        break;
                    }
                    i38 = i13;
                    i127 = i14;
                    i122 = i12;
                }
                i123 = i14 - i125;
                i125 = -i125;
                i38 = i13;
                i122 = i12 - 2;
            }
            int i130 = i38;
            int i131 = i130 * 25;
            ac.a aVar2 = new ac.a(i131, i131);
            int i132 = 0;
            int i133 = 0;
            ?? aVar3 = new yb.a(2);
            ?? r113 = th2;
            while (i132 < i130) {
                ?? r21 = r13[i132];
                int i134 = i133 + 1;
                int length14 = r21.length;
                int i135 = 0;
                int i136 = 0;
                while (i135 < length14) {
                    ?? r114 = r21[i135];
                    int i137 = i136 + 1;
                    if (r114 != 0) {
                        r11 = aVar3;
                        r18 = r113;
                        ac.a aVar4 = new ac.a(25, 25);
                        r11.invoke(r114, aVar4);
                        r12 = r18;
                        aVar2.f530d.drawBitmap(aVar4.f529c, 25 * i136, 25 * i133, r12);
                    } else {
                        r11 = aVar3;
                        r18 = r113;
                        r12 = r18;
                    }
                    i135++;
                    r18 = r12;
                    i136 = i137;
                    i132 = i132;
                    r11 = r11;
                    i130 = i130;
                }
                r11 = aVar3;
                r18 = r113;
                i132++;
                i133 = i134;
                aVar3 = r11;
                r113 = r18;
            }
            r10 = r113;
            imageView.setImageBitmap(aVar2.f529c);
        }
        if (z10 && (clipboardManager = (ClipboardManager) activity.getSystemService("clipboard")) != null) {
            clipboardManager.setPrimaryClip(ClipData.newPlainText(str, str2));
        }
        if (this.f32719i != null) {
            cc.n nVar2 = ag.g0.f588c;
            ag.a0 a0Var = this.f32718h;
            if (a0Var != null) {
                jDoubleValue = a0Var.f565a;
            } else {
                Integer num = 1;
                jDoubleValue = (long) (num.doubleValue() * 1000);
            }
            a aVar5 = new a();
            if (jDoubleValue <= 0) {
                ((Handler) ag.g0.f588c.getValue()).post(aVar5);
            } else {
                ((Handler) ag.g0.f588c.getValue()).postDelayed(aVar5, jDoubleValue);
            }
        }
        w4 w4Var4 = this.f32751b;
        (w4Var4 != null ? w4Var4 : r10).show();
    }
}
