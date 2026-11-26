package fh;

import com.huawei.openalliance.ad.ppskit.constant.fw;
import java.util.Collections;
import java.util.List;

/* JADX WARN: Enum visitor error
jadx.core.utils.exceptions.JadxRuntimeException: Init of enum field 'EF0' uses external variables
	at jadx.core.dex.visitors.EnumVisitor.createEnumFieldByConstructor(EnumVisitor.java:485)
	at jadx.core.dex.visitors.EnumVisitor.processEnumFieldByRegister(EnumVisitor.java:422)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromFilledArray(EnumVisitor.java:351)
	at jadx.core.dex.visitors.EnumVisitor.extractEnumFieldsFromInsn(EnumVisitor.java:284)
	at jadx.core.dex.visitors.EnumVisitor.convertToEnum(EnumVisitor.java:153)
	at jadx.core.dex.visitors.EnumVisitor.visit(EnumVisitor.java:102)
 */
/* JADX WARN: Failed to restore enum class, 'enum' modifier and super class removed */
/* JADX INFO: loaded from: classes4.dex */
public final class i0 {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final a f22972e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final cc.n f22973f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final i0 f22974g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final i0 f22975h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public static final i0 f22976i;
    public static final i0 j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public static final i0 f22977k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public static final /* synthetic */ i0[] f22978l;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<String> f22979a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final pc.p<? super b, ? super String, String> f22980b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f22981c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f22982d;

    /* JADX INFO: Fake field, exist only in values array */
    i0 EF0;

    public static final class a {
        /* JADX WARN: Multi-variable type inference failed */
        public static int a(String str) {
            cc.j jVar;
            if (str.length() == 0) {
                return 0;
            }
            char cP0 = xc.o.p0(str);
            if (cP0 == 'd') {
                jVar = new cc.j(xc.o.o0(1, str), 86400);
            } else if (cP0 != 'h') {
                jVar = cP0 != 'm' ? new cc.j(str, 1) : new cc.j(xc.o.o0(1, str), 60);
            } else {
                jVar = new cc.j(xc.o.o0(1, str), 3600);
            }
            String str2 = (String) jVar.f5588a;
            int iIntValue = ((Number) jVar.f5589b).intValue();
            Integer numN = xc.k.n(10, str2);
            return (numN != null ? numN.intValue() : 0) * iIntValue;
        }

        /* JADX WARN: Code duplicated, block: B:26:0x00b5  */
        public static String b(String str, b bVar) {
            boolean z10;
            try {
                String strT = (xc.n.z(str, '%') && (xc.n.y(str, "%7B", true) || xc.n.y(str, "%24", true))) ? xc.l.t(xc.l.t(xc.l.t(str, "%7B", "{", true), "%7D", "}", true), "%24", "$", true) : str;
                int i10 = 2;
                if (xc.n.y(strT, "{{shift:", false) && xc.n.y(xc.n.d0(strT, "{{shift:"), "}}", false)) {
                    String str2 = "{{shift:" + xc.n.i0(xc.n.d0(strT, "{{shift:"), "}}") + "}}";
                    List listX = xc.n.X(xc.n.i0(xc.n.d0(str2, "{{"), "}}"), new String[]{":"}, 0, 6);
                    String str3 = (String) listX.get(1);
                    String str4 = (String) listX.get(2);
                    if (kotlin.jvm.internal.l.a(str3, "start")) {
                        bVar.f22984b += a(str4);
                        strT = xc.l.t(strT, str2, "", false);
                    } else if (kotlin.jvm.internal.l.a(str3, "end")) {
                        bVar.f22985c += a(str4);
                        strT = xc.l.t(strT, str2, "", false);
                    } else {
                        z10 = false;
                    }
                    z10 = true;
                } else {
                    z10 = false;
                }
                i0[] i0VarArr = (i0[]) i0.f22973f.getValue();
                int length = i0VarArr.length;
                int i11 = 0;
                while (i11 < length) {
                    i0 i0Var = i0VarArr[i11];
                    String str5 = i0Var.f22981c;
                    String str6 = i0Var.f22982d;
                    if (str5 != null && str6 != null) {
                        while (xc.n.y(strT, str5, true)) {
                            int iH = xc.n.H(strT, str5, 0, true, i10);
                            int iE = xc.n.E(strT, str6, iH + str5.length(), false);
                            if (iE == -1) {
                                break;
                            }
                            String strSubstring = strT.substring(str5.length() + iH, iE);
                            String strSubstring2 = strT.substring(iH, iE + str6.length());
                            String str7 = (String) i0Var.f22980b.invoke(bVar, strSubstring);
                            if (str7 == null) {
                                str7 = "";
                            }
                            strT = xc.l.t(strT, strSubstring2, str7, false);
                            z10 = true;
                            i10 = 2;
                        }
                    }
                    i11++;
                    i10 = 2;
                }
                for (i0 i0Var2 : (i0[]) i0.f22973f.getValue()) {
                    for (String str8 : i0Var2.f22979a) {
                        if (xc.n.y(strT, str8, true)) {
                            String str9 = (String) i0Var2.f22980b.invoke(bVar, null);
                            if (str9 == null) {
                                str9 = "";
                            }
                            strT = xc.l.t(strT, str8, str9, true);
                            z10 = true;
                        }
                    }
                }
                return z10 ? strT : str;
            } catch (Exception e10) {
                ag.g0.b(e10, null);
                return str;
            }
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final og.a0.a f22983a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public int f22984b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public int f22985c;

        public b(og.a0.a aVar, int i10, int i11) {
            this.f22983a = aVar;
            this.f22984b = i10;
            this.f22985c = i11;
        }
    }

    static {
        int i10 = 0;
        i0 i0Var = new i0("Token", i10, Collections.singletonList("{KEY}"), new t(i10));
        int i11 = 1;
        i0 i0Var2 = new i0("TokenDollar", i11, Collections.singletonList("${token}"), new v(i10));
        i0 i0Var3 = new i0("Start", 2, Collections.singletonList("${START}"), new cg.o(i11), "${START:", "}");
        f22974g = i0Var3;
        i0 i0Var4 = new i0("StartUtc", 3, Collections.singletonList("{utc}"), new cg.p(i11), "{utc:", "}");
        i0 i0Var5 = new i0("StartISO", 4, Collections.singletonList("{start_iso}"), new cg.q(i11), "{start_iso:", "}");
        i0 i0Var6 = new i0("End", 5, Collections.singletonList("${END}"), new e0(i10), "${END:", "}");
        f22975h = i0Var6;
        i0 i0Var7 = new i0("EndUtcend", 6, Collections.singletonList("{utcend}"), new f0(i10), "{utcend:", "}");
        i0 i0Var8 = new i0("EndISO", 7, Collections.singletonList("{end_iso}"), new g0(i10), "{end_iso:", "}");
        i0 i0Var9 = new i0("Now", 8, Collections.singletonList("${TIMESTAMP}"), new h0(0), "${TIMESTAMP:", "}");
        f22976i = i0Var9;
        i0 i0Var10 = new i0("CurrentUtc", 9, Collections.singletonList("{current_utc}"), new ah.g0(i11), "{current_utc:", "}");
        i0 i0Var11 = new i0("NowISO", 10, Collections.singletonList("{now_iso}"), new cg.m(1), "{now_iso:", "}");
        i0 i0Var12 = new i0("Offset", 11, Collections.singletonList("${OFFSET}"), new t(i11), "${OFFSET:", "}");
        i0 i0Var13 = new i0("Login", 12, Collections.singletonList("${login}"), new u(i11));
        i0 i0Var14 = new i0("Pass", 13, Collections.singletonList("${password}"), new v(1));
        i0 i0Var15 = new i0(fw.f15067m, 14, Collections.singletonList("${DURATION}"), new w(1));
        j = i0Var15;
        i0 i0Var16 = new i0("DurationMin", 15, Collections.singletonList("${DURMIN}"), new x(1));
        f22977k = i0Var16;
        int i12 = 1;
        int i13 = 0;
        f22978l = new i0[]{i0Var, i0Var2, i0Var3, i0Var4, i0Var5, i0Var6, i0Var7, i0Var8, i0Var9, i0Var10, i0Var11, i0Var12, i0Var13, i0Var14, i0Var15, i0Var16, new i0("StartYear", 16, Collections.singletonList("${start-year}"), new y(i12), "${start-year:", "}"), new i0("EndYear", 17, Collections.singletonList("${end-year}"), new z(i12), "${end-year:", "}"), new i0("StartMon", 18, Collections.singletonList("${start-mon}"), new a0(i12), "${start-mon:", "}"), new i0("EndMon", 19, Collections.singletonList("${end-mon}"), new u(i13), "${end-mon:", "}"), new i0("StartDay", 20, Collections.singletonList("${start-day}"), new w(i13), "${start-day:", "}"), new i0("EndDay", 21, Collections.singletonList("${end-day}"), new x(i13), "${end-day:", "}"), new i0("StartHour", 22, Collections.singletonList("${start-hour}"), new y(i13), "${start-hour:", "}"), new i0("EndHour", 23, Collections.singletonList("${end-hour}"), new z(i13), "${end-hour:", "}"), new i0("StartMin", 24, Collections.singletonList("${start-min}"), new a0(i13), "${start-min:", "}"), new i0("EndMin", 25, Collections.singletonList("${end-min}"), new b0(i13), "${end-min:", "}"), new i0("StartSec", 26, Collections.singletonList("${start-sec}"), new c0(i13), "${start-sec:", "}"), new i0("EndSec", 27, Collections.singletonList("${end-sec}"), new d0(), "${end-sec:", "}")};
        f22972e = new a();
        f22973f = new cc.n(new ag.e0(2));
    }

    public /* synthetic */ i0(String str, int i10, List list, pc.p pVar) {
        this(str, i10, list, pVar, null, null);
    }

    public i0(String str, int i10, List list, pc.p pVar, String str2, String str3) {
        super(str, i10);
        this.f22979a = list;
        this.f22980b = pVar;
        this.f22981c = str2;
        this.f22982d = str3;
    }

    public static i0 valueOf(String str) {
        return (i0) Enum.valueOf(i0.class, str);
    }

    public static i0[] values() {
        return (i0[]) f22978l.clone();
    }

    public final String k() {
        return this.f22979a.get(0);
    }
}
