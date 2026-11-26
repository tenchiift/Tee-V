package com.huawei.openalliance.ad.ppskit.views.viewpager;

import android.os.Parcel;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes3.dex */
public abstract class PPSAbsSavedState implements Parcelable {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final Parcelable f19758b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final PPSAbsSavedState f19757a = new PPSAbsSavedState() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState.1
    };
    public static final Parcelable.Creator<PPSAbsSavedState> CREATOR = new Parcelable.ClassLoaderCreator<PPSAbsSavedState>() { // from class: com.huawei.openalliance.ad.ppskit.views.viewpager.PPSAbsSavedState.2
        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public PPSAbsSavedState createFromParcel(Parcel parcel) {
            return createFromParcel(parcel, null);
        }

        @Override // android.os.Parcelable.ClassLoaderCreator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public PPSAbsSavedState createFromParcel(Parcel parcel, ClassLoader classLoader) {
            if (parcel.readParcelable(classLoader) == null) {
                return PPSAbsSavedState.f19757a;
            }
            throw new IllegalStateException("superState should null");
        }

        @Override // android.os.Parcelable.Creator
        /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
        public PPSAbsSavedState[] newArray(int i10) {
            return new PPSAbsSavedState[i10];
        }
    };

    private PPSAbsSavedState() {
        this.f19758b = null;
    }

    public PPSAbsSavedState(Parcel parcel, ClassLoader classLoader) {
        Parcelable parcelable = parcel.readParcelable(classLoader);
        this.f19758b = parcelable == null ? f19757a : parcelable;
    }

    public PPSAbsSavedState(Parcelable parcelable) {
        if (parcelable == null) {
            throw new IllegalArgumentException("superState must not be null");
        }
        this.f19758b = parcelable == f19757a ? null : parcelable;
    }

    public final Parcelable a() {
        return this.f19758b;
    }

    @Override // android.os.Parcelable
    public int describeContents() {
        return 0;
    }

    @Override // android.os.Parcelable
    public void writeToParcel(Parcel parcel, int i10) {
        parcel.writeParcelable(this.f19758b, i10);
    }
}
