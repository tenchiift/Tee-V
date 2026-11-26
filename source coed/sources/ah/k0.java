package ah;

import java.util.Comparator;
import java.util.Locale;

/* JADX INFO: loaded from: classes4.dex */
public final class k0 implements Comparator {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f870a;

    public /* synthetic */ k0(int i10) {
        this.f870a = i10;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // java.util.Comparator
    public final int compare(Object obj, Object obj2) {
        double dDoubleValue;
        fg.c cVar;
        fg.c cVar2;
        switch (this.f870a) {
            case 0:
                String lowerCase = ((ng.e) obj).f29045c;
                if (lowerCase.length() != 0) {
                    lowerCase = lowerCase.toLowerCase(Locale.getDefault());
                }
                String lowerCase2 = ((ng.e) obj2).f29045c;
                if (lowerCase2.length() != 0) {
                    lowerCase2 = lowerCase2.toLowerCase(Locale.getDefault());
                }
                return com.google.android.gms.common.api.internal.n.b(lowerCase, lowerCase2);
            case 1:
                jh.j jVar = (jh.j) obj2;
                Double dValueOf = Double.valueOf(jVar.f25967c.f22883q);
                Double dValueOf2 = null;
                double dDoubleValue2 = 0.0d;
                if (dValueOf.doubleValue() <= 0.0d) {
                    dValueOf = null;
                }
                if (dValueOf != null) {
                    dDoubleValue = dValueOf.doubleValue();
                } else {
                    jh.j jVar2 = (jh.j) dc.s.c0(jVar.f25968d);
                    Double dValueOf3 = (jVar2 == null || (cVar = jVar2.f25967c) == null) ? null : Double.valueOf(cVar.f22883q);
                    dDoubleValue = dValueOf3 != null ? dValueOf3.doubleValue() : 0.0d;
                }
                Double dValueOf4 = Double.valueOf(dDoubleValue);
                jh.j jVar3 = (jh.j) obj;
                Double dValueOf5 = Double.valueOf(jVar3.f25967c.f22883q);
                if (dValueOf5.doubleValue() <= 0.0d) {
                    dValueOf5 = null;
                }
                if (dValueOf5 != null) {
                    dDoubleValue2 = dValueOf5.doubleValue();
                } else {
                    jh.j jVar4 = (jh.j) dc.s.c0(jVar3.f25968d);
                    if (jVar4 != null && (cVar2 = jVar4.f25967c) != null) {
                        dValueOf2 = Double.valueOf(cVar2.f22883q);
                    }
                    if (dValueOf2 != null) {
                        dDoubleValue2 = dValueOf2.doubleValue();
                    }
                }
                return com.google.android.gms.common.api.internal.n.b(dValueOf4, Double.valueOf(dDoubleValue2));
            case 2:
                return com.google.android.gms.common.api.internal.n.b(Long.valueOf(((mf.k) obj).f28311a), Long.valueOf(((mf.k) obj2).f28311a));
            default:
                String str = (String) ((cc.o) obj).f5598a;
                Locale locale = Locale.ROOT;
                return com.google.android.gms.common.api.internal.n.b(str.toLowerCase(locale), ((String) ((cc.o) obj2).f5598a).toLowerCase(locale));
        }
    }
}
