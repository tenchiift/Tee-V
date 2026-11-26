package com.google.android.exoplayer2.metadata.mp4;

import android.os.Parcel;
import android.os.Parcelable;
import c5.u0;
import com.applovin.impl.mediation.ads.d;
import com.google.android.exoplayer2.Format;
import com.google.android.exoplayer2.metadata.Metadata;
import d7.j0;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Locale;

/* JADX INFO: loaded from: classes.dex */
public final class SlowMotionData implements Metadata.Entry {
    public static final Parcelable.Creator<SlowMotionData> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final ArrayList f9634a;

    public static final class Segment implements Parcelable {
        public static final Parcelable.Creator<Segment> CREATOR = new a();

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f9635a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f9636b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final int f9637c;

        public class a implements Parcelable.Creator<Segment> {
            @Override // android.os.Parcelable.Creator
            public final Segment createFromParcel(Parcel parcel) {
                return new Segment(parcel.readLong(), parcel.readLong(), parcel.readInt());
            }

            @Override // android.os.Parcelable.Creator
            public final Segment[] newArray(int i10) {
                return new Segment[i10];
            }
        }

        public Segment(long j, long j10, int i10) {
            d7.a.b(j < j10);
            this.f9635a = j;
            this.f9636b = j10;
            this.f9637c = i10;
        }

        @Override // android.os.Parcelable
        public final int describeContents() {
            return 0;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && Segment.class == obj.getClass()) {
                Segment segment = (Segment) obj;
                if (this.f9635a == segment.f9635a && this.f9636b == segment.f9636b && this.f9637c == segment.f9637c) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            return Arrays.hashCode(new Object[]{Long.valueOf(this.f9635a), Long.valueOf(this.f9636b), Integer.valueOf(this.f9637c)});
        }

        public final String toString() {
            int i10 = j0.f21513a;
            Locale locale = Locale.US;
            StringBuilder sbD = d.d("Segment: startTimeMs=", this.f9635a, ", endTimeMs=");
            sbD.append(this.f9636b);
            sbD.append(", speedDivisor=");
            sbD.append(this.f9637c);
            return sbD.toString();
        }

        @Override // android.os.Parcelable
        public final void writeToParcel(Parcel parcel, int i10) {
            parcel.writeLong(this.f9635a);
            parcel.writeLong(this.f9636b);
            parcel.writeInt(this.f9637c);
        }
    }

    public class a implements Parcelable.Creator<SlowMotionData> {
        @Override // android.os.Parcelable.Creator
        public final SlowMotionData createFromParcel(Parcel parcel) {
            ArrayList arrayList = new ArrayList();
            parcel.readList(arrayList, Segment.class.getClassLoader());
            return new SlowMotionData(arrayList);
        }

        @Override // android.os.Parcelable.Creator
        public final SlowMotionData[] newArray(int i10) {
            return new SlowMotionData[i10];
        }
    }

    public SlowMotionData(ArrayList arrayList) {
        this.f9634a = arrayList;
        boolean z10 = false;
        if (!arrayList.isEmpty()) {
            long j = ((Segment) arrayList.get(0)).f9636b;
            for (int i10 = 1; i10 < arrayList.size(); i10++) {
                if (((Segment) arrayList.get(i10)).f9635a < j) {
                    z10 = true;
                    break;
                }
                j = ((Segment) arrayList.get(i10)).f9636b;
            }
        }
        d7.a.b(!z10);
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
        if (obj == null || SlowMotionData.class != obj.getClass()) {
            return false;
        }
        return this.f9634a.equals(((SlowMotionData) obj).f9634a);
    }

    public final int hashCode() {
        return this.f9634a.hashCode();
    }

    @Override // com.google.android.exoplayer2.metadata.Metadata.Entry
    public final /* synthetic */ Format p() {
        return null;
    }

    public final String toString() {
        return "SlowMotion: segments=" + this.f9634a;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeList(this.f9634a);
    }
}
