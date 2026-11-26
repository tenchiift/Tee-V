package com.google.android.exoplayer2.metadata.emsg;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class EventMessage implements Metadata.Entry {
    public static final Parcelable.Creator<EventMessage> CREATOR;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static final Format f9560g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static final Format f9561h;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9562a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9563b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final long f9564c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final long f9565d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final byte[] f9566e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public int f9567f;

    public class a implements Parcelable.Creator<EventMessage> {
        @Override // android.os.Parcelable.Creator
        public final EventMessage createFromParcel(Parcel parcel) {
            return new EventMessage(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final EventMessage[] newArray(int i10) {
            return new EventMessage[i10];
        }
    }

    static {
        Format.b bVar = new Format.b();
        bVar.f9448k = "application/id3";
        f9560g = new Format(bVar);
        Format.b bVar2 = new Format.b();
        bVar2.f9448k = "application/x-scte35";
        f9561h = new Format(bVar2);
        CREATOR = new a();
    }

    public EventMessage(Parcel parcel) {
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9562a = string;
        this.f9563b = parcel.readString();
        this.f9564c = parcel.readLong();
        this.f9565d = parcel.readLong();
        this.f9566e = parcel.createByteArray();
    }

    public EventMessage(String str, String str2, long j, long j10, byte[] bArr) {
        this.f9562a = str;
        this.f9563b = str2;
        this.f9564c = j;
        this.f9565d = j10;
        this.f9566e = bArr;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final byte[] F() {
        if (p() != null) {
            return this.f9566e;
        }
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
        if (obj != null && EventMessage.class == obj.getClass()) {
            EventMessage eventMessage = (EventMessage) obj;
            if (this.f9564c == eventMessage.f9564c && this.f9565d == eventMessage.f9565d && j0.a(this.f9562a, eventMessage.f9562a) && j0.a(this.f9563b, eventMessage.f9563b) && Arrays.equals(this.f9566e, eventMessage.f9566e)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9567f == 0) {
            String str = this.f9562a;
            int iHashCode = (527 + (str != null ? str.hashCode() : 0)) * 31;
            String str2 = this.f9563b;
            int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
            long j = this.f9564c;
            int i10 = (iHashCode2 + ((int) (j ^ (j >>> 32)))) * 31;
            long j10 = this.f9565d;
            this.f9567f = Arrays.hashCode(this.f9566e) + ((i10 + ((int) (j10 ^ (j10 >>> 32)))) * 31);
        }
        return this.f9567f;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final Format p() {
        String str = this.f9562a;
        str.getClass();
        switch (str) {
            case "urn:scte:scte35:2014:bin":
                return f9561h;
            case "https://aomedia.org/emsg/ID3":
            case "https://developer.apple.com/streaming/emsg-id3":
                return f9560g;
            default:
                return null;
        }
    }

    public final String toString() {
        return "EMSG: scheme=" + this.f9562a + ", id=" + this.f9565d + ", durationMs=" + this.f9564c + ", value=" + this.f9563b;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9562a);
        parcel.writeString(this.f9563b);
        parcel.writeLong(this.f9564c);
        parcel.writeLong(this.f9565d);
        parcel.writeByteArray(this.f9566e);
    }
}
