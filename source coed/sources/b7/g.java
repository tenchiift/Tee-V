package b7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f4556a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final f[] f4557b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f4558c;

    public g(f... fVarArr) {
        this.f4557b = fVarArr;
        this.f4556a = fVarArr.length;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || g.class != obj.getClass()) {
            return false;
        }
        return Arrays.equals(this.f4557b, ((g) obj).f4557b);
    }

    public final int hashCode() {
        if (this.f4558c == 0) {
            this.f4558c = 527 + Arrays.hashCode(this.f4557b);
        }
        return this.f4558c;
    }
}
