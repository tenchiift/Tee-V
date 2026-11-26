package androidx.fragment.app;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
final class FragmentManagerState implements Parcelable {
    public static final Parcelable.Creator<FragmentManagerState> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public ArrayList<String> f2759a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public ArrayList<String> f2760b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public BackStackRecordState[] f2761c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f2762d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public String f2763e = null;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public ArrayList<String> f2764f = new ArrayList<>();

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public ArrayList<BackStackState> f2765g = new ArrayList<>();

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public ArrayList<FragmentManager.LaunchedFragmentInfo> f2766h;

    public class a implements Parcelable.Creator<FragmentManagerState> {
        @Override // android.os.Parcelable.Creator
        public final FragmentManagerState createFromParcel(Parcel parcel) {
            FragmentManagerState fragmentManagerState = new FragmentManagerState();
            fragmentManagerState.f2763e = null;
            fragmentManagerState.f2764f = new ArrayList<>();
            fragmentManagerState.f2765g = new ArrayList<>();
            fragmentManagerState.f2759a = parcel.createStringArrayList();
            fragmentManagerState.f2760b = parcel.createStringArrayList();
            fragmentManagerState.f2761c = (BackStackRecordState[]) parcel.createTypedArray(BackStackRecordState.CREATOR);
            fragmentManagerState.f2762d = parcel.readInt();
            fragmentManagerState.f2763e = parcel.readString();
            fragmentManagerState.f2764f = parcel.createStringArrayList();
            fragmentManagerState.f2765g = parcel.createTypedArrayList(BackStackState.CREATOR);
            fragmentManagerState.f2766h = parcel.createTypedArrayList(FragmentManager.LaunchedFragmentInfo.CREATOR);
            return fragmentManagerState;
        }

        @Override // android.os.Parcelable.Creator
        public final FragmentManagerState[] newArray(int i10) {
            return new FragmentManagerState[i10];
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeStringList(this.f2759a);
        parcel.writeStringList(this.f2760b);
        parcel.writeTypedArray(this.f2761c, i10);
        parcel.writeInt(this.f2762d);
        parcel.writeString(this.f2763e);
        parcel.writeStringList(this.f2764f);
        parcel.writeTypedList(this.f2765g);
        parcel.writeTypedList(this.f2766h);
    }
}
