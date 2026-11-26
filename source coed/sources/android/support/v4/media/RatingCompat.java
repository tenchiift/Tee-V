package android.support.v4.media;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public final class RatingCompat implements Parcelable {
    public static final Parcelable.Creator<RatingCompat> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f1159a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final float f1160b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public Object f1161c;

    public class a implements Parcelable.Creator<RatingCompat> {
        @Override // android.os.Parcelable.Creator
        public final RatingCompat createFromParcel(Parcel parcel) {
            return new RatingCompat(parcel.readInt(), parcel.readFloat());
        }

        @Override // android.os.Parcelable.Creator
        public final RatingCompat[] newArray(int i10) {
            return new RatingCompat[i10];
        }
    }

    public RatingCompat(int i10, float f10) {
        this.f1159a = i10;
        this.f1160b = f10;
    }

    public final boolean a() {
        return this.f1160b >= 0.0f;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return this.f1159a;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("Rating:style=");
        sb2.append(this.f1159a);
        sb2.append(" rating=");
        float f10 = this.f1160b;
        sb2.append(f10 < 0.0f ? "unrated" : String.valueOf(f10));
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f1159a);
        parcel.writeFloat(this.f1160b);
    }
}
