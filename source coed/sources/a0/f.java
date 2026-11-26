package a0;

import android.adservices.measurement.MeasurementManager;
import com.applovin.impl.a3;
import com.applovin.impl.j5;
import com.applovin.impl.m3;
import com.applovin.impl.u3;
import com.applovin.impl.w3;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements q.a, u3.b, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f45a;

    public /* synthetic */ f(int i10) {
        this.f45a = i10;
    }

    public static /* bridge */ /* synthetic */ MeasurementManager b(Object obj) {
        return (MeasurementManager) obj;
    }

    public static void c(String str, String str2, String str3) {
        d7.p.f(str3, str + str2);
    }

    public static void d(StringBuilder sb2, String str, String str2, String str3, String str4) {
        sb2.append(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
    }

    @Override // com.applovin.impl.u3.b
    public Object a(Object obj) {
        return w3.a((Long) obj);
    }

    @Override // q.a
    public Object apply(Object obj) {
        j5 j5Var = (j5) obj;
        switch (this.f45a) {
            case 1:
                return a3.g(j5Var);
            default:
                return m3.a(j5Var);
        }
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f45a) {
            case 6:
                bVar.Z();
                break;
            default:
                bVar.K();
                break;
        }
    }
}
