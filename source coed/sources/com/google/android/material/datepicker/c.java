package com.google.android.material.datepicker;

import android.content.Context;
import android.os.Build;
import android.text.format.DateUtils;
import j$.util.DesugarTimeZone;
import java.text.DateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes.dex */
public final class c {
    public static String a(Context context, long j, boolean z10, boolean z11, boolean z12) {
        String str;
        Calendar calendarD = d0.d();
        Calendar calendarE = d0.e(null);
        calendarE.setTimeInMillis(j);
        if (calendarD.get(1) == calendarE.get(1)) {
            Locale locale = Locale.getDefault();
            if (Build.VERSION.SDK_INT >= 24) {
                str = d0.b(locale, "MMMMEEEEd").format(new Date(j));
            } else {
                DateFormat dateInstance = DateFormat.getDateInstance(0, locale);
                dateInstance.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                str = dateInstance.format(new Date(j));
            }
        } else {
            Locale locale2 = Locale.getDefault();
            if (Build.VERSION.SDK_INT >= 24) {
                str = d0.b(locale2, "yMMMMEEEEd").format(new Date(j));
            } else {
                DateFormat dateInstance2 = DateFormat.getDateInstance(0, locale2);
                dateInstance2.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
                str = dateInstance2.format(new Date(j));
            }
        }
        if (z10) {
            str = String.format(context.getString(R.string.mtrl_picker_today_description), str);
        }
        if (z11) {
            return String.format(context.getString(R.string.mtrl_picker_start_date_description), str);
        }
        return z12 ? String.format(context.getString(R.string.mtrl_picker_end_date_description), str) : str;
    }

    public static String b(long j) {
        return Build.VERSION.SDK_INT >= 24 ? d0.b(Locale.getDefault(), "yMMMM").format(new Date(j)) : DateUtils.formatDateTime(null, j, 8228);
    }
}
