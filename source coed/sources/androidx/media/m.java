package androidx.media;

import android.text.TextUtils;
import j$.util.Objects;

/* JADX INFO: loaded from: classes.dex */
public class m {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f3090a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f3091b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f3092c;

    public m(String str, int i10, int i11) {
        this.f3090a = str;
        this.f3091b = i10;
        this.f3092c = i11;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof m)) {
            return false;
        }
        m mVar = (m) obj;
        int i10 = mVar.f3092c;
        String str = mVar.f3090a;
        int i11 = mVar.f3091b;
        int i12 = this.f3092c;
        String str2 = this.f3090a;
        int i13 = this.f3091b;
        if (i13 < 0 || i11 < 0) {
            return TextUtils.equals(str2, str) && i12 == i10;
        }
        return TextUtils.equals(str2, str) && i13 == i11 && i12 == i10;
    }

    public final int hashCode() {
        return Objects.hash(this.f3090a, Integer.valueOf(this.f3092c));
    }
}
