package fh;

import ah.x1;
import java.util.Map;

/* JADX INFO: loaded from: classes4.dex */
public final class n {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final cc.n f23013a = new cc.n(new x1(2));

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cg.z f23014b = new cg.z(ah.a.f(35098472742912L, xa.k.f36809a), false, null, false, null, false, null, 3574);

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f23015a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f23016b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f23017c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f23018d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f23019e;

        public a(String str, String str2, String str3, String str4, String str5) {
            String[] strArr = xa.k.f36809a;
            ah.a.f(29192892710912L, strArr);
            ah.a.f(29214367547392L, strArr);
            ah.a.f(29240137351168L, strArr);
            this.f23015a = str;
            this.f23016b = str2;
            this.f23017c = str3;
            this.f23018d = str4;
            this.f23019e = str5;
        }
    }

    public static a a(Map map) {
        String[] strArr = xa.k.f36809a;
        String strE = ag.h0.E((String) map.get(ah.a.f(34909494181888L, strArr)));
        String strE2 = ag.h0.E((String) map.get(ah.a.f(34918084116480L, strArr)));
        String strE3 = ag.h0.E((String) map.get(ah.a.f(34926674051072L, strArr)));
        String strE4 = ag.h0.E((String) map.get(ah.a.f(34935263985664L, strArr)));
        String strE5 = ag.h0.E((String) map.get(ah.a.f(34943853920256L, strArr)));
        if (strE == null || strE4 == null || strE2 == null) {
            return null;
        }
        return new a(strE, strE2, strE3, strE4, strE5);
    }
}
