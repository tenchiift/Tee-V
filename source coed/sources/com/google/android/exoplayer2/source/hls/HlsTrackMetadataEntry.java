package com.google.android.exoplayer2.source.hls;

import android.os.Parcel;
import android.os.Parcelable;
import android.text.TextUtils;
import androidx.appcompat.app.r;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class HlsTrackMetadataEntry implements Metadata.Entry {
    public static final Parcelable.Creator<HlsTrackMetadataEntry> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9823a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9824b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<VariantInfo> f9825c;

    public static final class VariantInfo implements Parcelable {
        public static final Parcelable.Creator<VariantInfo> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9826a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final int f9827b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final String f9828c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final String f9829d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final String f9830e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final String f9831f;

        public class a implements Parcelable.Creator<VariantInfo> {
            @Override // android.os.Parcelable.Creator
            public final VariantInfo createFromParcel(Parcel parcel) {
                return new VariantInfo(parcel);
            }

            @Override // android.os.Parcelable.Creator
            public final VariantInfo[] newArray(int i10) {
                return new VariantInfo[i10];
            }
        }

        public VariantInfo(int i10, int i11, String str, String str2, String str3, String str4) {
            this.f9826a = i10;
            this.f9827b = i11;
            this.f9828c = str;
            this.f9829d = str2;
            this.f9830e = str3;
            this.f9831f = str4;
        }

        public VariantInfo(Parcel parcel) {
            this.f9826a = parcel.readInt();
            this.f9827b = parcel.readInt();
            this.f9828c = parcel.readString();
            this.f9829d = parcel.readString();
            this.f9830e = parcel.readString();
            this.f9831f = parcel.readString();
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && VariantInfo.class == obj.getClass()) {
                VariantInfo variantInfo = (VariantInfo) obj;
                if (this.f9826a == variantInfo.f9826a && this.f9827b == variantInfo.f9827b && TextUtils.equals(this.f9828c, variantInfo.f9828c) && TextUtils.equals(this.f9829d, variantInfo.f9829d) && TextUtils.equals(this.f9830e, variantInfo.f9830e) && TextUtils.equals(this.f9831f, variantInfo.f9831f)) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            int i10 = ((this.f9826a * 31) + this.f9827b) * 31;
            String str = this.f9828c;
            int iHashCode = (i10 + (str != null ? str.hashCode() : 0)) * 31;
            String str2 = this.f9829d;
            int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
            String str3 = this.f9830e;
            int iHashCode3 = (iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31;
            String str4 = this.f9831f;
            return iHashCode3 + (str4 != null ? str4.hashCode() : 0);
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeInt(this.f9826a);
            parcel.writeInt(this.f9827b);
            parcel.writeString(this.f9828c);
            parcel.writeString(this.f9829d);
            parcel.writeString(this.f9830e);
            parcel.writeString(this.f9831f);
        }
    }

    public class a implements Parcelable.Creator<HlsTrackMetadataEntry> {
        @Override // android.os.Parcelable.Creator
        public final HlsTrackMetadataEntry createFromParcel(Parcel parcel) {
            return new HlsTrackMetadataEntry(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final HlsTrackMetadataEntry[] newArray(int i10) {
            return new HlsTrackMetadataEntry[i10];
        }
    }

    public HlsTrackMetadataEntry(Parcel parcel) {
        this.f9823a = parcel.readString();
        this.f9824b = parcel.readString();
        int i10 = parcel.readInt();
        ArrayList arrayList = new ArrayList(i10);
        for (int i11 = 0; i11 < i10; i11++) {
            arrayList.add((VariantInfo) parcel.readParcelable(VariantInfo.class.getClassLoader()));
        }
        this.f9825c = DesugarCollections.unmodifiableList(arrayList);
    }

    public HlsTrackMetadataEntry(String str, String str2, List<VariantInfo> list) {
        this.f9823a = str;
        this.f9824b = str2;
        this.f9825c = DesugarCollections.unmodifiableList(new ArrayList(list));
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ byte[] F() {
        return null;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ void b(u0.a aVar) {
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && HlsTrackMetadataEntry.class == obj.getClass()) {
            HlsTrackMetadataEntry hlsTrackMetadataEntry = (HlsTrackMetadataEntry) obj;
            if (TextUtils.equals(this.f9823a, hlsTrackMetadataEntry.f9823a) && TextUtils.equals(this.f9824b, hlsTrackMetadataEntry.f9824b) && this.f9825c.equals(hlsTrackMetadataEntry.f9825c)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        String str = this.f9823a;
        int iHashCode = (str != null ? str.hashCode() : 0) * 31;
        String str2 = this.f9824b;
        return this.f9825c.hashCode() + ((iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31);
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        StringBuilder sb2 = new StringBuilder("HlsTrackMetadataEntry");
        String str = this.f9823a;
        sb2.append(str != null ? a0.a.c(r.b(" [", str, ", "), this.f9824b, "]") : "");
        return sb2.toString();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9823a);
        parcel.writeString(this.f9824b);
        List<VariantInfo> list = this.f9825c;
        int size = list.size();
        parcel.writeInt(size);
        for (int i11 = 0; i11 < size; i11++) {
            parcel.writeParcelable(list.get(i11), 0);
        }
    }
}
