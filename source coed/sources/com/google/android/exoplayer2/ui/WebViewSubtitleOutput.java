package com.google.android.exoplayer2.ui;

import android.content.Context;
import android.text.Layout;
import android.text.Spanned;
import android.text.style.AbsoluteSizeSpan;
import android.text.style.BackgroundColorSpan;
import android.text.style.ForegroundColorSpan;
import android.text.style.RelativeSizeSpan;
import android.text.style.StrikethroughSpan;
import android.text.style.StyleSpan;
import android.text.style.TypefaceSpan;
import android.text.style.UnderlineSpan;
import android.util.Base64;
import android.util.SparseArray;
import android.view.MotionEvent;
import android.webkit.WebView;
import android.widget.FrameLayout;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import androidx.mediarouter.media.x;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.constant.w;
import d7.j0;
import java.util.ArrayList;
import java.util.Collections;
import java.util.HashMap;
import java.util.HashSet;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;
import q9.m0;

/* JADX INFO: loaded from: classes.dex */
final class WebViewSubtitleOutput extends FrameLayout implements SubtitleView.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final CanvasSubtitleOutput f10181a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final WebView f10182b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public List<r6.a> f10183c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public com.google.android.exoplayer2.ui.a f10184d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public float f10185e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f10186f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public float f10187g;

    /* JADX INFO: renamed from: com.google.android.exoplayer2.ui.WebViewSubtitleOutput$1, reason: invalid class name */
    class AnonymousClass1 extends WebView {
        @Override // android.webkit.WebView, android.view.View
        public final boolean onTouchEvent(MotionEvent motionEvent) {
            super.onTouchEvent(motionEvent);
            return false;
        }

        @Override // android.view.View
        public final boolean performClick() {
            super.performClick();
            return false;
        }
    }

    public static /* synthetic */ class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public static final /* synthetic */ int[] f10188a;

        static {
            int[] iArr = new int[Layout.Alignment.values().length];
            f10188a = iArr;
            try {
                iArr[Layout.Alignment.ALIGN_NORMAL.ordinal()] = 1;
            } catch (NoSuchFieldError unused) {
            }
            try {
                f10188a[Layout.Alignment.ALIGN_OPPOSITE.ordinal()] = 2;
            } catch (NoSuchFieldError unused2) {
            }
            try {
                f10188a[Layout.Alignment.ALIGN_CENTER.ordinal()] = 3;
            } catch (NoSuchFieldError unused3) {
            }
        }
    }

    public WebViewSubtitleOutput(Context context) {
        super(context, null);
        this.f10183c = Collections.EMPTY_LIST;
        this.f10184d = com.google.android.exoplayer2.ui.a.f10189g;
        this.f10185e = 0.0533f;
        this.f10186f = 0;
        this.f10187g = 0.08f;
        CanvasSubtitleOutput canvasSubtitleOutput = new CanvasSubtitleOutput(context, 0);
        this.f10181a = canvasSubtitleOutput;
        AnonymousClass1 anonymousClass1 = new AnonymousClass1(context, null);
        this.f10182b = anonymousClass1;
        anonymousClass1.setBackgroundColor(0);
        addView(canvasSubtitleOutput);
        addView(anonymousClass1);
    }

    @Override // com.google.android.exoplayer2.ui.SubtitleView.a
    public final void a(List<r6.a> list, com.google.android.exoplayer2.ui.a aVar, float f10, int i10, float f11) {
        this.f10184d = aVar;
        this.f10185e = f10;
        this.f10186f = i10;
        this.f10187g = f11;
        ArrayList arrayList = new ArrayList();
        ArrayList arrayList2 = new ArrayList();
        for (int i11 = 0; i11 < list.size(); i11++) {
            r6.a aVar2 = list.get(i11);
            if (aVar2.f32050d != null) {
                arrayList.add(aVar2);
            } else {
                arrayList2.add(aVar2);
            }
        }
        if (!this.f10183c.isEmpty() || !arrayList2.isEmpty()) {
            this.f10183c = arrayList2;
            c();
        }
        this.f10181a.a(arrayList, aVar, f10, i10, f11);
        invalidate();
    }

    public final String b(int i10, float f10) {
        float fB = j.b(i10, f10, getHeight(), (getHeight() - getPaddingTop()) - getPaddingBottom());
        if (fB == -3.4028235E38f) {
            return "unset";
        }
        Object[] objArr = {Float.valueOf(fB / getContext().getResources().getDisplayMetrics().density)};
        int i11 = j0.f21513a;
        return String.format(Locale.US, "%.2fpx", objArr);
    }

    /* JADX WARN: Code duplicated, block: B:101:0x0254  */
    /* JADX WARN: Code duplicated, block: B:102:0x0267  */
    /* JADX WARN: Code duplicated, block: B:104:0x0285 A[LOOP:2: B:103:0x0283->B:104:0x0285, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:108:0x02a8 A[LOOP:3: B:106:0x02a2->B:108:0x02a8, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:111:0x02fd  */
    /* JADX WARN: Code duplicated, block: B:113:0x0309  */
    /* JADX WARN: Code duplicated, block: B:116:0x0319  */
    /* JADX WARN: Code duplicated, block: B:118:0x031f  */
    /* JADX WARN: Code duplicated, block: B:119:0x0337  */
    /* JADX WARN: Code duplicated, block: B:121:0x033d  */
    /* JADX WARN: Code duplicated, block: B:122:0x0353  */
    /* JADX WARN: Code duplicated, block: B:124:0x0359  */
    /* JADX WARN: Code duplicated, block: B:125:0x035c  */
    /* JADX WARN: Code duplicated, block: B:127:0x0360  */
    /* JADX WARN: Code duplicated, block: B:129:0x0369  */
    /* JADX WARN: Code duplicated, block: B:130:0x036f  */
    /* JADX WARN: Code duplicated, block: B:132:0x038c  */
    /* JADX WARN: Code duplicated, block: B:134:0x0390  */
    /* JADX WARN: Code duplicated, block: B:135:0x03b0  */
    /* JADX WARN: Code duplicated, block: B:137:0x03b4  */
    /* JADX WARN: Code duplicated, block: B:139:0x03bd  */
    /* JADX WARN: Code duplicated, block: B:140:0x03cb  */
    /* JADX WARN: Code duplicated, block: B:141:0x03d1  */
    /* JADX WARN: Code duplicated, block: B:143:0x03d5  */
    /* JADX WARN: Code duplicated, block: B:145:0x03df  */
    /* JADX WARN: Code duplicated, block: B:147:0x03e2  */
    /* JADX WARN: Code duplicated, block: B:150:0x03e6  */
    /* JADX WARN: Code duplicated, block: B:151:0x03ea  */
    /* JADX WARN: Code duplicated, block: B:152:0x03ee  */
    /* JADX WARN: Code duplicated, block: B:153:0x03f2  */
    /* JADX WARN: Code duplicated, block: B:155:0x03f6  */
    /* JADX WARN: Code duplicated, block: B:157:0x03fe  */
    /* JADX WARN: Code duplicated, block: B:159:0x0401  */
    /* JADX WARN: Code duplicated, block: B:162:0x0405  */
    /* JADX WARN: Code duplicated, block: B:163:0x0409  */
    /* JADX WARN: Code duplicated, block: B:164:0x040d  */
    /* JADX WARN: Code duplicated, block: B:165:0x0411  */
    /* JADX WARN: Code duplicated, block: B:167:0x0415  */
    /* JADX WARN: Code duplicated, block: B:168:0x0419  */
    /* JADX WARN: Code duplicated, block: B:170:0x041d  */
    /* JADX WARN: Code duplicated, block: B:172:0x042e  */
    /* JADX WARN: Code duplicated, block: B:175:0x0432  */
    /* JADX WARN: Code duplicated, block: B:176:0x0438  */
    /* JADX WARN: Code duplicated, block: B:178:0x0440  */
    /* JADX WARN: Code duplicated, block: B:180:0x0443 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:181:0x0445  */
    /* JADX WARN: Code duplicated, block: B:183:0x0448  */
    /* JADX WARN: Code duplicated, block: B:184:0x044c  */
    /* JADX WARN: Code duplicated, block: B:185:0x0452  */
    /* JADX WARN: Code duplicated, block: B:186:0x0458  */
    /* JADX WARN: Code duplicated, block: B:187:0x045e  */
    /* JADX WARN: Code duplicated, block: B:190:0x046c  */
    /* JADX WARN: Code duplicated, block: B:191:0x046f  */
    /* JADX WARN: Code duplicated, block: B:194:0x0488  */
    /* JADX WARN: Code duplicated, block: B:211:0x04ae  */
    /* JADX WARN: Code duplicated, block: B:233:0x0503  */
    /* JADX WARN: Code duplicated, block: B:235:0x0513  */
    /* JADX WARN: Code duplicated, block: B:238:0x0528  */
    /* JADX WARN: Code duplicated, block: B:244:0x0558  */
    /* JADX WARN: Code duplicated, block: B:246:0x0581 A[LOOP:6: B:245:0x057f->B:246:0x0581, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:249:0x05a1 A[LOOP:7: B:248:0x059f->B:249:0x05a1, LOOP_END] */
    /* JADX WARN: Code duplicated, block: B:255:0x05d9  */
    /* JADX WARN: Code duplicated, block: B:257:0x05ed  */
    /* JADX WARN: Code duplicated, block: B:261:0x05fa  */
    /* JADX WARN: Code duplicated, block: B:265:0x0615  */
    /* JADX WARN: Code duplicated, block: B:267:0x0619 A[ADDED_TO_REGION] */
    /* JADX WARN: Code duplicated, block: B:270:0x061f  */
    /* JADX WARN: Code duplicated, block: B:272:0x0638  */
    /* JADX WARN: Code duplicated, block: B:275:0x0686  */
    /* JADX WARN: Code duplicated, block: B:277:0x0691  */
    /* JADX WARN: Code duplicated, block: B:279:0x0694  */
    /* JADX WARN: Code duplicated, block: B:280:0x0697  */
    /* JADX WARN: Code duplicated, block: B:281:0x069a  */
    /* JADX WARN: Code duplicated, block: B:283:0x06b8  */
    /* JADX WARN: Code duplicated, block: B:301:0x0535 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:54:0x0179  */
    /* JADX WARN: Code duplicated, block: B:55:0x018c  */
    /* JADX WARN: Code duplicated, block: B:58:0x019a  */
    /* JADX WARN: Code duplicated, block: B:59:0x01a1  */
    /* JADX WARN: Code duplicated, block: B:61:0x01ab  */
    /* JADX WARN: Code duplicated, block: B:63:0x01ae  */
    /* JADX WARN: Code duplicated, block: B:65:0x01b4  */
    /* JADX WARN: Code duplicated, block: B:66:0x01b9  */
    /* JADX WARN: Code duplicated, block: B:68:0x01c0 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:69:0x01c2  */
    /* JADX WARN: Code duplicated, block: B:70:0x01c5  */
    /* JADX WARN: Code duplicated, block: B:71:0x01c8  */
    /* JADX WARN: Code duplicated, block: B:74:0x01d8  */
    /* JADX WARN: Code duplicated, block: B:75:0x01db  */
    /* JADX WARN: Code duplicated, block: B:78:0x01ee  */
    /* JADX WARN: Code duplicated, block: B:80:0x01f1 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:81:0x01f3  */
    /* JADX WARN: Code duplicated, block: B:84:0x01fb A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:86:0x01fe  */
    /* JADX WARN: Code duplicated, block: B:87:0x0201 A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:94:0x020d  */
    /* JADX WARN: Code duplicated, block: B:97:0x0237  */
    /* JADX WARN: Code duplicated, block: B:99:0x024e  */
    /* JADX WARN: Instruction removed from duplicated block: B:108:0x02a8, please report this as an issue */
    public final void c() {
        String strConcat;
        String str;
        boolean z10;
        float f10;
        String str2;
        Layout.Alignment alignment;
        String str3;
        int i10;
        int i11;
        Object obj;
        int i12;
        String str4;
        int i13;
        String str5;
        String str6;
        String str7;
        CharSequence charSequence;
        float f11;
        String str8;
        Object obj2;
        Spanned spanned;
        HashSet hashSet;
        BackgroundColorSpan[] backgroundColorSpanArr;
        int length;
        int i14;
        HashMap map;
        Iterator it;
        String str9;
        SparseArray sparseArray;
        Object[] spans;
        int length2;
        int i15;
        StringBuilder sb2;
        int i16;
        int i17;
        f.a aVar;
        ArrayList arrayList;
        ArrayList arrayList2;
        int size;
        int i18;
        int size2;
        int i19;
        Object obj3;
        boolean z11;
        boolean z12;
        int i20;
        v6.d dVar;
        int i21;
        int i22;
        StringBuilder sb3;
        int i23;
        String str10;
        String strB;
        int i24;
        int style;
        String family;
        AbsoluteSizeSpan absoluteSizeSpan;
        float size3;
        String str11;
        int spanStart;
        int spanEnd;
        f.c cVar;
        f.c cVar2;
        float f12;
        char c10;
        char c11;
        String str12;
        Layout.Alignment alignment2;
        String str13;
        int i25;
        String str14;
        String str15;
        String str16;
        boolean z13;
        WebViewSubtitleOutput webViewSubtitleOutput = this;
        StringBuilder sb4 = new StringBuilder();
        String strQ = a1.h.q(webViewSubtitleOutput.f10184d.f10190a);
        String strB2 = webViewSubtitleOutput.b(webViewSubtitleOutput.f10186f, webViewSubtitleOutput.f10185e);
        Float fValueOf = Float.valueOf(1.2f);
        com.google.android.exoplayer2.ui.a aVar2 = webViewSubtitleOutput.f10184d;
        int i26 = aVar2.f10193d;
        int i27 = aVar2.f10194e;
        int i28 = 2;
        int i29 = 1;
        if (i26 == 1) {
            Object[] objArr = {a1.h.q(i27)};
            int i30 = j0.f21513a;
            strConcat = String.format(Locale.US, "1px 1px 0 %1$s, 1px -1px 0 %1$s, -1px 1px 0 %1$s, -1px -1px 0 %1$s", objArr);
        } else if (i26 == 2) {
            String strQ2 = a1.h.q(i27);
            int i31 = j0.f21513a;
            Locale locale = Locale.US;
            strConcat = "0.1em 0.12em 0.15em ".concat(strQ2);
        } else if (i26 == 3) {
            String strQ3 = a1.h.q(i27);
            int i32 = j0.f21513a;
            Locale locale2 = Locale.US;
            strConcat = "0.06em 0.08em 0.15em ".concat(strQ3);
        } else if (i26 != 4) {
            strConcat = "unset";
        } else {
            String strQ4 = a1.h.q(i27);
            int i33 = j0.f21513a;
            Locale locale3 = Locale.US;
            strConcat = "-0.05em -0.05em 0.15em ".concat(strQ4);
        }
        Object[] objArr2 = {strQ, strB2, fValueOf, strConcat};
        int i34 = j0.f21513a;
        sb4.append(String.format(Locale.US, "<body><div style='-webkit-user-select:none;position:fixed;top:0;bottom:0;left:0;right:0;color:%s;font-size:%s;line-height:%.2f;text-shadow:%s;'>", objArr2));
        HashMap map2 = new HashMap();
        String strQ5 = a1.h.q(webViewSubtitleOutput.f10184d.f10191b);
        String str17 = "background-color:";
        StringBuilder sb5 = new StringBuilder("background-color:");
        sb5.append(strQ5);
        String str18 = w.aG;
        sb5.append(w.aG);
        map2.put(".default_bg,.default_bg *", sb5.toString());
        int i35 = 0;
        while (i35 < webViewSubtitleOutput.f10183c.size()) {
            r6.a aVar3 = webViewSubtitleOutput.f10183c.get(i35);
            float f13 = aVar3.f32054h;
            int i36 = aVar3.f32053g;
            int i37 = aVar3.f32061p;
            float f14 = f13 != -3.4028235E38f ? f13 * 100.0f : 50.0f;
            int i38 = aVar3.f32055i;
            int i39 = -100;
            int i40 = i38 != i29 ? i38 != i28 ? 0 : -100 : -50;
            float f15 = aVar3.f32051e;
            if (f15 != -3.4028235E38f) {
                if (aVar3.f32052f != i29) {
                    Object[] objArr3 = new Object[i29];
                    objArr3[0] = Float.valueOf(f15 * 100.0f);
                    str = String.format(Locale.US, "%.2f%%", objArr3);
                    if (i37 == i29) {
                        i39 = -(i36 != i29 ? i36 != 2 ? 0 : -100 : -50);
                    } else {
                        i39 = i36 != i29 ? i36 != 2 ? 0 : -100 : -50;
                    }
                } else {
                    if (f15 >= 0.0f) {
                        Object[] objArr4 = new Object[i29];
                        objArr4[0] = Float.valueOf(f15 * 1.2f);
                        str = String.format(Locale.US, "%.2fem", objArr4);
                        z10 = false;
                    } else {
                        Object[] objArr5 = new Object[i29];
                        objArr5[0] = Float.valueOf(((-f15) - 1.0f) * 1.2f);
                        str = String.format(Locale.US, "%.2fem", objArr5);
                        z10 = true;
                    }
                    i39 = 0;
                }
                f10 = aVar3.j;
                if (f10 != -3.4028235E38f) {
                    Object[] objArr6 = new Object[i29];
                    objArr6[0] = Float.valueOf(f10 * 100.0f);
                    str2 = String.format(Locale.US, "%.2f%%", objArr6);
                } else {
                    str2 = "fit-content";
                }
                alignment = aVar3.f32048b;
                str3 = "start";
                if (alignment == null) {
                    str2 = str2;
                    obj = "center";
                    i12 = 1;
                    i11 = 2;
                } else {
                    i10 = a.f10188a[alignment.ordinal()];
                    if (i10 != i29) {
                        i11 = 2;
                        if (i10 != 2) {
                            obj = "center";
                        } else {
                            obj = "end";
                        }
                    } else {
                        i11 = 2;
                        obj = "start";
                    }
                    i12 = 1;
                }
                if (i37 != i12) {
                    str4 = "vertical-rl";
                } else if (i37 != i11) {
                    str4 = "horizontal-tb";
                } else {
                    str4 = "vertical-lr";
                }
                String str19 = str4;
                String strB3 = webViewSubtitleOutput.b(aVar3.f32059n, aVar3.f32060o);
                if (aVar3.f32057l) {
                    i13 = aVar3.f32058m;
                } else {
                    i13 = webViewSubtitleOutput.f10184d.f10192c;
                }
                String strQ6 = a1.h.q(i13);
                str5 = "right";
                str6 = Constant.MAP_KEY_TOP;
                if (i37 != 1) {
                    if (i37 != 2) {
                        if (z10) {
                            str6 = "bottom";
                        }
                        str5 = str6;
                        str6 = "left";
                    } else if (!z10) {
                        str5 = "left";
                    }
                } else if (z10) {
                    str5 = "left";
                }
                if (i37 != 2 || i37 == 1) {
                    str7 = "height";
                    int i41 = i39;
                    i39 = i40;
                    i40 = i41;
                } else {
                    str7 = "width";
                }
                charSequence = aVar3.f32047a;
                String str20 = str7;
                f11 = webViewSubtitleOutput.getContext().getResources().getDisplayMetrics().density;
                Pattern pattern = f.f10225a;
                int i42 = i40;
                String str21 = str;
                str8 = "";
                if (charSequence == null) {
                    obj2 = obj;
                    aVar = new f.a("", m0.f31547g);
                } else {
                    obj2 = obj;
                    if (charSequence instanceof Spanned) {
                        str8 = "";
                        spanned = (Spanned) charSequence;
                        hashSet = new HashSet();
                        backgroundColorSpanArr = (BackgroundColorSpan[]) spanned.getSpans(0, spanned.length(), BackgroundColorSpan.class);
                        length = backgroundColorSpanArr.length;
                        i14 = 0;
                        while (i14 < length) {
                            hashSet.add(Integer.valueOf(backgroundColorSpanArr[i14].getBackgroundColor()));
                            i14++;
                            backgroundColorSpanArr = backgroundColorSpanArr;
                        }
                        map = new HashMap();
                        it = hashSet.iterator();
                        while (it.hasNext()) {
                            int iIntValue = ((Integer) it.next()).intValue();
                            String strF = r.f(iIntValue, "bg_");
                            Iterator it2 = it;
                            String strD = x.d(".", strF, ",.", strF, " *");
                            String strQ7 = a1.h.q(iIntValue);
                            int i43 = j0.f21513a;
                            Locale locale4 = Locale.US;
                            map.put(strD, str17 + strQ7 + str18);
                            it = it2;
                            str3 = str3;
                        }
                        str9 = str3;
                        sparseArray = new SparseArray();
                        spans = spanned.getSpans(0, spanned.length(), Object.class);
                        i15 = 0;
                        for (length2 = spans.length; i15 < length2; length2 = i20) {
                            String str22 = str18;
                            obj3 = spans[i15];
                            String str23 = str17;
                            z11 = obj3 instanceof StrikethroughSpan;
                            String str24 = null;
                            if (z11) {
                                z12 = z11;
                                strB = "<span style='text-decoration:line-through;'>";
                            } else {
                                z12 = z11;
                                if (obj3 instanceof ForegroundColorSpan) {
                                    String strQ8 = a1.h.q(((ForegroundColorSpan) obj3).getForegroundColor());
                                    int i44 = j0.f21513a;
                                    Locale locale5 = Locale.US;
                                    strB = a0.a.b("<span style='color:", strQ8, ";'>");
                                } else {
                                    spans = spans;
                                    if (obj3 instanceof BackgroundColorSpan) {
                                        int backgroundColor = ((BackgroundColorSpan) obj3).getBackgroundColor();
                                        int i45 = j0.f21513a;
                                        Locale locale6 = Locale.US;
                                        i20 = length2;
                                        strB = q.d(backgroundColor, "<span class='bg_", "'>");
                                    } else {
                                        i20 = length2;
                                        if (obj3 instanceof v6.a) {
                                            strB = "<span style='text-combine-upright:all;'>";
                                        } else if (obj3 instanceof AbsoluteSizeSpan) {
                                            absoluteSizeSpan = (AbsoluteSizeSpan) obj3;
                                            if (absoluteSizeSpan.getDip()) {
                                                size3 = absoluteSizeSpan.getSize();
                                            } else {
                                                size3 = absoluteSizeSpan.getSize() / f11;
                                            }
                                            Object[] objArr7 = {Float.valueOf(size3)};
                                            int i46 = j0.f21513a;
                                            strB = String.format(Locale.US, "<span style='font-size:%.2fpx;'>", objArr7);
                                        } else if (obj3 instanceof RelativeSizeSpan) {
                                            Object[] objArr8 = {Float.valueOf(((RelativeSizeSpan) obj3).getSizeChange() * 100.0f)};
                                            int i47 = j0.f21513a;
                                            strB = String.format(Locale.US, "<span style='font-size:%.2f%%;'>", objArr8);
                                        } else if (obj3 instanceof TypefaceSpan) {
                                            family = ((TypefaceSpan) obj3).getFamily();
                                            if (family != null) {
                                                int i48 = j0.f21513a;
                                                Locale locale7 = Locale.US;
                                                strB = a0.a.b("<span style='font-family:\"", family, "\";'>");
                                            } else {
                                                strB = null;
                                            }
                                        } else if (obj3 instanceof StyleSpan) {
                                            style = ((StyleSpan) obj3).getStyle();
                                            if (style != 1) {
                                                strB = "<b>";
                                            } else if (style != 2) {
                                                strB = "<i>";
                                            } else if (style != 3) {
                                                strB = null;
                                            } else {
                                                strB = "<b><i>";
                                            }
                                        } else if (obj3 instanceof v6.c) {
                                            i24 = ((v6.c) obj3).f35347b;
                                            if (i24 != -1) {
                                                strB = "<ruby style='ruby-position:unset;'>";
                                            } else if (i24 != 1) {
                                                strB = "<ruby style='ruby-position:over;'>";
                                            } else if (i24 != 2) {
                                                strB = null;
                                            } else {
                                                strB = "<ruby style='ruby-position:under;'>";
                                            }
                                        } else if (obj3 instanceof UnderlineSpan) {
                                            strB = "<u>";
                                        } else if (obj3 instanceof v6.d) {
                                            dVar = (v6.d) obj3;
                                            i21 = dVar.f35348a;
                                            i22 = dVar.f35349b;
                                            sb3 = new StringBuilder();
                                            if (i22 != 1) {
                                                i23 = 2;
                                                if (i22 == 2) {
                                                    sb3.append("open ");
                                                }
                                            } else {
                                                i23 = 2;
                                                sb3.append("filled ");
                                            }
                                            if (i21 != 0) {
                                                sb3.append("none");
                                            } else if (i21 != 1) {
                                                sb3.append("circle");
                                            } else if (i21 != i23) {
                                                sb3.append("dot");
                                            } else if (i21 != 3) {
                                                sb3.append("unset");
                                            } else {
                                                sb3.append("sesame");
                                            }
                                            String string = sb3.toString();
                                            if (dVar.f35350c != 2) {
                                                str10 = "over right";
                                            } else {
                                                str10 = "under left";
                                            }
                                            Object[] objArr9 = {string, str10};
                                            int i49 = j0.f21513a;
                                            strB = String.format(Locale.US, "<span style='-webkit-text-emphasis-style:%1$s;text-emphasis-style:%1$s;-webkit-text-emphasis-position:%2$s;text-emphasis-position:%2$s;display:inline-block;'>", objArr9);
                                        } else {
                                            strB = null;
                                        }
                                    }
                                }
                                if (!z12 || (obj3 instanceof ForegroundColorSpan) || (obj3 instanceof BackgroundColorSpan) || (obj3 instanceof v6.a) || (obj3 instanceof AbsoluteSizeSpan) || (obj3 instanceof RelativeSizeSpan) || (obj3 instanceof v6.d)) {
                                    str11 = "</span>";
                                } else {
                                    if (obj3 instanceof TypefaceSpan) {
                                        if (((TypefaceSpan) obj3).getFamily() != null) {
                                            str11 = "</span>";
                                        }
                                    } else if (obj3 instanceof StyleSpan) {
                                        int style2 = ((StyleSpan) obj3).getStyle();
                                        if (style2 == 1) {
                                            str24 = "</b>";
                                        } else if (style2 == 2) {
                                            str24 = "</i>";
                                        } else if (style2 == 3) {
                                            str24 = "</i></b>";
                                        }
                                    } else if (obj3 instanceof v6.c) {
                                        str24 = "<rt>" + f.a(((v6.c) obj3).f35346a) + "</rt></ruby>";
                                    } else if (obj3 instanceof UnderlineSpan) {
                                        str24 = "</u>";
                                    }
                                    str11 = str24;
                                }
                                spanStart = spanned.getSpanStart(obj3);
                                spanEnd = spanned.getSpanEnd(obj3);
                                if (strB != null) {
                                    str11.getClass();
                                    f.b bVar = new f.b(spanStart, strB, spanEnd, str11);
                                    cVar = (f.c) sparseArray.get(spanStart);
                                    if (cVar == null) {
                                        cVar = new f.c();
                                        sparseArray.put(spanStart, cVar);
                                    }
                                    cVar.f10233a.add(bVar);
                                    cVar2 = (f.c) sparseArray.get(spanEnd);
                                    if (cVar2 == null) {
                                        cVar2 = new f.c();
                                        sparseArray.put(spanEnd, cVar2);
                                    }
                                    cVar2.f10234b.add(bVar);
                                }
                                i15++;
                                str18 = str22;
                                str17 = str23;
                                spans = spans;
                            }
                            i20 = length2;
                            if (z12) {
                                str11 = "</span>";
                            } else {
                                str11 = "</span>";
                            }
                            spanStart = spanned.getSpanStart(obj3);
                            spanEnd = spanned.getSpanEnd(obj3);
                            if (strB != null) {
                                str11.getClass();
                                f.b bVar2 = new f.b(spanStart, strB, spanEnd, str11);
                                cVar = (f.c) sparseArray.get(spanStart);
                                if (cVar == null) {
                                    cVar = new f.c();
                                    sparseArray.put(spanStart, cVar);
                                }
                                cVar.f10233a.add(bVar2);
                                cVar2 = (f.c) sparseArray.get(spanEnd);
                                if (cVar2 == null) {
                                    cVar2 = new f.c();
                                    sparseArray.put(spanEnd, cVar2);
                                }
                                cVar2.f10234b.add(bVar2);
                            }
                            i15++;
                            str18 = str22;
                            str17 = str23;
                            spans = spans;
                        }
                        str18 = str18;
                        str17 = str17;
                        sb2 = new StringBuilder(spanned.length());
                        i16 = 0;
                        i17 = 0;
                        while (i16 < sparseArray.size()) {
                            int iKeyAt = sparseArray.keyAt(i16);
                            sb2.append(f.a(spanned.subSequence(i17, iKeyAt)));
                            f.c cVar3 = (f.c) sparseArray.get(iKeyAt);
                            ArrayList arrayList3 = cVar3.f10234b;
                            arrayList = cVar3.f10233a;
                            int i50 = i16;
                            Collections.sort(arrayList3, f.b.f10228f);
                            arrayList2 = cVar3.f10234b;
                            size = arrayList2.size();
                            i18 = 0;
                            while (i18 < size) {
                                Object obj4 = arrayList2.get(i18);
                                i18++;
                                sb2.append(((f.b) obj4).f10232d);
                                arrayList2 = arrayList2;
                            }
                            Collections.sort(arrayList, f.b.f10227e);
                            size2 = arrayList.size();
                            i19 = 0;
                            while (i19 < size2) {
                                Object obj5 = arrayList.get(i19);
                                i19++;
                                sb2.append(((f.b) obj5).f10231c);
                            }
                            i16 = i50 + 1;
                            i17 = iKeyAt;
                        }
                        sb2.append(f.a(spanned.subSequence(i17, spanned.length())));
                        aVar = new f.a(sb2.toString(), map);
                    } else {
                        aVar = new f.a(f.a(charSequence), m0.f31547g);
                    }
                    for (String str25 : map2.keySet()) {
                        str16 = (String) map2.put(str25, (String) map2.get(str25));
                        if (str16 != null || str16.equals(map2.get(str25))) {
                            z13 = true;
                        } else {
                            z13 = false;
                        }
                        d7.a.d(z13);
                    }
                    Integer numValueOf = Integer.valueOf(i35);
                    Float fValueOf2 = Float.valueOf(f14);
                    Integer numValueOf2 = Integer.valueOf(i42);
                    Integer numValueOf3 = Integer.valueOf(i39);
                    f12 = aVar3.f32062q;
                    if (f12 != 0.0f) {
                        c10 = 1;
                        if (i37 != 2 || i37 == 1) {
                            str15 = "skewY";
                        } else {
                            str15 = "skewX";
                        }
                        c11 = 0;
                        Object[] objArr10 = {str15, Float.valueOf(f12)};
                        int i51 = j0.f21513a;
                        str12 = String.format(Locale.US, "%s(%.2fdeg)", objArr10);
                    } else {
                        c10 = 1;
                        c11 = 0;
                        str12 = str8;
                    }
                    Object[] objArr11 = new Object[14];
                    objArr11[c11] = numValueOf;
                    objArr11[c10] = str6;
                    objArr11[2] = fValueOf2;
                    objArr11[3] = str5;
                    objArr11[4] = str21;
                    objArr11[5] = str20;
                    objArr11[6] = str2;
                    objArr11[7] = obj2;
                    objArr11[8] = str19;
                    objArr11[9] = strB3;
                    objArr11[10] = strQ6;
                    objArr11[11] = numValueOf2;
                    objArr11[12] = numValueOf3;
                    objArr11[13] = str12;
                    sb4.append(String.format(Locale.US, "<div style='position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;'>", objArr11));
                    sb4.append("<span class='default_bg'>");
                    alignment2 = aVar3.f32049c;
                    str13 = aVar.f10226a;
                    if (alignment2 != null) {
                        i25 = a.f10188a[alignment2.ordinal()];
                        if (i25 != 1) {
                            str14 = str9;
                        } else if (i25 != 2) {
                            str14 = "center";
                        } else {
                            str14 = "end";
                        }
                        sb4.append("<span style='display:inline-block; text-align:" + str14 + ";'>");
                        sb4.append(str13);
                        sb4.append("</span>");
                    } else {
                        sb4.append(str13);
                    }
                    sb4.append("</span></div>");
                    i35++;
                    str18 = str18;
                    str17 = str17;
                    i28 = 2;
                    i29 = 1;
                    webViewSubtitleOutput = this;
                }
                str9 = "start";
                while (r0.hasNext()) {
                    str16 = (String) map2.put(str25, (String) map2.get(str25));
                    if (str16 != null) {
                        z13 = true;
                    } else {
                        z13 = true;
                    }
                    d7.a.d(z13);
                }
                Integer numValueOf4 = Integer.valueOf(i35);
                Float fValueOf3 = Float.valueOf(f14);
                Integer numValueOf5 = Integer.valueOf(i42);
                Integer numValueOf6 = Integer.valueOf(i39);
                f12 = aVar3.f32062q;
                if (f12 != 0.0f) {
                    c10 = 1;
                    if (i37 != 2) {
                        str15 = "skewY";
                    } else {
                        str15 = "skewY";
                    }
                    c11 = 0;
                    Object[] objArr12 = {str15, Float.valueOf(f12)};
                    int i52 = j0.f21513a;
                    str12 = String.format(Locale.US, "%s(%.2fdeg)", objArr12);
                } else {
                    c10 = 1;
                    c11 = 0;
                    str12 = str8;
                }
                Object[] objArr13 = new Object[14];
                objArr13[c11] = numValueOf4;
                objArr13[c10] = str6;
                objArr13[2] = fValueOf3;
                objArr13[3] = str5;
                objArr13[4] = str21;
                objArr13[5] = str20;
                objArr13[6] = str2;
                objArr13[7] = obj2;
                objArr13[8] = str19;
                objArr13[9] = strB3;
                objArr13[10] = strQ6;
                objArr13[11] = numValueOf5;
                objArr13[12] = numValueOf6;
                objArr13[13] = str12;
                sb4.append(String.format(Locale.US, "<div style='position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;'>", objArr13));
                sb4.append("<span class='default_bg'>");
                alignment2 = aVar3.f32049c;
                str13 = aVar.f10226a;
                if (alignment2 != null) {
                    i25 = a.f10188a[alignment2.ordinal()];
                    if (i25 != 1) {
                        str14 = str9;
                    } else if (i25 != 2) {
                        str14 = "center";
                    } else {
                        str14 = "end";
                    }
                    sb4.append("<span style='display:inline-block; text-align:" + str14 + ";'>");
                    sb4.append(str13);
                    sb4.append("</span>");
                } else {
                    sb4.append(str13);
                }
                sb4.append("</span></div>");
                i35++;
                str18 = str18;
                str17 = str17;
                i28 = 2;
                i29 = 1;
                webViewSubtitleOutput = this;
            } else {
                Object[] objArr14 = new Object[i29];
                objArr14[0] = Float.valueOf((1.0f - webViewSubtitleOutput.f10187g) * 100.0f);
                str = String.format(Locale.US, "%.2f%%", objArr14);
            }
            z10 = false;
            f10 = aVar3.j;
            if (f10 != -3.4028235E38f) {
                Object[] objArr15 = new Object[i29];
                objArr15[0] = Float.valueOf(f10 * 100.0f);
                str2 = String.format(Locale.US, "%.2f%%", objArr15);
            } else {
                str2 = "fit-content";
            }
            alignment = aVar3.f32048b;
            str3 = "start";
            if (alignment == null) {
                str2 = str2;
                obj = "center";
                i12 = 1;
                i11 = 2;
            } else {
                i10 = a.f10188a[alignment.ordinal()];
                if (i10 != i29) {
                    i11 = 2;
                    if (i10 != 2) {
                        obj = "center";
                    } else {
                        obj = "end";
                    }
                } else {
                    i11 = 2;
                    obj = "start";
                }
                i12 = 1;
            }
            if (i37 != i12) {
                str4 = "vertical-rl";
            } else if (i37 != i11) {
                str4 = "horizontal-tb";
            } else {
                str4 = "vertical-lr";
            }
            String str110 = str4;
            String strB4 = webViewSubtitleOutput.b(aVar3.f32059n, aVar3.f32060o);
            if (aVar3.f32057l) {
                i13 = aVar3.f32058m;
            } else {
                i13 = webViewSubtitleOutput.f10184d.f10192c;
            }
            String strQ9 = a1.h.q(i13);
            str5 = "right";
            str6 = Constant.MAP_KEY_TOP;
            if (i37 != 1) {
                if (i37 != 2) {
                    if (z10) {
                        str6 = "bottom";
                    }
                    str5 = str6;
                    str6 = "left";
                } else if (!z10) {
                    str5 = "left";
                }
            } else if (z10) {
                str5 = "left";
            }
            if (i37 != 2) {
                str7 = "height";
                int i410 = i39;
                i39 = i40;
                i40 = i410;
            } else {
                str7 = "height";
                int i411 = i39;
                i39 = i40;
                i40 = i411;
            }
            charSequence = aVar3.f32047a;
            String str26 = str7;
            f11 = webViewSubtitleOutput.getContext().getResources().getDisplayMetrics().density;
            Pattern pattern2 = f.f10225a;
            int i412 = i40;
            String str27 = str;
            str8 = "";
            if (charSequence == null) {
                obj2 = obj;
                aVar = new f.a("", m0.f31547g);
            } else {
                obj2 = obj;
                if (charSequence instanceof Spanned) {
                    aVar = new f.a(f.a(charSequence), m0.f31547g);
                } else {
                    str8 = "";
                    spanned = (Spanned) charSequence;
                    hashSet = new HashSet();
                    backgroundColorSpanArr = (BackgroundColorSpan[]) spanned.getSpans(0, spanned.length(), BackgroundColorSpan.class);
                    length = backgroundColorSpanArr.length;
                    i14 = 0;
                    while (i14 < length) {
                        hashSet.add(Integer.valueOf(backgroundColorSpanArr[i14].getBackgroundColor()));
                        i14++;
                        backgroundColorSpanArr = backgroundColorSpanArr;
                    }
                    map = new HashMap();
                    it = hashSet.iterator();
                    while (it.hasNext()) {
                        int iIntValue2 = ((Integer) it.next()).intValue();
                        String strF2 = r.f(iIntValue2, "bg_");
                        Iterator it3 = it;
                        String strD2 = x.d(".", strF2, ",.", strF2, " *");
                        String strQ10 = a1.h.q(iIntValue2);
                        int i413 = j0.f21513a;
                        Locale locale8 = Locale.US;
                        map.put(strD2, str17 + strQ10 + str18);
                        it = it3;
                        str3 = str3;
                    }
                    str9 = str3;
                    sparseArray = new SparseArray();
                    spans = spanned.getSpans(0, spanned.length(), Object.class);
                    i15 = 0;
                    while (i15 < length2) {
                        String str28 = str18;
                        obj3 = spans[i15];
                        String str29 = str17;
                        z11 = obj3 instanceof StrikethroughSpan;
                        String str210 = null;
                        if (z11) {
                            z12 = z11;
                            strB = "<span style='text-decoration:line-through;'>";
                        } else {
                            z12 = z11;
                            if (obj3 instanceof ForegroundColorSpan) {
                                String strQ11 = a1.h.q(((ForegroundColorSpan) obj3).getForegroundColor());
                                int i414 = j0.f21513a;
                                Locale locale9 = Locale.US;
                                strB = a0.a.b("<span style='color:", strQ11, ";'>");
                            } else {
                                spans = spans;
                                if (obj3 instanceof BackgroundColorSpan) {
                                    int backgroundColor2 = ((BackgroundColorSpan) obj3).getBackgroundColor();
                                    int i415 = j0.f21513a;
                                    Locale locale10 = Locale.US;
                                    i20 = length2;
                                    strB = q.d(backgroundColor2, "<span class='bg_", "'>");
                                } else {
                                    i20 = length2;
                                    if (obj3 instanceof v6.a) {
                                        strB = "<span style='text-combine-upright:all;'>";
                                    } else if (obj3 instanceof AbsoluteSizeSpan) {
                                        absoluteSizeSpan = (AbsoluteSizeSpan) obj3;
                                        if (absoluteSizeSpan.getDip()) {
                                            size3 = absoluteSizeSpan.getSize();
                                        } else {
                                            size3 = absoluteSizeSpan.getSize() / f11;
                                        }
                                        Object[] objArr16 = {Float.valueOf(size3)};
                                        int i416 = j0.f21513a;
                                        strB = String.format(Locale.US, "<span style='font-size:%.2fpx;'>", objArr16);
                                    } else if (obj3 instanceof RelativeSizeSpan) {
                                        Object[] objArr17 = {Float.valueOf(((RelativeSizeSpan) obj3).getSizeChange() * 100.0f)};
                                        int i417 = j0.f21513a;
                                        strB = String.format(Locale.US, "<span style='font-size:%.2f%%;'>", objArr17);
                                    } else if (obj3 instanceof TypefaceSpan) {
                                        family = ((TypefaceSpan) obj3).getFamily();
                                        if (family != null) {
                                            int i418 = j0.f21513a;
                                            Locale locale11 = Locale.US;
                                            strB = a0.a.b("<span style='font-family:\"", family, "\";'>");
                                        } else {
                                            strB = null;
                                        }
                                    } else if (obj3 instanceof StyleSpan) {
                                        style = ((StyleSpan) obj3).getStyle();
                                        if (style != 1) {
                                            strB = "<b>";
                                        } else if (style != 2) {
                                            strB = "<i>";
                                        } else if (style != 3) {
                                            strB = null;
                                        } else {
                                            strB = "<b><i>";
                                        }
                                    } else if (obj3 instanceof v6.c) {
                                        i24 = ((v6.c) obj3).f35347b;
                                        if (i24 != -1) {
                                            strB = "<ruby style='ruby-position:unset;'>";
                                        } else if (i24 != 1) {
                                            strB = "<ruby style='ruby-position:over;'>";
                                        } else if (i24 != 2) {
                                            strB = null;
                                        } else {
                                            strB = "<ruby style='ruby-position:under;'>";
                                        }
                                    } else if (obj3 instanceof UnderlineSpan) {
                                        strB = "<u>";
                                    } else if (obj3 instanceof v6.d) {
                                        dVar = (v6.d) obj3;
                                        i21 = dVar.f35348a;
                                        i22 = dVar.f35349b;
                                        sb3 = new StringBuilder();
                                        if (i22 != 1) {
                                            i23 = 2;
                                            if (i22 == 2) {
                                                sb3.append("open ");
                                            }
                                        } else {
                                            i23 = 2;
                                            sb3.append("filled ");
                                        }
                                        if (i21 != 0) {
                                            sb3.append("none");
                                        } else if (i21 != 1) {
                                            sb3.append("circle");
                                        } else if (i21 != i23) {
                                            sb3.append("dot");
                                        } else if (i21 != 3) {
                                            sb3.append("unset");
                                        } else {
                                            sb3.append("sesame");
                                        }
                                        String string2 = sb3.toString();
                                        if (dVar.f35350c != 2) {
                                            str10 = "over right";
                                        } else {
                                            str10 = "under left";
                                        }
                                        Object[] objArr18 = {string2, str10};
                                        int i419 = j0.f21513a;
                                        strB = String.format(Locale.US, "<span style='-webkit-text-emphasis-style:%1$s;text-emphasis-style:%1$s;-webkit-text-emphasis-position:%2$s;text-emphasis-position:%2$s;display:inline-block;'>", objArr18);
                                    } else {
                                        strB = null;
                                    }
                                }
                            }
                            if (z12) {
                                str11 = "</span>";
                            } else {
                                str11 = "</span>";
                            }
                            spanStart = spanned.getSpanStart(obj3);
                            spanEnd = spanned.getSpanEnd(obj3);
                            if (strB != null) {
                                str11.getClass();
                                f.b bVar3 = new f.b(spanStart, strB, spanEnd, str11);
                                cVar = (f.c) sparseArray.get(spanStart);
                                if (cVar == null) {
                                    cVar = new f.c();
                                    sparseArray.put(spanStart, cVar);
                                }
                                cVar.f10233a.add(bVar3);
                                cVar2 = (f.c) sparseArray.get(spanEnd);
                                if (cVar2 == null) {
                                    cVar2 = new f.c();
                                    sparseArray.put(spanEnd, cVar2);
                                }
                                cVar2.f10234b.add(bVar3);
                            }
                            i15++;
                            str18 = str28;
                            str17 = str29;
                            spans = spans;
                        }
                        i20 = length2;
                        if (z12) {
                            str11 = "</span>";
                        } else {
                            str11 = "</span>";
                        }
                        spanStart = spanned.getSpanStart(obj3);
                        spanEnd = spanned.getSpanEnd(obj3);
                        if (strB != null) {
                            str11.getClass();
                            f.b bVar4 = new f.b(spanStart, strB, spanEnd, str11);
                            cVar = (f.c) sparseArray.get(spanStart);
                            if (cVar == null) {
                                cVar = new f.c();
                                sparseArray.put(spanStart, cVar);
                            }
                            cVar.f10233a.add(bVar4);
                            cVar2 = (f.c) sparseArray.get(spanEnd);
                            if (cVar2 == null) {
                                cVar2 = new f.c();
                                sparseArray.put(spanEnd, cVar2);
                            }
                            cVar2.f10234b.add(bVar4);
                        }
                        i15++;
                        str18 = str28;
                        str17 = str29;
                        spans = spans;
                    }
                    str18 = str18;
                    str17 = str17;
                    sb2 = new StringBuilder(spanned.length());
                    i16 = 0;
                    i17 = 0;
                    while (i16 < sparseArray.size()) {
                        int iKeyAt2 = sparseArray.keyAt(i16);
                        sb2.append(f.a(spanned.subSequence(i17, iKeyAt2)));
                        f.c cVar4 = (f.c) sparseArray.get(iKeyAt2);
                        ArrayList arrayList4 = cVar4.f10234b;
                        arrayList = cVar4.f10233a;
                        int i53 = i16;
                        Collections.sort(arrayList4, f.b.f10228f);
                        arrayList2 = cVar4.f10234b;
                        size = arrayList2.size();
                        i18 = 0;
                        while (i18 < size) {
                            Object obj6 = arrayList2.get(i18);
                            i18++;
                            sb2.append(((f.b) obj6).f10232d);
                            arrayList2 = arrayList2;
                        }
                        Collections.sort(arrayList, f.b.f10227e);
                        size2 = arrayList.size();
                        i19 = 0;
                        while (i19 < size2) {
                            Object obj7 = arrayList.get(i19);
                            i19++;
                            sb2.append(((f.b) obj7).f10231c);
                        }
                        i16 = i53 + 1;
                        i17 = iKeyAt2;
                    }
                    sb2.append(f.a(spanned.subSequence(i17, spanned.length())));
                    aVar = new f.a(sb2.toString(), map);
                }
                while (r0.hasNext()) {
                    str16 = (String) map2.put(str25, (String) map2.get(str25));
                    if (str16 != null) {
                        z13 = true;
                    } else {
                        z13 = true;
                    }
                    d7.a.d(z13);
                }
                Integer numValueOf7 = Integer.valueOf(i35);
                Float fValueOf4 = Float.valueOf(f14);
                Integer numValueOf8 = Integer.valueOf(i412);
                Integer numValueOf9 = Integer.valueOf(i39);
                f12 = aVar3.f32062q;
                if (f12 != 0.0f) {
                    c10 = 1;
                    if (i37 != 2) {
                        str15 = "skewY";
                    } else {
                        str15 = "skewY";
                    }
                    c11 = 0;
                    Object[] objArr19 = {str15, Float.valueOf(f12)};
                    int i54 = j0.f21513a;
                    str12 = String.format(Locale.US, "%s(%.2fdeg)", objArr19);
                } else {
                    c10 = 1;
                    c11 = 0;
                    str12 = str8;
                }
                Object[] objArr110 = new Object[14];
                objArr110[c11] = numValueOf7;
                objArr110[c10] = str6;
                objArr110[2] = fValueOf4;
                objArr110[3] = str5;
                objArr110[4] = str27;
                objArr110[5] = str26;
                objArr110[6] = str2;
                objArr110[7] = obj2;
                objArr110[8] = str110;
                objArr110[9] = strB4;
                objArr110[10] = strQ9;
                objArr110[11] = numValueOf8;
                objArr110[12] = numValueOf9;
                objArr110[13] = str12;
                sb4.append(String.format(Locale.US, "<div style='position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;'>", objArr110));
                sb4.append("<span class='default_bg'>");
                alignment2 = aVar3.f32049c;
                str13 = aVar.f10226a;
                if (alignment2 != null) {
                    i25 = a.f10188a[alignment2.ordinal()];
                    if (i25 != 1) {
                        str14 = str9;
                    } else if (i25 != 2) {
                        str14 = "center";
                    } else {
                        str14 = "end";
                    }
                    sb4.append("<span style='display:inline-block; text-align:" + str14 + ";'>");
                    sb4.append(str13);
                    sb4.append("</span>");
                } else {
                    sb4.append(str13);
                }
                sb4.append("</span></div>");
                i35++;
                str18 = str18;
                str17 = str17;
                i28 = 2;
                i29 = 1;
                webViewSubtitleOutput = this;
            }
            str9 = "start";
            while (r0.hasNext()) {
                str16 = (String) map2.put(str25, (String) map2.get(str25));
                if (str16 != null) {
                    z13 = true;
                } else {
                    z13 = true;
                }
                d7.a.d(z13);
            }
            Integer numValueOf10 = Integer.valueOf(i35);
            Float fValueOf5 = Float.valueOf(f14);
            Integer numValueOf11 = Integer.valueOf(i412);
            Integer numValueOf12 = Integer.valueOf(i39);
            f12 = aVar3.f32062q;
            if (f12 != 0.0f) {
                c10 = 1;
                if (i37 != 2) {
                    str15 = "skewY";
                } else {
                    str15 = "skewY";
                }
                c11 = 0;
                Object[] objArr111 = {str15, Float.valueOf(f12)};
                int i55 = j0.f21513a;
                str12 = String.format(Locale.US, "%s(%.2fdeg)", objArr111);
            } else {
                c10 = 1;
                c11 = 0;
                str12 = str8;
            }
            Object[] objArr112 = new Object[14];
            objArr112[c11] = numValueOf10;
            objArr112[c10] = str6;
            objArr112[2] = fValueOf5;
            objArr112[3] = str5;
            objArr112[4] = str27;
            objArr112[5] = str26;
            objArr112[6] = str2;
            objArr112[7] = obj2;
            objArr112[8] = str110;
            objArr112[9] = strB4;
            objArr112[10] = strQ9;
            objArr112[11] = numValueOf11;
            objArr112[12] = numValueOf12;
            objArr112[13] = str12;
            sb4.append(String.format(Locale.US, "<div style='position:absolute;z-index:%s;%s:%.2f%%;%s:%s;%s:%s;text-align:%s;writing-mode:%s;font-size:%s;background-color:%s;transform:translate(%s%%,%s%%)%s;'>", objArr112));
            sb4.append("<span class='default_bg'>");
            alignment2 = aVar3.f32049c;
            str13 = aVar.f10226a;
            if (alignment2 != null) {
                i25 = a.f10188a[alignment2.ordinal()];
                if (i25 != 1) {
                    str14 = str9;
                } else if (i25 != 2) {
                    str14 = "center";
                } else {
                    str14 = "end";
                }
                sb4.append("<span style='display:inline-block; text-align:" + str14 + ";'>");
                sb4.append(str13);
                sb4.append("</span>");
            } else {
                sb4.append(str13);
            }
            sb4.append("</span></div>");
            i35++;
            str18 = str18;
            str17 = str17;
            i28 = 2;
            i29 = 1;
            webViewSubtitleOutput = this;
        }
        sb4.append("</div></body></html>");
        StringBuilder sb6 = new StringBuilder("<html><head><style>");
        for (String str30 : map2.keySet()) {
            sb6.append(str30);
            sb6.append("{");
            sb6.append((String) map2.get(str30));
            sb6.append("}");
        }
        sb6.append("</style></head>");
        sb4.insert(0, sb6.toString());
        this.f10182b.loadData(Base64.encodeToString(sb4.toString().getBytes(p9.c.f30913c), 1), "text/html", "base64");
    }

    @Override // android.widget.FrameLayout, android.view.ViewGroup, android.view.View
    public final void onLayout(boolean z10, int i10, int i11, int i12, int i13) {
        super.onLayout(z10, i10, i11, i12, i13);
        if (!z10 || this.f10183c.isEmpty()) {
            return;
        }
        c();
    }
}
