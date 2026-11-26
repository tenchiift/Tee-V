package db;

import android.view.View;
import androidx.appcompat.widget.z;

/* JADX INFO: loaded from: classes3.dex */
public final class g {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f21693a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f21694b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f21695c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f21696d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f21697e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public View f21698f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public View f21699g;

    public final String toString() {
        int i10 = this.f21693a;
        int i11 = this.f21694b;
        int i12 = this.f21695c;
        int i13 = this.f21696d;
        int i14 = this.f21697e;
        StringBuilder sbF = z.f("PreLayoutRequest(firstPosition=", i10, ", lastPosition=", i11, ", startOffset=");
        sbF.append(i12);
        sbF.append(", endOffset=");
        sbF.append(i13);
        sbF.append(", extraLayoutSpace=");
        return a0.g.c(sbF, i14, ")");
    }
}
