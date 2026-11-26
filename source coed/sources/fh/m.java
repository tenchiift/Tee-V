package fh;

import ah.q2;
import java.util.Map;
import kg.f3;
import studio.scillarium.ottnavigator.R;
import vh.m1;

/* JADX INFO: loaded from: classes4.dex */
public final class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Integer f23010a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final cc.n f23011b = new cc.n(new ah.z(2));

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final cc.n f23012c = new cc.n(new q2(3));

    public static void a(String str) {
        String[] strArr = xa.k.f36809a;
        ah.a.f(35171487186944L, strArr);
        if (str.length() < 9) {
            return;
        }
        if (f23010a == null || ((Map) f23011b.getValue()).containsKey(f23010a)) {
            for (Map.Entry entry : ((Map) f23012c.getValue()).entrySet()) {
                if (str.length() >= ((String) entry.getKey()).length() && xc.o.s0(((String) entry.getKey()).length(), str).equals(entry.getKey())) {
                    if (f23010a == null) {
                        f23010a = (Integer) entry.getValue();
                        f3.f26630q.e(entry.getValue());
                        boolean z10 = m1.f35931a;
                        studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
                        String string = studio.scillarium.ottnavigator.b.a.a().getString(R.string.yes);
                        ah.a.f(35192962023424L, strArr);
                        m1.B(null, string, null);
                        return;
                    }
                    return;
                }
            }
        }
    }
}
