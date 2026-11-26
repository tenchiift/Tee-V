package n7;

import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f28912a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f28913b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f28914c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f28915d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f28916e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public boolean f28917f;

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f28912a == cVar.f28912a && this.f28913b == cVar.f28913b && this.f28914c == cVar.f28914c && this.f28915d == cVar.f28915d && this.f28916e == cVar.f28916e && this.f28917f == cVar.f28917f;
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f28912a), Integer.valueOf(this.f28913b), Integer.valueOf(this.f28914c), Integer.valueOf(this.f28915d), Integer.valueOf(this.f28916e), Boolean.valueOf(this.f28917f)});
    }
}
