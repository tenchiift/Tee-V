package q0;

import android.util.Base64;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f31092a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31093b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f31094c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<List<byte[]>> f31095d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f31096e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f31097f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f31098g;

    public c() {
        throw null;
    }

    public c(String str, String str2, String str3, List<List<byte[]>> list, String str4, String str5) {
        str.getClass();
        this.f31092a = str;
        str2.getClass();
        this.f31093b = str2;
        this.f31094c = str3;
        list.getClass();
        this.f31095d = list;
        this.f31096e = str4;
        this.f31097f = str5;
        StringBuilder sb2 = new StringBuilder();
        sb2.append(str);
        sb2.append(aw.ky);
        sb2.append(str2);
        sb2.append(aw.ky);
        sb2.append(str3);
        this.f31098g = androidx.transition.j.g(sb2, aw.ky, str4, aw.ky, str5);
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder();
        sb2.append("FontRequest {mProviderAuthority: " + this.f31092a + ", mProviderPackage: " + this.f31093b + ", mQuery: " + this.f31094c + ", mSystemFont: " + this.f31096e + ", mVariationSettings: " + this.f31097f + ", mCertificates:");
        int i10 = 0;
        while (true) {
            List<List<byte[]>> list = this.f31095d;
            if (i10 >= list.size()) {
                sb2.append("}mCertificatesArray: 0");
                return sb2.toString();
            }
            sb2.append(" [");
            List<byte[]> list2 = list.get(i10);
            for (int i11 = 0; i11 < list2.size(); i11++) {
                sb2.append(" \"");
                sb2.append(Base64.encodeToString(list2.get(i11), 0));
                sb2.append("\"");
            }
            sb2.append(" ]");
            i10++;
        }
    }
}
