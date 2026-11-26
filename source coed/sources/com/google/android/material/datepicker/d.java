package com.google.android.material.datepicker;

import android.annotation.SuppressLint;
import android.os.Build;
import android.view.LayoutInflater;
import android.view.View;
import android.view.ViewGroup;
import android.widget.BaseAdapter;
import android.widget.TextView;
import java.util.Calendar;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class d extends BaseAdapter {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final int f11674d;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Calendar f11675a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f11676b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final int f11677c;

    static {
        f11674d = Build.VERSION.SDK_INT >= 26 ? 4 : 1;
    }

    public d() {
        Calendar calendarE = d0.e(null);
        this.f11675a = calendarE;
        this.f11676b = calendarE.getMaximum(7);
        this.f11677c = calendarE.getFirstDayOfWeek();
    }

    public d(int i10) {
        Calendar calendarE = d0.e(null);
        this.f11675a = calendarE;
        this.f11676b = calendarE.getMaximum(7);
        this.f11677c = i10;
    }

    @Override // android.widget.Adapter
    public final int getCount() {
        return this.f11676b;
    }

    @Override // android.widget.Adapter
    public final Object getItem(int i10) {
        int i11 = this.f11676b;
        if (i10 >= i11) {
            return null;
        }
        int i12 = i10 + this.f11677c;
        if (i12 > i11) {
            i12 -= i11;
        }
        return Integer.valueOf(i12);
    }

    @Override // android.widget.Adapter
    public final long getItemId(int i10) {
        return 0L;
    }

    @Override // android.widget.Adapter
    @SuppressLint({"WrongConstant"})
    public final View getView(int i10, View view, ViewGroup viewGroup) {
        TextView textView = (TextView) view;
        if (view == null) {
            textView = (TextView) LayoutInflater.from(viewGroup.getContext()).inflate(R.layout.mtrl_calendar_day_of_week, viewGroup, false);
        }
        int i11 = i10 + this.f11677c;
        int i12 = this.f11676b;
        if (i11 > i12) {
            i11 -= i12;
        }
        Calendar calendar = this.f11675a;
        calendar.set(7, i11);
        textView.setText(calendar.getDisplayName(7, f11674d, textView.getResources().getConfiguration().locale));
        textView.setContentDescription(String.format(viewGroup.getContext().getString(R.string.mtrl_picker_day_of_week_column_header), calendar.getDisplayName(7, 2, Locale.getDefault())));
        return textView;
    }
}
