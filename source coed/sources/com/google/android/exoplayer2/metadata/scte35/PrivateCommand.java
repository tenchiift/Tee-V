package com.google.android.exoplayer2.metadata.scte35;

import android.os.Parcel;
import android.os.Parcelable;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class PrivateCommand extends SpliceCommand {
    public static final Parcelable.Creator<PrivateCommand> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f9640a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final long f9641b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final byte[] f9642c;

    public class a implements Parcelable.Creator<PrivateCommand> {
        @Override // android.os.Parcelable.Creator
        public final PrivateCommand createFromParcel(Parcel parcel) {
            return new PrivateCommand(parcel);
        }

        @Override // android.os.Parcelable.Creator
        public final PrivateCommand[] newArray(int i10) {
            return new PrivateCommand[i10];
        }
    }

    public PrivateCommand(long j, byte[] bArr, long j10) {
        this.f9640a = j10;
        this.f9641b = j;
        this.f9642c = bArr;
    }

    public PrivateCommand(Parcel parcel) {
        this.f9640a = parcel.readLong();
        this.f9641b = parcel.readLong();
        byte[] bArrCreateByteArray = parcel.createByteArray();
        int i10 = j0.f21513a;
        this.f9642c = bArrCreateByteArray;
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeLong(this.f9640a);
        parcel.writeLong(this.f9641b);
        parcel.writeByteArray(this.f9642c);
    }
}
