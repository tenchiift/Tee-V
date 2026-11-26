package com.google.android.material.datepicker;

import android.os.Parcel;
import android.os.Parcelable;
import java.util.Arrays;
import java.util.Calendar;
import java.util.GregorianCalendar;

/* JADX INFO: loaded from: classes.dex */
final class Month implements Comparable, Parcelable {
    public static final Parcelable.Creator<Month> CREATOR = new a();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Calendar f11653a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11654b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f11655c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final int f11656d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final int f11657e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final long f11658f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public String f11659g;

    public class a implements Parcelable.Creator<Month> {
        @Override // android.os.Parcelable.Creator
        public final Month createFromParcel(Parcel parcel) {
            return Month.a(parcel.readInt(), parcel.readInt());
        }

        @Override // android.os.Parcelable.Creator
        public final Month[] newArray(int i10) {
            return new Month[i10];
        }
    }

    public Month(Calendar calendar) {
        calendar.set(5, 1);
        Calendar calendarC = d0.c(calendar);
        this.f11653a = calendarC;
        this.f11654b = calendarC.get(2);
        this.f11655c = calendarC.get(1);
        this.f11656d = calendarC.getMaximum(7);
        this.f11657e = calendarC.getActualMaximum(5);
        this.f11658f = calendarC.getTimeInMillis();
    }

    public static Month a(int i10, int i11) {
        Calendar calendarE = d0.e(null);
        calendarE.set(1, i10);
        calendarE.set(2, i11);
        return new Month(calendarE);
    }

    public static Month c(long j) {
        Calendar calendarE = d0.e(null);
        calendarE.setTimeInMillis(j);
        return new Month(calendarE);
    }

    @Override // java.lang.Comparable
    public final int compareTo(Object obj) {
        return this.f11653a.compareTo(((Month) obj).f11653a);
    }

    @Override // android.os.Parcelable
    public final int describeContents() {
        return 0;
    }

    public final String e() {
        if (this.f11659g == null) {
            this.f11659g = c.b(this.f11653a.getTimeInMillis());
        }
        return this.f11659g;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof Month)) {
            return false;
        }
        Month month = (Month) obj;
        return this.f11654b == month.f11654b && this.f11655c == month.f11655c;
    }

    public final int f(Month month) {
        if (!(this.f11653a instanceof GregorianCalendar)) {
            throw new IllegalArgumentException("Only Gregorian calendars are supported.");
        }
        return (month.f11654b - this.f11654b) + ((month.f11655c - this.f11655c) * 12);
    }

    public final int hashCode() {
        return Arrays.hashCode(new Object[]{Integer.valueOf(this.f11654b), Integer.valueOf(this.f11655c)});
    }

    @Override // android.os.Parcelable
    public final void writeToParcel(Parcel parcel, int i10) {
        parcel.writeInt(this.f11655c);
        parcel.writeInt(this.f11654b);
    }
}
