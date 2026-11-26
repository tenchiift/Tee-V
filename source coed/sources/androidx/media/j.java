package androidx.media;

import android.os.Build;
import android.text.TextUtils;

/* JADX INFO: loaded from: classes.dex */
public final class j {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public m f3089a;

    public j(String str, int i10, int i11) {
        if (str == null) {
            throw new NullPointerException("package shouldn't be null");
        }
        if (TextUtils.isEmpty(str)) {
            throw new IllegalArgumentException("packageName should be nonempty");
        }
        if (Build.VERSION.SDK_INT < 28) {
            this.f3089a = new m(str, i10, i11);
            return;
        }
        l lVar = new l(str, i10, i11);
        k.a(i10, i11, str);
        this.f3089a = lVar;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof j) {
            return this.f3089a.equals(((j) obj).f3089a);
        }
        return false;
    }

    public final int hashCode() {
        return this.f3089a.hashCode();
    }
}
