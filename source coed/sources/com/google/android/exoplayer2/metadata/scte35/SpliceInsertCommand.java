package com.google.android.exoplayer2.metadata.scte35;

import android.os.Parcel;
import android.os.Parcelable;
import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class SpliceInsertCommand extends SpliceCommand {
    public static final Parcelable.Creator<SpliceInsertCommand> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9643a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final boolean f9644b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final boolean f9645c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f9646d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final boolean f9647e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f9648f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final long f9649g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final List<b> f9650h;

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    public final boolean f9651i;
    public final long j;

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    public final int f9652k;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    public final int f9653l;

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    public final int f9654m;

    public class a implements Parcelable.Creator<SpliceInsertCommand> {
        @Override // android.os.Parcelable.Creator
        public final SpliceInsertCommand createFromParcel(Parcel parcel) {
            return new SpliceInsertCommand(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final SpliceInsertCommand[] newArray(int i10) {
            return new SpliceInsertCommand[i10];
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f9655a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final long f9656b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final long f9657c;

        public b(int i10, long j, long j10) {
            this.f9655a = i10;
            this.f9656b = j;
            this.f9657c = j10;
        }
    }

    public SpliceInsertCommand(long j, boolean z10, boolean z11, boolean z12, boolean z13, long j10, long j11, List<b> list, boolean z14, long j12, int i10, int i11, int i12) {
        this.f9643a = j;
        this.f9644b = z10;
        this.f9645c = z11;
        this.f9646d = z12;
        this.f9647e = z13;
        this.f9648f = j10;
        this.f9649g = j11;
        this.f9650h = DesugarCollections.unmodifiableList(list);
        this.f9651i = z14;
        this.j = j12;
        this.f9652k = i10;
        this.f9653l = i11;
        this.f9654m = i12;
    }

    public SpliceInsertCommand(Parcel parcel) {
        this.f9643a = parcel.readLong();
        this.f9644b = parcel.readByte() == 1;
        this.f9645c = parcel.readByte() == 1;
        this.f9646d = parcel.readByte() == 1;
        this.f9647e = parcel.readByte() == 1;
        this.f9648f = parcel.readLong();
        this.f9649g = parcel.readLong();
        int i10 = parcel.readInt();
        ArrayList arrayList = new ArrayList(i10);
        for (int i11 = 0; i11 < i10; i11++) {
            arrayList.add(new b(parcel.readInt(), parcel.readLong(), parcel.readLong()));
        }
        this.f9650h = DesugarCollections.unmodifiableList(arrayList);
        this.f9651i = parcel.readByte() == 1;
        this.j = parcel.readLong();
        this.f9652k = parcel.readInt();
        this.f9653l = parcel.readInt();
        this.f9654m = parcel.readInt();
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeLong(this.f9643a);
        parcel.writeByte(this.f9644b ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f9645c ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f9646d ? (byte) 1 : (byte) 0);
        parcel.writeByte(this.f9647e ? (byte) 1 : (byte) 0);
        parcel.writeLong(this.f9648f);
        parcel.writeLong(this.f9649g);
        List<b> list = this.f9650h;
        int size = list.size();
        parcel.writeInt(size);
        for (int i11 = 0; i11 < size; i11++) {
            b bVar = list.get(i11);
            parcel.writeInt(bVar.f9655a);
            parcel.writeLong(bVar.f9656b);
            parcel.writeLong(bVar.f9657c);
        }
        parcel.writeByte(this.f9651i ? (byte) 1 : (byte) 0);
        parcel.writeLong(this.j);
        parcel.writeInt(this.f9652k);
        parcel.writeInt(this.f9653l);
        parcel.writeInt(this.f9654m);
    }
}
