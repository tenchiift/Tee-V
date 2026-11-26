package com.huawei.openalliance.ad.ppskit.utils;

import java.text.SimpleDateFormat;
import java.util.Calendar;
import java.util.Date;
import java.util.Locale;

/* JADX INFO: loaded from: classes3.dex */
public class dm {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final int f18645a = 8;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18646b = "UTC";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final String f18647c = "Z";

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18648d = ":";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f18649e = 0;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final int f18650f = 3;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18651g = "yyyy-MM-dd HH:mm:ss";

    public static long a(int i10, int i11) {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, i10);
        calendar.set(12, i11);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTimeInMillis();
    }

    public static long a(long j, int i10) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        calendar.add(5, i10);
        return calendar.getTimeInMillis();
    }

    public static String a() {
        StringBuilder sb2 = new StringBuilder(new SimpleDateFormat(f18647c, Locale.getDefault()).format(new Date()));
        sb2.insert(3, ":");
        sb2.insert(0, f18646b);
        return sb2.toString();
    }

    public static String a(long j) {
        return ay.a("yyyy-MM-dd HH:mm:ss.SSSZ").format(new Date(j));
    }

    public static String a(Date date) {
        return ay.a(f18651g).format(date);
    }

    public static void a(Calendar calendar) {
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
    }

    public static boolean a(int i10) {
        return i10 < 8;
    }

    public static long b() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        calendar.add(5, -1);
        return calendar.getTimeInMillis();
    }

    public static long b(long j) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTimeInMillis(j);
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTimeInMillis();
    }

    public static long c() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTimeInMillis();
    }

    public static boolean c(long j) {
        Calendar calendar = Calendar.getInstance();
        int i10 = calendar.get(5);
        calendar.setTimeInMillis(j);
        return i10 == calendar.get(5);
    }

    public static long d() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        calendar.add(14, -1);
        return calendar.getTimeInMillis();
    }

    public static long e() {
        Calendar calendar = Calendar.getInstance();
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        calendar.add(14, -1);
        return calendar.getTimeInMillis();
    }

    public static String f() {
        return a(System.currentTimeMillis());
    }
}
