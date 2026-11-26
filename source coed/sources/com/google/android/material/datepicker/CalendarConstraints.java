package com.google.android.material.datepicker;

import android.os.Parcel;
import android.os.Parcelable;
import j$.util.Objects;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class CalendarConstraints implements Parcelable {
    public static final Parcelable.Creator<CalendarConstraints> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Month f11640a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Month f11641b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final DateValidator f11642c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final Month f11643d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11644e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final int f11645f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final int f11646g;

    public interface DateValidator extends Parcelable {
        boolean d(long j);
    }

    public class a implements Parcelable.Creator<CalendarConstraints> {
        @Override // android.os.Parcelable.Creator
        public final CalendarConstraints createFromParcel(Parcel parcel) {
            return new CalendarConstraints((Month) parcel.readParcelable(Month.class.getClassLoader()), (Month) parcel.readParcelable(Month.class.getClassLoader()), (DateValidator) parcel.readParcelable(DateValidator.class.getClassLoader()), (Month) parcel.readParcelable(Month.class.getClassLoader()), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final CalendarConstraints[] newArray(int i10) {
            return new CalendarConstraints[i10];
        }
    }

    public static final class b {

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public static final /* synthetic */ int f11647c = 0;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public Long f11648a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public DateValidator f11649b;

        static {
            d0.a(Month.a(1900, 0).f11658f);
            d0.a(Month.a(2100, 11).f11658f);
        }
    }

    public CalendarConstraints(Month month, Month month2, DateValidator dateValidator, Month month3, int i10) {
        Objects.requireNonNull(month, "start cannot be null");
        Objects.requireNonNull(month2, "end cannot be null");
        Objects.requireNonNull(dateValidator, "validator cannot be null");
        this.f11640a = month;
        this.f11641b = month2;
        this.f11643d = month3;
        this.f11644e = i10;
        this.f11642c = dateValidator;
        if (month3 != null && month.f11653a.compareTo(month3.f11653a) > 0) {
            throw new IllegalArgumentException("start Month cannot be after current Month");
        }
        if (month3 != null && month3.f11653a.compareTo(month2.f11653a) > 0) {
            throw new IllegalArgumentException("current Month cannot be after end Month");
        }
        if (i10 < 0 || i10 > d0.e(null).getMaximum(7)) {
            throw new IllegalArgumentException("firstDayOfWeek is not valid");
        }
        this.f11646g = month.f(month2) + 1;
        this.f11645f = (month2.f11655c - month.f11655c) + 1;
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof CalendarConstraints)) {
            return false;
        }
        CalendarConstraints calendarConstraints = (CalendarConstraints) obj;
        return this.f11640a.equals(calendarConstraints.f11640a) && this.f11641b.equals(calendarConstraints.f11641b) && Objects.equals(this.f11643d, calendarConstraints.f11643d) && this.f11644e == calendarConstraints.f11644e && this.f11642c.equals(calendarConstraints.f11642c);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{this.f11640a, this.f11641b, this.f11643d, Integer.valueOf(this.f11644e), this.f11642c});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeParcelable(this.f11640a, 0);
        parcel.writeParcelable(this.f11641b, 0);
        parcel.writeParcelable(this.f11643d, 0);
        parcel.writeParcelable(this.f11642c, 0);
        parcel.writeInt(this.f11644e);
    }
}
