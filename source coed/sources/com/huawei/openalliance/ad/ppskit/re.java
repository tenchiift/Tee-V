package com.huawei.openalliance.ad.ppskit;

import android.app.AlarmManager;
import android.app.PendingIntent;
import android.content.Context;
import android.content.Intent;
import com.applovin.impl.mediation.ads.d;

/* JADX INFO: loaded from: classes3.dex */
public class re {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f17494a = "AlarmTools";

    public static void a(Context context, Intent intent, long j, long j10) {
        StringBuilder sbD = d.d("set window alarm interval:", j, "ms,window:");
        sbD.append(j10);
        lw.b(f17494a, sbD.toString());
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        if (alarmManager == null) {
            lw.d(f17494a, "fail to get alarm manager");
            return;
        }
        PendingIntent broadcast = PendingIntent.getBroadcast(context, 0, intent, 201326592);
        long jCurrentTimeMillis = System.currentTimeMillis() + j;
        lw.a(f17494a, "next alarm time is %s", Long.valueOf(jCurrentTimeMillis));
        alarmManager.setWindow(0, jCurrentTimeMillis, j10, broadcast);
    }

    public static void a(Context context, String str) {
        lw.b(f17494a, "enter cancelAlarm(Action=" + str);
        AlarmManager alarmManager = (AlarmManager) context.getSystemService("alarm");
        Intent intent = new Intent(str);
        intent.setPackage(context.getPackageName());
        alarmManager.cancel(PendingIntent.getBroadcast(context, 0, intent, 67108864));
    }
}
