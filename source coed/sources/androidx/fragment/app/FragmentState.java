package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
final class FragmentState implements Parcelable {
    public static final Parcelable.Creator<FragmentState> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f2767a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f2768b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f2769c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f2770d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2771e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f2772f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f2773g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final boolean f2774h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f2775i;
    public final boolean j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final boolean f2776k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f2777l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final String f2778m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final int f2779n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    public final boolean f2780o;

    public class a implements Parcelable.Creator<FragmentState> {
        @Override // android.os.Parcelable.Creator
        public final FragmentState createFromParcel(Parcel parcel) {
            return new FragmentState(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final FragmentState[] newArray(int i10) {
            return new FragmentState[i10];
        }
    }

    public FragmentState(Parcel parcel) {
        this.f2767a = parcel.readString();
        this.f2768b = parcel.readString();
        this.f2769c = parcel.readInt() != 0;
        this.f2770d = parcel.readInt() != 0;
        this.f2771e = parcel.readInt();
        this.f2772f = parcel.readInt();
        this.f2773g = parcel.readString();
        this.f2774h = parcel.readInt() != 0;
        this.f2775i = parcel.readInt() != 0;
        this.j = parcel.readInt() != 0;
        this.f2776k = parcel.readInt() != 0;
        this.f2777l = parcel.readInt();
        this.f2778m = parcel.readString();
        this.f2779n = parcel.readInt();
        this.f2780o = parcel.readInt() != 0;
    }

    public FragmentState(c cVar) {
        this.f2767a = cVar.getClass().getName();
        this.f2768b = cVar.f2808e;
        this.f2769c = cVar.f2816n;
        this.f2770d = cVar.f2818p;
        this.f2771e = cVar.f2825x;
        this.f2772f = cVar.f2826y;
        this.f2773g = cVar.f2827z;
        this.f2774h = cVar.C;
        this.f2775i = cVar.f2814l;
        this.j = cVar.B;
        this.f2776k = cVar.A;
        this.f2777l = cVar.N.ordinal();
        this.f2778m = cVar.f2811h;
        this.f2779n = cVar.f2812i;
        this.f2780o = cVar.I;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder(128);
        sb2.append("FragmentState{");
        sb2.append(this.f2767a);
        sb2.append(" (");
        sb2.append(this.f2768b);
        sb2.append(")}:");
        if (this.f2769c) {
            sb2.append(" fromLayout");
        }
        if (this.f2770d) {
            sb2.append(" dynamicContainer");
        }
        int i10 = this.f2772f;
        if (i10 != 0) {
            sb2.append(" id=0x");
            sb2.append(Integer.toHexString(i10));
        }
        String str = this.f2773g;
        if (str != null && !str.isEmpty()) {
            sb2.append(" tag=");
            sb2.append(str);
        }
        if (this.f2774h) {
            sb2.append(" retainInstance");
        }
        if (this.f2775i) {
            sb2.append(" removing");
        }
        if (this.j) {
            sb2.append(" detached");
        }
        if (this.f2776k) {
            sb2.append(" hidden");
        }
        String str2 = this.f2778m;
        if (str2 != null) {
            sb2.append(" targetWho=");
            sb2.append(str2);
            sb2.append(" targetRequestCode=");
            sb2.append(this.f2779n);
        }
        if (this.f2780o) {
            sb2.append(" userVisibleHint");
        }
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f2767a);
        parcel.writeString(this.f2768b);
        parcel.writeInt(this.f2769c ? 1 : 0);
        parcel.writeInt(this.f2770d ? 1 : 0);
        parcel.writeInt(this.f2771e);
        parcel.writeInt(this.f2772f);
        parcel.writeString(this.f2773g);
        parcel.writeInt(this.f2774h ? 1 : 0);
        parcel.writeInt(this.f2775i ? 1 : 0);
        parcel.writeInt(this.j ? 1 : 0);
        parcel.writeInt(this.f2776k ? 1 : 0);
        parcel.writeInt(this.f2777l);
        parcel.writeString(this.f2778m);
        parcel.writeInt(this.f2779n);
        parcel.writeInt(this.f2780o ? 1 : 0);
    }
}
