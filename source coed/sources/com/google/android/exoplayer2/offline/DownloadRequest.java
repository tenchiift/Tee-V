package com.google.android.exoplayer2.offline;

import android.net.Uri;
import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class DownloadRequest implements Parcelable {
    public static final Parcelable.Creator<DownloadRequest> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9673a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f9674b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9675c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final List<StreamKey> f9676d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f9677e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f9678f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final byte[] f9679g;

    public class a implements Parcelable.Creator<DownloadRequest> {
        @Override // android.os.Parcelable.Creator
        public final DownloadRequest createFromParcel(Parcel parcel) {
            return new DownloadRequest(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final DownloadRequest[] newArray(int i10) {
            return new DownloadRequest[i10];
        }
    }

    public DownloadRequest(Parcel parcel) {
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9673a = string;
        this.f9674b = Uri.parse(parcel.readString());
        this.f9675c = parcel.readString();
        int i11 = parcel.readInt();
        ArrayList arrayList = new ArrayList(i11);
        for (int i12 = 0; i12 < i11; i12++) {
            arrayList.add((StreamKey) parcel.readParcelable(StreamKey.class.getClassLoader()));
        }
        this.f9676d = DesugarCollections.unmodifiableList(arrayList);
        this.f9677e = parcel.createByteArray();
        this.f9678f = parcel.readString();
        this.f9679g = parcel.createByteArray();
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (!(obj instanceof DownloadRequest)) {
            return false;
        }
        DownloadRequest downloadRequest = (DownloadRequest) obj;
        return this.f9673a.equals(downloadRequest.f9673a) && this.f9674b.equals(downloadRequest.f9674b) && j0.a(this.f9675c, downloadRequest.f9675c) && this.f9676d.equals(downloadRequest.f9676d) && Arrays.equals(this.f9677e, downloadRequest.f9677e) && j0.a(this.f9678f, downloadRequest.f9678f) && Arrays.equals(this.f9679g, downloadRequest.f9679g);
    }

    public final int hashCode() {
        int iHashCode = (this.f9674b.hashCode() + (this.f9673a.hashCode() * 961)) * 31;
        String str = this.f9675c;
        int iHashCode2 = (Arrays.hashCode(this.f9677e) + ((this.f9676d.hashCode() + ((iHashCode + (str != null ? str.hashCode() : 0)) * 31)) * 31)) * 31;
        String str2 = this.f9678f;
        return Arrays.hashCode(this.f9679g) + ((iHashCode2 + (str2 != null ? str2.hashCode() : 0)) * 31);
    }

    public final String toString() {
        return this.f9675c + ":" + this.f9673a;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9673a);
        parcel.writeString(this.f9674b.toString());
        parcel.writeString(this.f9675c);
        List<StreamKey> list = this.f9676d;
        parcel.writeInt(list.size());
        for (int i11 = 0; i11 < list.size(); i11++) {
            parcel.writeParcelable(list.get(i11), 0);
        }
        parcel.writeByteArray(this.f9677e);
        parcel.writeString(this.f9678f);
        parcel.writeByteArray(this.f9679g);
    }
}
