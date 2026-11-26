package db;

import androidx.appcompat.widget.z;

/* JADX INFO: loaded from: classes3.dex */
public final class i {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21710a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21711b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21712c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21713d;

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof i)) {
            return false;
        }
        i iVar = (i) obj;
        return this.f21710a == iVar.f21710a && this.f21711b == iVar.f21711b && this.f21712c == iVar.f21712c && this.f21713d == iVar.f21713d;
    }

    public final int hashCode() {
        return (((((this.f21710a * 31) + this.f21711b) * 31) + this.f21712c) * 31) + this.f21713d;
    }

    public final String toString() {
        int i10 = this.f21710a;
        int i11 = this.f21711b;
        int i12 = this.f21712c;
        int i13 = this.f21713d;
        int i14 = i12 - i10;
        StringBuilder sbF = z.f("ViewBounds(left=", i10, ", top=", i11, ", right=");
        sbF.append(i12);
        sbF.append(", bottom=");
        sbF.append(i13);
        sbF.append(", height=");
        sbF.append(i13 - i11);
        sbF.append(", width=");
        sbF.append(i14);
        sbF.append(")");
        return sbF.toString();
    }
}
