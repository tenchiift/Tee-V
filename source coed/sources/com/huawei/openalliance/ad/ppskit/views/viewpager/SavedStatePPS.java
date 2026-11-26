package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes3.dex */
public class SavedStatePPS extends PPSAbsSavedState {
    public static final Parcelable.Creator<SavedStatePPS> CREATOR = new Parcelable.ClassLoaderCreator<SavedStatePPS>() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.SavedStatePPS.1
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public SavedStatePPS createFromParcel(Parcel parcel) {
            return new SavedStatePPS(parcel, null);
        }

        @Override // android.os.Parcelable.ClassLoaderCreator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public SavedStatePPS createFromParcel(Parcel parcel, ClassLoader classLoader) {
            return new SavedStatePPS(parcel, classLoader);
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public SavedStatePPS[] newArray(int i10) {
            return new SavedStatePPS[i10];
        }
    };

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    int f19792b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    Parcelable f19793c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    ClassLoader f19794d;

    public SavedStatePPS(Parcel parcel, ClassLoader classLoader) {
        super(parcel, classLoader);
        classLoader = classLoader == null ? getClass().getClassLoader() : classLoader;
        this.f19792b = parcel.readInt();
        this.f19793c = parcel.readParcelable(classLoader);
        this.f19794d = classLoader;
    }

    public SavedStatePPS(Parcelable parcelable) {
        super(parcelable);
    }

    @Override // com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState, android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i10) {
        super.writeToParcel(parcel, i10);
        parcel.writeInt(this.f19792b);
        parcel.writeParcelable(this.f19793c, i10);
    }
}
