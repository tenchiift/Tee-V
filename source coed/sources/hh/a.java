package hh;

import java.io.File;
import java.nio.charset.StandardCharsets;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f24020a = new cc.n(new ah.s(2));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final ag.l f24021b = new ag.l(8);

    /* JADX INFO: renamed from: hh.a$a, reason: collision with other inner class name */
    public static final class C0243a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f24022a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f24023b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final Long f24024c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f24025d;

        /* JADX INFO: renamed from: hh.a$a$a, reason: collision with other inner class name */
        public static final class C0244a {
            public static C0243a a(byte[] bArr) {
                try {
                    byte[] bArrV = ag.w.v(ag.v.f619a, bArr);
                    if (bArrV != null) {
                        List listW = xc.n.W(new String(bArrV, StandardCharsets.UTF_8), new char[]{'\n'}, 6);
                        if (listW.size() >= 4) {
                            Object obj = listW.get(0);
                            if (((String) obj).length() <= 0) {
                                obj = null;
                            }
                            String str = (String) obj;
                            Object obj2 = listW.get(1);
                            if (((String) obj2).length() <= 0) {
                                obj2 = null;
                            }
                            String str2 = (String) obj2;
                            Object obj3 = listW.get(2);
                            if (((String) obj3).length() <= 0) {
                                obj3 = null;
                            }
                            String str3 = (String) obj3;
                            Long lO = str3 != null ? xc.k.o(str3) : null;
                            Long lO2 = xc.k.o((String) listW.get(3));
                            return new C0243a(str, str2, lO, lO2 != null ? lO2.longValue() : 0L);
                        }
                    }
                } catch (Exception unused) {
                }
                return null;
            }
        }

        public C0243a(String str, String str2, Long l10, long j) {
            this.f24022a = str;
            this.f24023b = str2;
            this.f24024c = l10;
            this.f24025d = j;
        }

        public final byte[] a() {
            String string;
            StringBuilder sb2 = new StringBuilder();
            String str = "";
            String str2 = this.f24022a;
            if (str2 == null) {
                str2 = "";
            }
            sb2.append(str2);
            sb2.append('\n');
            String str3 = this.f24023b;
            if (str3 == null) {
                str3 = "";
            }
            sb2.append(str3);
            sb2.append('\n');
            Long l10 = this.f24024c;
            if (l10 != null && (string = l10.toString()) != null) {
                str = string;
            }
            sb2.append(str);
            sb2.append('\n');
            sb2.append(this.f24025d);
            return ag.w.m(ag.v.f619a, sb2.toString().getBytes(StandardCharsets.UTF_8));
        }
    }

    public static File a() {
        return (File) f24020a.getValue();
    }

    /* JADX WARN: Multi-variable type inference failed */
    public static boolean b(String str, C0243a c0243a, long j) {
        String str2;
        String str3 = c0243a.f24022a;
        try {
            LinkedHashMap linkedHashMap = new LinkedHashMap();
            String str4 = c0243a.f24023b;
            if (str3 != null) {
                linkedHashMap.put("If-None-Match", str3);
            }
            if (str4 != null) {
                linkedHashMap.put("If-Modified-Since", str4);
            }
            bg.f fVar = bg.f.f4679a;
            cc.j jVarB = bg.f.b(linkedHashMap, str);
            int iIntValue = ((Number) jVarB.f5588a).intValue();
            Map map = (Map) jVarB.f5589b;
            if (iIntValue < 0) {
                cc.n nVar = ag.g0.f588c;
                return true;
            }
            if (iIntValue == 304) {
                cc.n nVar2 = ag.g0.f588c;
                return false;
            }
            if (iIntValue != 200) {
                cc.n nVar3 = ag.g0.f588c;
                return true;
            }
            List list = (List) map.get(com.huawei.openalliance.ad.ppskit.net.http.c.f17098h);
            Long lO = (list == null || (str2 = (String) dc.s.c0(list)) == null) ? null : xc.k.o(str2);
            if (lO != null) {
                boolean z10 = lO.longValue() == j;
                if (z10) {
                    cc.n nVar4 = ag.g0.f588c;
                } else {
                    cc.n nVar5 = ag.g0.f588c;
                }
                return !z10;
            }
            if (str3 == null && str4 == null) {
                cc.n nVar6 = ag.g0.f588c;
                return true;
            }
            cc.n nVar7 = ag.g0.f588c;
            return true;
        } catch (Exception unused) {
        }
    }
}
