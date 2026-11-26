package g4;

import com.google.android.gms.common.images.WebImage;

/* JADX INFO: loaded from: classes.dex */
public final class k {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f23160a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Comparable f23161b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f23162c;

    public k(WebImage webImage) {
        this.f23160a = 2;
        this.f23161b = webImage == null ? null : webImage.f10805b;
    }

    public /* synthetic */ k(String str, String str2, int i10) {
        this.f23160a = i10;
        this.f23161b = str;
        this.f23162c = str2;
    }

    public String toString() {
        switch (this.f23160a) {
            case 0:
                return ((String) this.f23161b) + ", " + ((String) this.f23162c);
            case 1:
                return ((String) this.f23161b) + ", " + ((String) this.f23162c);
            default:
                return super.toString();
        }
    }
}
