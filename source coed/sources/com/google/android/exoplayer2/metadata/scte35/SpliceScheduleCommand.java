package com.google.android.exoplayer2.metadata.scte35;

import android.os.Parcel;
import android.os.Parcelable;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class SpliceScheduleCommand extends SpliceCommand {
    public static final Parcelable.Creator<SpliceScheduleCommand> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final List<c> f9658a;

    public class a implements Parcelable.Creator<SpliceScheduleCommand> {
        @Override // android.os.Parcelable.Creator
        public final SpliceScheduleCommand createFromParcel(Parcel parcel) {
            return new SpliceScheduleCommand(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final SpliceScheduleCommand[] newArray(int i10) {
            return new SpliceScheduleCommand[i10];
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9659a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f9660b;

        public b(int i10, long j) {
            this.f9659a = i10;
            this.f9660b = j;
        }
    }

    public static final class c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final long f9661a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f9662b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final boolean f9663c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f9664d;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f9665e;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final List<b> f9666f;

        /* JADX INFO: renamed from: g, reason: collision with root package name */
        public final boolean f9667g;

        /* JADX INFO: renamed from: h, reason: collision with root package name */
        public final long f9668h;

        /* JADX INFO: renamed from: i, reason: collision with root package name */
        public final int f9669i;
        public final int j;

        /* JADX INFO: renamed from: k, reason: collision with root package name */
        public final int f9670k;

        public c(long j, boolean z10, boolean z11, boolean z12, ArrayList arrayList, long j10, boolean z13, long j11, int i10, int i11, int i12) {
            this.f9661a = j;
            this.f9662b = z10;
            this.f9663c = z11;
            this.f9664d = z12;
            this.f9666f = DesugarCollections.unmodifiableList(arrayList);
            this.f9665e = j10;
            this.f9667g = z13;
            this.f9668h = j11;
            this.f9669i = i10;
            this.j = i11;
            this.f9670k = i12;
        }

        public c(Parcel parcel) {
            this.f9661a = parcel.readLong();
            this.f9662b = parcel.readByte() == 1;
            this.f9663c = parcel.readByte() == 1;
            this.f9664d = parcel.readByte() == 1;
            int i10 = parcel.readInt();
            ArrayList arrayList = new ArrayList(i10);
            for (int i11 = 0; i11 < i10; i11++) {
                arrayList.add(new b(parcel.readInt(), parcel.readLong()));
            }
            this.f9666f = DesugarCollections.unmodifiableList(arrayList);
            this.f9665e = parcel.readLong();
            this.f9667g = parcel.readByte() == 1;
            this.f9668h = parcel.readLong();
            this.f9669i = parcel.readInt();
            this.j = parcel.readInt();
            this.f9670k = parcel.readInt();
        }
    }

    public SpliceScheduleCommand(Parcel parcel) {
        int i10 = parcel.readInt();
        ArrayList arrayList = new ArrayList(i10);
        for (int i11 = 0; i11 < i10; i11++) {
            arrayList.add(new c(parcel));
        }
        this.f9658a = DesugarCollections.unmodifiableList(arrayList);
    }

    public SpliceScheduleCommand(ArrayList arrayList) {
        this.f9658a = DesugarCollections.unmodifiableList(arrayList);
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        List<c> list = this.f9658a;
        int size = list.size();
        parcel.writeInt(size);
        for (int i11 = 0; i11 < size; i11++) {
            c cVar = list.get(i11);
            parcel.writeLong(cVar.f9661a);
            parcel.writeByte(cVar.f9662b ? (byte) 1 : (byte) 0);
            parcel.writeByte(cVar.f9663c ? (byte) 1 : (byte) 0);
            parcel.writeByte(cVar.f9664d ? (byte) 1 : (byte) 0);
            List<b> list2 = cVar.f9666f;
            int size2 = list2.size();
            parcel.writeInt(size2);
            for (int i12 = 0; i12 < size2; i12++) {
                b bVar = list2.get(i12);
                parcel.writeInt(bVar.f9659a);
                parcel.writeLong(bVar.f9660b);
            }
            parcel.writeLong(cVar.f9665e);
            parcel.writeByte(cVar.f9667g ? (byte) 1 : (byte) 0);
            parcel.writeLong(cVar.f9668h);
            parcel.writeInt(cVar.f9669i);
            parcel.writeInt(cVar.j);
            parcel.writeInt(cVar.f9670k);
        }
    }
}
