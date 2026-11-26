package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
final class BackStackRecordState implements Parcelable {
    public static final Parcelable.Creator<BackStackRecordState> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f2696a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final ArrayList<String> f2697b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int[] f2698c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int[] f2699d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f2700e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f2701f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f2702g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final int f2703h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final CharSequence f2704i;
    public final int j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final CharSequence f2705k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final ArrayList<String> f2706l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final ArrayList<String> f2707m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    public final boolean f2708n;

    public class a implements Parcelable.Creator<BackStackRecordState> {
        @Override // android.os.Parcelable.Creator
        public final BackStackRecordState createFromParcel(Parcel parcel) {
            return new BackStackRecordState(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final BackStackRecordState[] newArray(int i10) {
            return new BackStackRecordState[i10];
        }
    }

    public BackStackRecordState(Parcel parcel) {
        this.f2696a = parcel.createIntArray();
        this.f2697b = parcel.createStringArrayList();
        this.f2698c = parcel.createIntArray();
        this.f2699d = parcel.createIntArray();
        this.f2700e = parcel.readInt();
        this.f2701f = parcel.readString();
        this.f2702g = parcel.readInt();
        this.f2703h = parcel.readInt();
        Parcelable.Creator creator = TextUtils.CHAR_SEQUENCE_CREATOR;
        this.f2704i = (CharSequence) creator.createFromParcel(parcel);
        this.j = parcel.readInt();
        this.f2705k = (CharSequence) creator.createFromParcel(parcel);
        this.f2706l = parcel.createStringArrayList();
        this.f2707m = parcel.createStringArrayList();
        this.f2708n = parcel.readInt() != 0;
    }

    public BackStackRecordState(androidx.fragment.app.a aVar) {
        int size = aVar.f2855a.size();
        this.f2696a = new int[size * 6];
        if (!aVar.f2861g) {
            throw new IllegalStateException("Not on back stack");
        }
        this.f2697b = new ArrayList<>(size);
        this.f2698c = new int[size];
        this.f2699d = new int[size];
        int i10 = 0;
        for (int i11 = 0; i11 < size; i11++) {
            g.a aVar2 = aVar.f2855a.get(i11);
            int i12 = i10 + 1;
            this.f2696a[i10] = aVar2.f2870a;
            ArrayList<String> arrayList = this.f2697b;
            c cVar = aVar2.f2871b;
            arrayList.add(cVar != null ? cVar.f2808e : null);
            int[] iArr = this.f2696a;
            iArr[i12] = aVar2.f2872c ? 1 : 0;
            iArr[i10 + 2] = aVar2.f2873d;
            iArr[i10 + 3] = aVar2.f2874e;
            int i13 = i10 + 5;
            iArr[i10 + 4] = aVar2.f2875f;
            i10 += 6;
            iArr[i13] = aVar2.f2876g;
            this.f2698c[i11] = aVar2.f2877h.ordinal();
            this.f2699d[i11] = aVar2.f2878i.ordinal();
        }
        this.f2700e = aVar.f2860f;
        this.f2701f = aVar.f2862h;
        this.f2702g = aVar.f2785s;
        this.f2703h = aVar.f2863i;
        this.f2704i = aVar.j;
        this.j = aVar.f2864k;
        this.f2705k = aVar.f2865l;
        this.f2706l = aVar.f2866m;
        this.f2707m = aVar.f2867n;
        this.f2708n = aVar.f2868o;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeIntArray(this.f2696a);
        parcel.writeStringList(this.f2697b);
        parcel.writeIntArray(this.f2698c);
        parcel.writeIntArray(this.f2699d);
        parcel.writeInt(this.f2700e);
        parcel.writeString(this.f2701f);
        parcel.writeInt(this.f2702g);
        parcel.writeInt(this.f2703h);
        TextUtils.writeToParcel(this.f2704i, parcel, 0);
        parcel.writeInt(this.j);
        TextUtils.writeToParcel(this.f2705k, parcel, 0);
        parcel.writeStringList(this.f2706l);
        parcel.writeStringList(this.f2707m);
        parcel.writeInt(this.f2708n ? 1 : 0);
    }
}
