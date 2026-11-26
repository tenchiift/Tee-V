package com.google.android.exoplayer2.drm;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Comparator;
import java.util.UUID;

/* JADX INFO: loaded from: classes.dex */
public final class DrmInitData implements Comparator<SchemeData>, Parcelable {
    public static final Parcelable.Creator<DrmInitData> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SchemeData[] f9463a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public int f9464b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9465c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f9466d;

    public static final class SchemeData implements Parcelable {
        public static final Parcelable.Creator<SchemeData> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public int f9467a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final UUID f9468b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f9469c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f9470d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final byte[] f9471e;

        public class a implements Parcelable.Creator<SchemeData> {
            @Override // android.os.Parcelable.Creator
            public final SchemeData createFromParcel(Parcel parcel) {
                return new SchemeData(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final SchemeData[] newArray(int i10) {
                return new SchemeData[i10];
            }
        }

        public SchemeData(Parcel parcel) {
            this.f9468b = new UUID(parcel.readLong(), parcel.readLong());
            this.f9469c = parcel.readString();
            String string = parcel.readString();
            int i10 = j0.f21513a;
            this.f9470d = string;
            this.f9471e = parcel.createByteArray();
        }

        public SchemeData(UUID uuid, String str, String str2, byte[] bArr) {
            uuid.getClass();
            this.f9468b = uuid;
            this.f9469c = str;
            str2.getClass();
            this.f9470d = str2;
            this.f9471e = bArr;
        }

        public final boolean a(UUID uuid) {
            UUID uuid2 = c5.f.f4985a;
            UUID uuid3 = this.f9468b;
            return uuid2.equals(uuid3) || uuid.equals(uuid3);
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (!(obj instanceof SchemeData)) {
                return false;
            }
            if (obj == this) {
                return true;
            }
            SchemeData schemeData = (SchemeData) obj;
            return j0.a(this.f9469c, schemeData.f9469c) && j0.a(this.f9470d, schemeData.f9470d) && j0.a(this.f9468b, schemeData.f9468b) && Arrays.equals(this.f9471e, schemeData.f9471e);
        }

        public final int hashCode() {
            if (this.f9467a == 0) {
                int iHashCode = this.f9468b.hashCode() * 31;
                String str = this.f9469c;
                this.f9467a = Arrays.hashCode(this.f9471e) + a0.a.a((iHashCode + (str == null ? 0 : str.hashCode())) * 31, 31, this.f9470d);
            }
            return this.f9467a;
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            UUID uuid = this.f9468b;
            parcel.writeLong(uuid.getMostSignificantBits());
            parcel.writeLong(uuid.getLeastSignificantBits());
            parcel.writeString(this.f9469c);
            parcel.writeString(this.f9470d);
            parcel.writeByteArray(this.f9471e);
        }
    }

    public class a implements Parcelable.Creator<DrmInitData> {
        @Override // android.os.Parcelable.Creator
        public final DrmInitData createFromParcel(Parcel parcel) {
            return new DrmInitData(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final DrmInitData[] newArray(int i10) {
            return new DrmInitData[i10];
        }
    }

    public DrmInitData() {
        throw null;
    }

    public DrmInitData(Parcel parcel) {
        this.f9465c = parcel.readString();
        SchemeData[] schemeDataArr = (SchemeData[]) parcel.createTypedArray(SchemeData.CREATOR);
        int i10 = j0.f21513a;
        this.f9463a = schemeDataArr;
        this.f9466d = schemeDataArr.length;
    }

    public DrmInitData(String str, ArrayList arrayList) {
        this(str, false, (SchemeData[]) arrayList.toArray(new SchemeData[0]));
    }

    public DrmInitData(String str, boolean z10, SchemeData... schemeDataArr) {
        this.f9465c = str;
        schemeDataArr = z10 ? (SchemeData[]) schemeDataArr.clone() : schemeDataArr;
        this.f9463a = schemeDataArr;
        this.f9466d = schemeDataArr.length;
        Arrays.sort(schemeDataArr, this);
    }

    public DrmInitData(SchemeData... schemeDataArr) {
        this(null, true, schemeDataArr);
    }

    public final DrmInitData a(String str) {
        return j0.a(this.f9465c, str) ? this : new DrmInitData(str, false, this.f9463a);
    }

    @Override // java.util.Comparator
    public final int compare(SchemeData schemeData, SchemeData schemeData2) {
        SchemeData schemeData3 = schemeData;
        SchemeData schemeData4 = schemeData2;
        UUID uuid = c5.f.f4985a;
        if (uuid.equals(schemeData3.f9468b)) {
            return uuid.equals(schemeData4.f9468b) ? 0 : 1;
        }
        return schemeData3.f9468b.compareTo(schemeData4.f9468b);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    @Override // java.util.Comparator
    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && DrmInitData.class == obj.getClass()) {
            DrmInitData drmInitData = (DrmInitData) obj;
            if (j0.a(this.f9465c, drmInitData.f9465c) && Arrays.equals(this.f9463a, drmInitData.f9463a)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9464b == 0) {
            String str = this.f9465c;
            this.f9464b = ((str == null ? 0 : str.hashCode()) * 31) + Arrays.hashCode(this.f9463a);
        }
        return this.f9464b;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9465c);
        parcel.writeTypedArray(this.f9463a, 0);
    }
}
