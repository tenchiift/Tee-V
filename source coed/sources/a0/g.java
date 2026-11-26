package a0;

import android.adservices.measurement.MeasurementManager;
import com.applovin.impl.j5;
import com.unity3d.services.ads.token.INativeTokenGeneratorListener;
import com.unity3d.services.ads.token.InMemoryTokenStorage;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class g implements q.a, INativeTokenGeneratorListener, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f46a;

    public /* synthetic */ g(int i10) {
        this.f46a = i10;
    }

    public static /* bridge */ /* synthetic */ Class b() {
        return MeasurementManager.class;
    }

    public static String c(StringBuilder sb2, int i10, String str) {
        sb2.append(i10);
        sb2.append(str);
        return sb2.toString();
    }

    public static String d(StringBuilder sb2, long j, String str) {
        sb2.append(j);
        sb2.append(str);
        return sb2.toString();
    }

    public static String e(StringBuilder sb2, String str, String str2, int i10) {
        sb2.append((Object) str);
        sb2.append(str2.substring(i10));
        return sb2.toString();
    }

    public static StringBuilder f(String str, String str2, String str3, String str4, String str5) {
        StringBuilder sb2 = new StringBuilder(str);
        sb2.append(str2);
        sb2.append(str3);
        sb2.append(str4);
        sb2.append(str5);
        return sb2;
    }

    public static void g(String str, String str2, com.applovin.impl.sdk.p pVar, String str3) {
        pVar.a(str3, str + str2);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return com.applovin.impl.sdk.ad.b.n((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f46a) {
            case 8:
                bVar.a0();
                break;
            default:
                bVar.O();
                bVar.q();
                break;
        }
    }

    @Override // com.unity3d.services.ads.token.INativeTokenGeneratorListener
    public void onReady(String str) {
        InMemoryTokenStorage.a(str);
    }
}
