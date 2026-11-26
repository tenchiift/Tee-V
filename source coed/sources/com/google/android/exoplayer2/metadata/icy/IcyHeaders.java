package com.google.android.exoplayer2.metadata.icy;

import a0.f;
import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import d7.j0;
import d7.p;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public final class IcyHeaders implements Metadata.Entry {
    public static final Parcelable.Creator<IcyHeaders> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9578a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9579b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f9580c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f9581d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f9582e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f9583f;

    public class a implements Parcelable.Creator<IcyHeaders> {
        @Override // android.os.Parcelable.Creator
        public final IcyHeaders createFromParcel(Parcel parcel) {
            return new IcyHeaders(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final IcyHeaders[] newArray(int i10) {
            return new IcyHeaders[i10];
        }
    }

    public IcyHeaders(int i10, int i11, String str, String str2, String str3, boolean z10) {
        d7.a.b(i11 == -1 || i11 > 0);
        this.f9578a = i10;
        this.f9579b = str;
        this.f9580c = str2;
        this.f9581d = str3;
        this.f9582e = z10;
        this.f9583f = i11;
    }

    public IcyHeaders(Parcel parcel) {
        this.f9578a = parcel.readInt();
        this.f9579b = parcel.readString();
        this.f9580c = parcel.readString();
        this.f9581d = parcel.readString();
        int i10 = j0.f21513a;
        this.f9582e = parcel.readInt() != 0;
        this.f9583f = parcel.readInt();
    }

    public static IcyHeaders a(Map<String, List<String>> map) {
        boolean z10;
        int i10;
        String str;
        String str2;
        String str3;
        boolean zEquals;
        int i11;
        int i12;
        List<String> list = map.get("icy-br");
        boolean z11 = true;
        int i13 = -1;
        if (list != null) {
            String str4 = list.get(0);
            try {
                i12 = Integer.parseInt(str4) * 1000;
                if (i12 > 0) {
                    z10 = true;
                } else {
                    try {
                        p.f("IcyHeaders", "Invalid bitrate: " + str4);
                        z10 = false;
                        i12 = -1;
                    } catch (NumberFormatException unused) {
                        f.c("Invalid bitrate header: ", str4, "IcyHeaders");
                        i10 = i12;
                        z10 = false;
                    }
                }
                i10 = i12;
            } catch (NumberFormatException unused2) {
                i12 = -1;
            }
        } else {
            z10 = false;
            i10 = -1;
        }
        List<String> list2 = map.get("icy-genre");
        if (list2 != null) {
            str = list2.get(0);
            z10 = true;
        } else {
            str = null;
        }
        List<String> list3 = map.get("icy-name");
        if (list3 != null) {
            str2 = list3.get(0);
            z10 = true;
        } else {
            str2 = null;
        }
        List<String> list4 = map.get("icy-url");
        if (list4 != null) {
            str3 = list4.get(0);
            z10 = true;
        } else {
            str3 = null;
        }
        List<String> list5 = map.get("icy-pub");
        if (list5 != null) {
            zEquals = list5.get(0).equals("1");
            z10 = true;
        } else {
            zEquals = false;
        }
        List<String> list6 = map.get("icy-metaint");
        if (list6 != null) {
            String str5 = list6.get(0);
            try {
                int i14 = Integer.parseInt(str5);
                if (i14 > 0) {
                    i13 = i14;
                } else {
                    try {
                        p.f("IcyHeaders", "Invalid metadata interval: " + str5);
                        z11 = z10;
                    } catch (NumberFormatException unused3) {
                        i13 = i14;
                        f.c("Invalid metadata interval: ", str5, "IcyHeaders");
                    }
                }
                z10 = z11;
            } catch (NumberFormatException unused4) {
            }
            i11 = i13;
        } else {
            i11 = -1;
        }
        if (z10) {
            return new IcyHeaders(i10, i11, str, str2, str3, zEquals);
        }
        return null;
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
        if (obj != null && IcyHeaders.class == obj.getClass()) {
            IcyHeaders icyHeaders = (IcyHeaders) obj;
            if (this.f9578a == icyHeaders.f9578a && j0.a(this.f9579b, icyHeaders.f9579b) && j0.a(this.f9580c, icyHeaders.f9580c) && j0.a(this.f9581d, icyHeaders.f9581d) && this.f9582e == icyHeaders.f9582e && this.f9583f == icyHeaders.f9583f) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        int i10 = (527 + this.f9578a) * 31;
        String str = this.f9579b;
        int iHashCode = (i10 + (str != null ? str.hashCode() : 0)) * 31;
        String str2 = this.f9580c;
        int iHashCode2 = (iHashCode + (str2 != null ? str2.hashCode() : 0)) * 31;
        String str3 = this.f9581d;
        return ((((iHashCode2 + (str3 != null ? str3.hashCode() : 0)) * 31) + (this.f9582e ? 1 : 0)) * 31) + this.f9583f;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "IcyHeaders: name=\"" + this.f9580c + "\", genre=\"" + this.f9579b + "\", bitrate=" + this.f9578a + ", metadataInterval=" + this.f9583f;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f9578a);
        parcel.writeString(this.f9579b);
        parcel.writeString(this.f9580c);
        parcel.writeString(this.f9581d);
        int i11 = j0.f21513a;
        parcel.writeInt(this.f9582e ? 1 : 0);
        parcel.writeInt(this.f9583f);
    }
}
