package ff;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final i f22847a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f22848b;

    public g(String str, String str2, String str3, i iVar) {
        this.f22847a = iVar;
        StringBuilder sb2 = new StringBuilder();
        sb2.append("Content-Disposition: form-data; name=");
        f.a(sb2, str);
        if (str2 != null) {
            sb2.append("; filename=");
            f.a(sb2, str2);
        }
        sb2.append("\r\n");
        if (str3 != null) {
            sb2.append("Content-Type: ");
            sb2.append(str3);
            sb2.append("\r\n");
        }
        this.f22848b = sb2.toString();
    }
}
