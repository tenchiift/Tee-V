package android.support.v4.media.session;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class ParcelableVolumeInfo implements Parcelable {
    public static final Parcelable.Creator<ParcelableVolumeInfo> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public int f1208a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f1209b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f1210c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public int f1211d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public int f1212e;

    public class a implements Parcelable.Creator<ParcelableVolumeInfo> {
        @Override // android.os.Parcelable.Creator
        public final ParcelableVolumeInfo createFromParcel(Parcel parcel) {
            ParcelableVolumeInfo parcelableVolumeInfo = new ParcelableVolumeInfo();
            parcelableVolumeInfo.f1208a = parcel.readInt();
            parcelableVolumeInfo.f1210c = parcel.readInt();
            parcelableVolumeInfo.f1211d = parcel.readInt();
            parcelableVolumeInfo.f1212e = parcel.readInt();
            parcelableVolumeInfo.f1209b = parcel.readInt();
            return parcelableVolumeInfo;
        }

        @Override // android.os.Parcelable.Creator
        public final ParcelableVolumeInfo[] newArray(int i10) {
            return new ParcelableVolumeInfo[i10];
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f1208a);
        parcel.writeInt(this.f1210c);
        parcel.writeInt(this.f1211d);
        parcel.writeInt(this.f1212e);
        parcel.writeInt(this.f1209b);
    }
}
