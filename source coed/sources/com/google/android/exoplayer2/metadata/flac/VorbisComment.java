package com.google.android.exoplayer2.metadata.flac;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import com.huawei.hms.framework.common.ContainerUtils;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class VorbisComment implements Metadata.Entry {
    public static final Parcelable.Creator<VorbisComment> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final String f9576a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f9577b;

    public class a implements Parcelable.Creator<VorbisComment> {
        @Override // android.os.Parcelable.Creator
        public final VorbisComment createFromParcel(Parcel parcel) {
            return new VorbisComment(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final VorbisComment[] newArray(int i10) {
            return new VorbisComment[i10];
        }
    }

    public VorbisComment(Parcel parcel) {
        String string = parcel.readString();
        int i10 = j0.f21513a;
        this.f9576a = string;
        this.f9577b = parcel.readString();
    }

    public VorbisComment(String str, String str2) {
        this.f9576a = str;
        this.f9577b = str2;
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ byte[] F() {
        return null;
    }

    /* JADX WARN: Failed to restore switch over string. Please report as a decompilation issue */
    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final void b(u0.a aVar) {
        String str = this.f9576a;
        str.getClass();
        byte b10 = -1;
        switch (str.hashCode()) {
            case 62359119:
                if (str.equals("ALBUM")) {
                    b10 = 0;
                }
                break;
            case 79833656:
                if (str.equals("TITLE")) {
                    b10 = 1;
                }
                break;
            case 428414940:
                if (str.equals("DESCRIPTION")) {
                    b10 = 2;
                }
                break;
            case 1746739798:
                if (str.equals("ALBUMARTIST")) {
                    b10 = 3;
                }
                break;
            case 1939198791:
                if (str.equals("ARTIST")) {
                    b10 = 4;
                }
                break;
        }
        String str2 = this.f9577b;
        switch (b10) {
            case 0:
                aVar.f5293c = str2;
                break;
            case 1:
                aVar.f5291a = str2;
                break;
            case 2:
                aVar.f5295e = str2;
                break;
            case 3:
                aVar.f5294d = str2;
                break;
            case 4:
                aVar.f5292b = str2;
                break;
        }
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj != null && VorbisComment.class == obj.getClass()) {
            VorbisComment vorbisComment = (VorbisComment) obj;
            if (this.f9576a.equals(vorbisComment.f9576a) && this.f9577b.equals(vorbisComment.f9577b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        return this.f9577b.hashCode() + a0.a.a(527, 31, this.f9576a);
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "VC: " + this.f9576a + ContainerUtils.KEY_VALUE_DELIMITER + this.f9577b;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeString(this.f9576a);
        parcel.writeString(this.f9577b);
    }
}
