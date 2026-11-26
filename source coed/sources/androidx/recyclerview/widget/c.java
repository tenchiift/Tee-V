package androidx.recyclerview.widget;

import android.annotation.SuppressLint;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final b f3911a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f3912b = 0;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f3913c = -1;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f3914d = -1;

    public c(b bVar) {
        this.f3911a = bVar;
    }

    public final void a() {
        RecyclerView.f fVar = this.f3911a.f3903a;
        int i10 = this.f3912b;
        if (i10 == 0) {
            return;
        }
        if (i10 == 1) {
            fVar.notifyItemRangeInserted(this.f3913c, this.f3914d);
        } else if (i10 == 2) {
            fVar.notifyItemRangeRemoved(this.f3913c, this.f3914d);
        } else if (i10 == 3) {
            fVar.notifyItemRangeChanged(this.f3913c, this.f3914d, null);
        }
        this.f3912b = 0;
    }

    @SuppressLint({"UnknownNullness"})
    public final void b(int i10, int i11) {
        int i12;
        int i13;
        int i14;
        if (this.f3912b == 3 && i10 <= (i13 = this.f3914d + (i12 = this.f3913c)) && (i14 = i10 + i11) >= i12) {
            this.f3913c = Math.min(i10, i12);
            this.f3914d = Math.max(i13, i14) - this.f3913c;
        } else {
            a();
            this.f3913c = i10;
            this.f3914d = i11;
            this.f3912b = 3;
        }
    }

    public final void c(int i10, int i11) {
        a();
        this.f3911a.f3903a.notifyItemMoved(i10, i11);
    }
}
