package a0;

import com.applovin.impl.j5;
import com.applovin.impl.sdk.nativeAd.AppLovinNativeAdImpl;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class a implements q.a, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f6a;

    public /* synthetic */ a(int i10) {
        this.f6a = i10;
    }

    public static int a(int i10, int i11, String str) {
        return (str.hashCode() + i10) * i11;
    }

    public static String b(String str, String str2, String str3) {
        return str + str2 + str3;
    }

    public static String c(StringBuilder sb2, String str, String str2) {
        sb2.append(str);
        sb2.append(str2);
        return sb2.toString();
    }

    @Override // q.a
    public Object apply(Object obj) {
        return AppLovinNativeAdImpl.lambda$getCustomTabsSettings$1((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f6a) {
            case 4:
                bVar.D();
                break;
            default:
                bVar.L();
                break;
        }
    }
}
