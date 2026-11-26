package xg;

import ag.h0;
import android.text.Html;
import android.text.Spanned;
import cc.r;
import dc.s;
import java.io.IOException;
import java.io.StringReader;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.List;
import kotlin.jvm.internal.a0;
import kotlin.jvm.internal.l;
import kotlin.jvm.internal.w;
import kotlin.jvm.internal.z;
import xc.k;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class j implements f {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final xc.g f36912a = new xc.g("\\s+");

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final xc.g f36913b = new xc.g("<c\\.[^>]*>");

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final xc.g f36914c = new xc.g("<v ([^>]+)>");

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final xc.g f36915d = new xc.g("<ruby>.*?</ruby>");

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Float f36916a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f36917b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public Float f36918c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public Integer f36919d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public Float f36920e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public String f36921f;

        public a() {
            this(0);
        }

        public a(int i10) {
            this.f36916a = null;
            this.f36917b = 17;
            this.f36918c = null;
            this.f36919d = null;
            this.f36920e = null;
            this.f36921f = null;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof a)) {
                return false;
            }
            a aVar = (a) obj;
            return l.a(this.f36916a, aVar.f36916a) && this.f36917b == aVar.f36917b && l.a(this.f36918c, aVar.f36918c) && l.a(this.f36919d, aVar.f36919d) && l.a(this.f36920e, aVar.f36920e) && l.a(this.f36921f, aVar.f36921f);
        }

        public final int hashCode() {
            Float f10 = this.f36916a;
            int iHashCode = (((f10 == null ? 0 : f10.hashCode()) * 31) + this.f36917b) * 31;
            Float f11 = this.f36918c;
            int iHashCode2 = (iHashCode + (f11 == null ? 0 : f11.hashCode())) * 31;
            Integer num = this.f36919d;
            int iHashCode3 = (iHashCode2 + (num == null ? 0 : num.hashCode())) * 31;
            Float f12 = this.f36920e;
            int iHashCode4 = (iHashCode3 + (f12 == null ? 0 : f12.hashCode())) * 31;
            String str = this.f36921f;
            return iHashCode4 + (str != null ? str.hashCode() : 0);
        }

        public final String toString() {
            return "CueSettings(position=" + this.f36916a + ", align=" + this.f36917b + ", linePercent=" + this.f36918c + ", lineNumber=" + this.f36919d + ", size=" + this.f36920e + ", vertical=" + this.f36921f + ")";
        }
    }

    public static long c(String str) {
        String strN;
        String strN2;
        List listX = n.X(str, new String[]{":"}, 0, 6);
        int size = listX.size();
        String str2 = "0";
        if (size == 2) {
            String str3 = (String) listX.get(0);
            List listX2 = n.X((String) listX.get(1), new String[]{"."}, 0, 6);
            Object obj = listX2.get(0);
            String str4 = (String) s.e0(1, listX2);
            if (str4 != null && (strN = n.N(str4)) != null) {
                str2 = strN;
            }
            return h0.t(Integer.valueOf(h0.A(0, str3))) + ((long) (Integer.valueOf(h0.A(0, (String) obj)).doubleValue() * 1000)) + ((long) h0.A(0, str2));
        }
        if (size != 3) {
            return 0L;
        }
        String str5 = (String) listX.get(0);
        String str6 = (String) listX.get(1);
        List listX3 = n.X((String) listX.get(2), new String[]{"."}, 0, 6);
        Object obj2 = listX3.get(0);
        String str7 = (String) s.e0(1, listX3);
        if (str7 != null && (strN2 = n.N(str7)) != null) {
            str2 = strN2;
        }
        return h0.t(Integer.valueOf(h0.A(0, str6))) + h0.s(Integer.valueOf(h0.A(0, str5))) + ((long) (Integer.valueOf(h0.A(0, (String) obj2)).doubleValue() * 1000)) + ((long) h0.A(0, str2));
    }

    public static List d(ArrayList arrayList, a aVar) {
        float f10;
        float f11;
        String strH0 = s.h0(arrayList, "\n", null, null, null, 62);
        float fIntValue = 0.85f;
        if (aVar != null) {
            Float f12 = aVar.f36918c;
            if (f12 != null) {
                fIntValue = f12.floatValue();
            } else {
                Integer num = aVar.f36919d;
                if (num != null) {
                    fIntValue = num.intValue() < 0 ? (aVar.f36919d.intValue() * 0.05f) + 1.0f : aVar.f36919d.intValue() * 0.05f;
                    if (fIntValue < 0.0f) {
                        fIntValue = 0.0f;
                    } else if (fIntValue > 1.0f) {
                        fIntValue = 1.0f;
                    }
                }
            }
            f10 = fIntValue;
        } else {
            f10 = 0.85f;
        }
        float fFloatValue = 0.5f;
        if (aVar != null) {
            Float f13 = aVar.f36916a;
            if (f13 != null) {
                fFloatValue = f13.floatValue();
            } else {
                int i10 = aVar.f36917b;
                if (i10 == 8388611) {
                    fFloatValue = 0.1f;
                } else if (i10 == 8388613) {
                    fFloatValue = 0.9f;
                }
            }
            f11 = fFloatValue;
        } else {
            f11 = 0.5f;
        }
        return Collections.singletonList(new e(strH0, f10, f11, aVar != null ? aVar.f36917b : 17, aVar != null ? aVar.f36919d : null));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // xg.f
    public final void a(StringReader stringReader, final xg.a aVar) throws IOException {
        final w wVar = new w();
        final w wVar2 = new w();
        final ArrayList arrayList = new ArrayList();
        final z zVar = new z();
        final z zVar2 = new z();
        final a0 a0Var = new a0();
        nc.f.a(stringReader, new pc.l(arrayList, this, a0Var, aVar, zVar, zVar2, wVar2) { // from class: xg.h

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ ArrayList f36905b;

            /* JADX INFO: renamed from: c, reason: collision with root package name */
            public final /* synthetic */ a0 f36906c;

            /* JADX INFO: renamed from: d, reason: collision with root package name */
            public final /* synthetic */ a f36907d;

            /* JADX INFO: renamed from: e, reason: collision with root package name */
            public final /* synthetic */ z f36908e;

            /* JADX INFO: renamed from: f, reason: collision with root package name */
            public final /* synthetic */ z f36909f;

            /* JADX INFO: renamed from: g, reason: collision with root package name */
            public final /* synthetic */ w f36910g;

            {
                this.f36906c = a0Var;
                this.f36907d = aVar;
                this.f36908e = zVar;
                this.f36909f = zVar2;
                this.f36910g = wVar2;
            }

            /* JADX WARN: Can't fix incorrect switch cases order, some code will duplicate */
            /* JADX WARN: Code duplicated, block: B:52:0x014b  */
            /* JADX WARN: Code duplicated, block: B:56:0x0158  */
            /* JADX WARN: Code duplicated, block: B:60:0x0165  */
            /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
            /* JADX WARN: Multi-variable type inference failed */
            /* JADX WARN: Type inference failed for: r6v4, types: [T, xg.j$a] */
            @Override // pc.l
            public final Object invoke(Object obj) {
                int i10;
                String str;
                String str2 = (String) obj;
                w wVar3 = this.f36904a;
                if (!wVar3.f27027a && xc.l.w(str2, "WEBVTT", false)) {
                    wVar3.f27027a = true;
                } else if (!xc.l.w(str2, "NOTE", false)) {
                    boolean zJ = n.J(str2);
                    ArrayList arrayList2 = this.f36905b;
                    a0 a0Var2 = this.f36906c;
                    z zVar3 = this.f36908e;
                    z zVar4 = this.f36909f;
                    w wVar4 = this.f36910g;
                    if (zJ) {
                        if (!arrayList2.isEmpty()) {
                            this.f36907d.invoke(Long.valueOf(zVar3.f27030a), Long.valueOf(zVar4.f27030a), j.d(arrayList2, (j.a) a0Var2.f27018a));
                        }
                        arrayList2.clear();
                        a0Var2.f27018a = null;
                        wVar4.f27027a = false;
                        zVar3.f27030a = 0L;
                        zVar4.f27030a = 0L;
                    } else if (n.y(str2, "-->", false)) {
                        wVar4.f27027a = false;
                        List listX = n.X(str2, new String[]{"-->"}, 0, 6);
                        if (listX.size() >= 2) {
                            zVar3.f27030a = j.c(n.l0((String) listX.get(0)).toString());
                            String string = n.l0((String) listX.get(1)).toString();
                            xc.g gVar = j.f36912a;
                            List listC = gVar.c(2, string);
                            zVar4.f27030a = j.c((String) listC.get(0));
                            if (listC.size() > 1) {
                                String str3 = (String) listC.get(1);
                                ?? aVar2 = new j.a(0);
                                Iterator it = gVar.c(0, str3).iterator();
                                while (it.hasNext()) {
                                    List listX2 = n.X((String) it.next(), new String[]{":"}, 0, 6);
                                    if (listX2.size() == 2) {
                                        String str4 = (String) listX2.get(0);
                                        String str5 = (String) listX2.get(1);
                                        switch (str4.hashCode()) {
                                            case -1984141450:
                                                if (str4.equals("vertical")) {
                                                    aVar2.f36921f = str5;
                                                }
                                                break;
                                            case 3321844:
                                                if (str4.equals("line")) {
                                                    if (!xc.l.q(str5, "%", false)) {
                                                        aVar2.f36919d = k.n(10, str5);
                                                    } else {
                                                        Float fM = k.m(n.S(str5, "%"));
                                                        aVar2.f36918c = fM != null ? Float.valueOf(fM.floatValue() / 100.0f) : null;
                                                    }
                                                }
                                                break;
                                            case 3530753:
                                                if (str4.equals("size")) {
                                                    Float fM2 = k.m(n.S(str5, "%"));
                                                    aVar2.f36920e = fM2 != null ? Float.valueOf(fM2.floatValue() / 100.0f) : null;
                                                }
                                                break;
                                            case 92903173:
                                                if (str4.equals("align")) {
                                                    switch (str5.hashCode()) {
                                                        case -1364013995:
                                                            str = "center";
                                                            str5.equals(str);
                                                            i10 = 17;
                                                            break;
                                                        case -1074341483:
                                                            str = "middle";
                                                            str5.equals(str);
                                                            i10 = 17;
                                                            break;
                                                        case 100571:
                                                            if (!str5.equals("end")) {
                                                                i10 = 17;
                                                            } else {
                                                                i10 = 8388613;
                                                            }
                                                            break;
                                                        case 3317767:
                                                            if (!str5.equals("left")) {
                                                                i10 = 17;
                                                            } else {
                                                                i10 = 8388611;
                                                            }
                                                            break;
                                                        case 108511772:
                                                            if (!str5.equals("right")) {
                                                                i10 = 17;
                                                            } else {
                                                                i10 = 8388613;
                                                            }
                                                            break;
                                                        case 109757538:
                                                            if (!str5.equals("start")) {
                                                                i10 = 17;
                                                            } else {
                                                                i10 = 8388611;
                                                            }
                                                            break;
                                                        default:
                                                            i10 = 17;
                                                            break;
                                                    }
                                                    aVar2.f36917b = i10;
                                                }
                                                break;
                                            case 747804969:
                                                if (str4.equals("position")) {
                                                    Float fM3 = k.m(n.S(n.i0(str5, ","), "%"));
                                                    aVar2.f36916a = fM3 != null ? Float.valueOf(fM3.floatValue() / 100.0f) : null;
                                                }
                                                break;
                                        }
                                    }
                                }
                                a0Var2.f27018a = aVar2;
                            }
                        }
                    } else if (n.y(str2, "-->", false) || !wVar4.f27027a) {
                        if (!wVar3.f27027a) {
                            wVar3.f27027a = true;
                        }
                        if (zVar3.f27030a > 0 || zVar4.f27030a > 0) {
                            Spanned spannedFromHtml = Html.fromHtml(j.f36915d.f36837a.matcher(xc.l.t(j.f36914c.b(xc.l.t(j.f36913b.f36837a.matcher(n.l0(str2).toString()).replaceAll(""), "</c>", "", false), new i(0)), "</v>", "", false)).replaceAll(""));
                            if (spannedFromHtml.length() > 0) {
                                arrayList2.add(spannedFromHtml);
                            }
                        } else if (!xc.l.w(str2, "STYLE", false) && !xc.l.w(str2, "::cue", false)) {
                            wVar4.f27027a = true;
                        }
                    } else {
                        wVar4.f27027a = false;
                    }
                }
                return r.f5602a;
            }
        });
        if (arrayList.isEmpty()) {
            return;
        }
        aVar.invoke(Long.valueOf(zVar.f27030a), Long.valueOf(zVar2.f27030a), d(arrayList, (a) a0Var.f27018a));
    }

    @Override // xg.f
    public final boolean b(List<String> list) {
        Iterator<String> it = list.iterator();
        while (it.hasNext()) {
            String string = n.l0(it.next()).toString();
            if (xc.l.w(string, "WEBVTT", false)) {
                return true;
            }
            if (n.y(string, "-->", false)) {
                if (n.y(string, ".", false) || n.y(string, "position:", false) || n.y(string, "align:", false) || n.y(string, "line:", false) || n.y(string, "size:", false)) {
                    return true;
                }
            } else if (xc.l.w(string, "NOTE", false) || xc.l.w(string, "STYLE", false) || xc.l.w(string, "::cue", false)) {
                return true;
            }
        }
        return false;
    }
}
