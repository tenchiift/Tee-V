package d7;

import android.util.SparseBooleanArray;

/* JADX INFO: loaded from: classes.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SparseBooleanArray f21505a;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final SparseBooleanArray f21506a = new SparseBooleanArray();

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public boolean f21507b;

        public final void a(int i10) {
            d7.a.d(!this.f21507b);
            this.f21506a.append(i10, true);
        }

        public final i b() {
            d7.a.d(!this.f21507b);
            this.f21507b = true;
            return new i(this.f21506a);
        }
    }

    public i(SparseBooleanArray sparseBooleanArray) {
        this.f21505a = sparseBooleanArray;
    }

    public final int a(int i10) {
        SparseBooleanArray sparseBooleanArray = this.f21505a;
        d7.a.c(i10, sparseBooleanArray.size());
        return sparseBooleanArray.keyAt(i10);
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        SparseBooleanArray sparseBooleanArray = iVar.f21505a;
        int i10 = j0.f21513a;
        SparseBooleanArray sparseBooleanArray2 = this.f21505a;
        if (i10 >= 24) {
            return sparseBooleanArray2.equals(sparseBooleanArray);
        }
        if (sparseBooleanArray2.size() != sparseBooleanArray.size()) {
            return false;
        }
        for (int i11 = 0; i11 < sparseBooleanArray2.size(); i11++) {
            if (a(i11) != iVar.a(i11)) {
                return false;
            }
        }
        return true;
    }

    public final int hashCode() {
        int i10 = j0.f21513a;
        SparseBooleanArray sparseBooleanArray = this.f21505a;
        if (i10 >= 24) {
            return sparseBooleanArray.hashCode();
        }
        int size = sparseBooleanArray.size();
        for (int i11 = 0; i11 < sparseBooleanArray.size(); i11++) {
            size = (size * 31) + a(i11);
        }
        return size;
    }
}
