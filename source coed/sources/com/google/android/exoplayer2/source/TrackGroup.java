package com.google.android.exoplayer2.source;

import a0.g;
import android.os.Parcel;
import android.os.Parcelable;
import com.google.android.exoplayer2.Format;
import d7.p;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class TrackGroup implements Parcelable {
    public static final Parcelable.Creator<TrackGroup> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f9688a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Format[] f9689b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f9690c;

    public class a implements Parcelable.Creator<TrackGroup> {
        @Override // android.os.Parcelable.Creator
        public final TrackGroup createFromParcel(Parcel parcel) {
            return new TrackGroup(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final TrackGroup[] newArray(int i10) {
            return new TrackGroup[i10];
        }
    }

    public TrackGroup(Parcel parcel) {
        int i10 = parcel.readInt();
        this.f9688a = i10;
        this.f9689b = new Format[i10];
        for (int i11 = 0; i11 < this.f9688a; i11++) {
            this.f9689b[i11] = (Format) parcel.readParcelable(Format.class.getClassLoader());
        }
    }

    public TrackGroup(Format... formatArr) {
        d7.a.d(formatArr.length > 0);
        this.f9689b = formatArr;
        this.f9688a = formatArr.length;
        String str = formatArr[0].f9417c;
        str = (str == null || str.equals("und")) ? "" : str;
        int i10 = formatArr[0].f9419e | 16384;
        for (int i11 = 1; i11 < formatArr.length; i11++) {
            String str2 = formatArr[i11].f9417c;
            if (!str.equals((str2 == null || str2.equals("und")) ? "" : str2)) {
                c("languages", i11, formatArr[0].f9417c, formatArr[i11].f9417c);
                return;
            } else {
                if (i10 != (formatArr[i11].f9419e | 16384)) {
                    c("role flags", i11, Integer.toBinaryString(formatArr[0].f9419e), Integer.toBinaryString(formatArr[i11].f9419e));
                    return;
                }
            }
        }
    }

    public static void c(String str, int i10, String str2, String str3) {
        StringBuilder sbF = g.f("Different ", str, " combined in one TrackGroup: '", str2, "' (track 0) and '");
        sbF.append(str3);
        sbF.append("' (track ");
        sbF.append(i10);
        sbF.append(")");
        p.c("TrackGroup", "", new IllegalStateException(sbF.toString()));
    }

    public final int a(Format format) {
        int i10 = 0;
        while (true) {
            Format[] formatArr = this.f9689b;
            if (i10 >= formatArr.length) {
                return -1;
            }
            if (format == formatArr[i10]) {
                return i10;
            }
            i10++;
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
        if (obj != null && TrackGroup.class == obj.getClass()) {
            TrackGroup trackGroup = (TrackGroup) obj;
            if (this.f9688a == trackGroup.f9688a && Arrays.equals(this.f9689b, trackGroup.f9689b)) {
                return true;
            }
        }
        return false;
    }

    public final int hashCode() {
        if (this.f9690c == 0) {
            this.f9690c = 527 + Arrays.hashCode(this.f9689b);
        }
        return this.f9690c;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        int i11 = this.f9688a;
        parcel.writeInt(i11);
        for (int i12 = 0; i12 < i11; i12++) {
            parcel.writeParcelable(this.f9689b[i12], 0);
        }
    }
}
