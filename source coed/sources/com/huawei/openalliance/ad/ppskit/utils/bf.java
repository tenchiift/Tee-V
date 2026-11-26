package com.huawei.openalliance.ad.ppskit.utils;

import android.app.Activity;
import android.app.AlertDialog;
import android.content.ContentUris;
import android.content.ContentValues;
import android.content.Context;
import android.content.DialogInterface;
import android.database.Cursor;
import android.net.Uri;
import android.webkit.JavascriptInterface;
import android.widget.Toast;
import com.huawei.openalliance.ad.ppskit.beans.AgendaBean;
import com.huawei.openalliance.ad.ppskit.db.bean.ContentRecord;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.views.PPSWebView;
import j$.util.DesugarTimeZone;
import java.util.Calendar;
import java.util.Date;
import java.util.TimeZone;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public class bf {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18388a = "IPPSAppointJs";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final int f18389b = 11;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18390c = 12;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f18391d = "content://com.android.calendar/calendars";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final String f18392e = "content://com.android.calendar/events";

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String f18393f = "content://com.android.calendar/reminders";

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f18394g = "pps";

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    private static final String f18395h = "pps";

    /* JADX INFO: renamed from: i, reason: collision with root package name */
    private static final String f18396i = "com.android.huawei";
    private static final String j = "PPS账户";

    /* JADX INFO: renamed from: k, reason: collision with root package name */
    private static final long f18397k = 86400000;

    /* JADX INFO: renamed from: l, reason: collision with root package name */
    private static String[] f18398l = {"android.permission.READ_CALENDAR", "android.permission.WRITE_CALENDAR"};

    /* JADX INFO: renamed from: m, reason: collision with root package name */
    private Context f18399m;

    /* JADX INFO: renamed from: n, reason: collision with root package name */
    private String f18400n;

    /* JADX INFO: renamed from: o, reason: collision with root package name */
    private ContentRecord f18401o;

    /* JADX INFO: renamed from: p, reason: collision with root package name */
    private PPSWebView f18402p;

    /* JADX INFO: renamed from: q, reason: collision with root package name */
    private com.huawei.openalliance.ad.ppskit.aw f18403q;

    /* JADX INFO: renamed from: r, reason: collision with root package name */
    private String f18404r;

    /* JADX INFO: renamed from: s, reason: collision with root package name */
    private AgendaBean f18405s;

    /* JADX INFO: renamed from: t, reason: collision with root package name */
    private String f18406t;
    private String u;

    public bf(Context context, String str, ContentRecord contentRecord, PPSWebView pPSWebView) {
        lw.b(f18388a, "IPPSAppointJs init");
        this.f18399m = context;
        this.f18400n = str;
        this.f18401o = contentRecord;
        this.f18402p = pPSWebView;
        this.f18403q = new com.huawei.openalliance.ad.ppskit.aw(context);
    }

    private long a(Date date) {
        Calendar calendar = Calendar.getInstance();
        calendar.setTime(date);
        calendar.setTimeZone(DesugarTimeZone.getTimeZone("UTC"));
        calendar.set(11, 0);
        calendar.set(12, 0);
        calendar.set(13, 0);
        calendar.set(14, 0);
        return calendar.getTime().getTime();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void a(final String str, final int i10, final int i11) {
        dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.7
            @Override // java.lang.Runnable
            public void run() {
                if (bf.this.a(str)) {
                    bf.this.f18402p.getWebView().loadUrl("javascript:" + str + "(" + i10 + ")");
                }
                bf bfVar = bf.this;
                if (bfVar.a(bfVar.f18401o)) {
                    return;
                }
                Toast.makeText(bf.this.f18399m.getApplicationContext(), i11, 0).show();
            }
        });
    }

    private boolean a(AgendaBean agendaBean) {
        return agendaBean.c() <= 0 || agendaBean.d() <= 0 || agendaBean.c() > agendaBean.d();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(ContentRecord contentRecord) {
        if (contentRecord == null) {
            return false;
        }
        return "2".equals(contentRecord.aa()) || "1".equals(contentRecord.aa());
    }

    /* JADX INFO: Access modifiers changed from: private */
    public boolean a(String str) {
        if (de.a(str)) {
            return false;
        }
        return str.matches("^[0-9a-zA-Z_]+$");
    }

    private void b() {
        new AlertDialog.Builder(this.f18399m).setTitle(R.string.hiad_calender_dialog).setMessage(R.string.hiad_calender_cancel_dialog_message).setNegativeButton(R.string.hiad_dialog_cancel, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.2
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                lw.c(bf.f18388a, "cancel failed: not allowed");
                bf bfVar = bf.this;
                bfVar.a(bfVar.u, 4, R.string.hiad_calender_cancel_failed);
                bf.this.f18403q.c(bf.this.f18400n, bf.this.f18401o, 4);
            }
        }).setPositiveButton(R.string.hiad_calender_delete, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.1
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                bf.this.c();
            }
        }).setCancelable(false).create().show();
    }

    private void b(String str) {
        Cursor cursorC = c(str);
        if (cursorC != null) {
            try {
                if (cursorC.getCount() != 0) {
                    if (cursorC.getCount() > 0) {
                        cursorC.moveToFirst();
                        while (!cursorC.isAfterLast()) {
                            Uri uriWithAppendedId = ContentUris.withAppendedId(Uri.parse(f18392e), cursorC.getInt(cursorC.getColumnIndex(com.huawei.openalliance.ad.ppskit.db.bean.a.ID)));
                            if (!ay.a(this.f18399m, uriWithAppendedId)) {
                                lw.c(f18388a, "provider uri invalid.");
                                a(this.u, 9, R.string.hiad_calender_cancel_failed);
                                this.f18403q.c(this.f18400n, this.f18401o, 9);
                                cursorC.close();
                                return;
                            }
                            if (this.f18399m.getContentResolver().delete(uriWithAppendedId, null, null) == -1) {
                                lw.c(f18388a, "cancel failed: delete error");
                                a(this.u, 7, R.string.hiad_calender_cancel_failed);
                                this.f18403q.c(this.f18400n, this.f18401o, 7);
                                cursorC.close();
                                return;
                            }
                            cursorC.moveToNext();
                        }
                        lw.b(f18388a, "cancel success");
                        a(this.u, 0, R.string.hiad_calender_cancel_success);
                        this.f18403q.b(this.f18400n, this.f18401o, 0);
                    }
                    cursorC.close();
                    return;
                }
            } catch (Throwable th2) {
                try {
                    lw.c(f18388a, "cancel failed: delete error= " + th2.getClass().getSimpleName());
                    a(this.u, 7, R.string.hiad_calender_cancel_failed);
                    this.f18403q.c(this.f18400n, this.f18401o, 7);
                    if (cursorC != null) {
                        return;
                    } else {
                        return;
                    }
                } finally {
                    if (cursorC != null) {
                        cursorC.close();
                    }
                }
            }
        }
        lw.b(f18388a, "cancel success: not exist");
        a(this.u, 8, R.string.hiad_calender_cancel_success);
        this.f18403q.b(this.f18400n, this.f18401o, 8);
        if (cursorC != null) {
            cursorC.close();
        }
    }

    private Cursor c(String str) {
        try {
            Uri uri = Uri.parse(f18392e);
            if (ay.a(this.f18399m, uri)) {
                return this.f18399m.getContentResolver().query(uri, null, "title=?", new String[]{str}, null);
            }
            lw.c(f18388a, "provider uri invalid.");
            return null;
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("query failed: error= ", f18388a, th2);
            return null;
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void c() {
        if (cm.a(this.f18399m, f18398l)) {
            b(this.f18406t);
        } else {
            lw.b(f18388a, "cancel, request permissions");
            cm.a((Activity) this.f18399m, f18398l, 12);
        }
    }

    private void d() {
        new AlertDialog.Builder(this.f18399m).setTitle(R.string.hiad_calender_dialog).setMessage(R.string.hiad_calender_appoint_dialog_message).setNegativeButton(R.string.hiad_dialog_cancel, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.4
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                lw.c(bf.f18388a, "appoint failed: not allowed");
                bf bfVar = bf.this;
                bfVar.a(bfVar.f18404r, 4, R.string.hiad_calender_appoint_failed);
                bf.this.f18403q.a(bf.this.f18400n, bf.this.f18401o, 4);
            }
        }).setPositiveButton(R.string.hiad_calender_add, new DialogInterface.OnClickListener() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.3
            @Override // android.content.DialogInterface.OnClickListener
            public void onClick(DialogInterface dialogInterface, int i10) {
                bf.this.e();
            }
        }).setCancelable(false).create().show();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void e() {
        if (!cm.a(this.f18399m, f18398l)) {
            lw.b(f18388a, "request permissions");
            cm.a((Activity) this.f18399m, f18398l, 11);
        } else {
            if (!a()) {
                a(this.f18405s, this.f18404r);
                return;
            }
            lw.c(f18388a, "appoint failed: already appointed");
            a(this.f18404r, 3, R.string.hiad_calender_already_appoint);
            this.f18403q.a(this.f18400n, this.f18401o, 3);
        }
    }

    private int f() {
        Cursor cursorQuery = this.f18399m.getContentResolver().query(Uri.parse(f18391d), null, null, null, null);
        if (cursorQuery == null) {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
            return -1;
        }
        try {
            if (cursorQuery.getCount() <= 0) {
                return -1;
            }
            cursorQuery.moveToFirst();
            return cursorQuery.getInt(cursorQuery.getColumnIndex(com.huawei.openalliance.ad.ppskit.db.bean.a.ID));
        } finally {
            cursorQuery.close();
        }
    }

    private long g() {
        try {
            TimeZone timeZone = TimeZone.getDefault();
            ContentValues contentValues = new ContentValues();
            contentValues.put("name", "pps");
            contentValues.put("account_type", f18396i);
            contentValues.put("account_name", "pps");
            contentValues.put("calendar_displayName", j);
            contentValues.put("calendar_color", (Integer) (-16776961));
            contentValues.put("visible", (Integer) 1);
            contentValues.put("calendar_access_level", (Integer) 700);
            contentValues.put("ownerAccount", "pps");
            contentValues.put("sync_events", (Integer) 1);
            contentValues.put("calendar_timezone", timeZone.getID());
            contentValues.put("canOrganizerRespond", (Integer) 0);
            Uri uriBuild = Uri.parse(f18391d).buildUpon().appendQueryParameter("caller_is_syncadapter", "true").appendQueryParameter("account_type", f18396i).appendQueryParameter("account_name", "pps").build();
            if (!ay.a(this.f18399m, uriBuild)) {
                lw.c(f18388a, "provider uri invalid.");
                return -1L;
            }
            Uri uriInsert = this.f18399m.getContentResolver().insert(uriBuild, contentValues);
            if (uriInsert == null) {
                return -1L;
            }
            return ContentUris.parseId(uriInsert);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("addCalendarAccount error: ", f18388a, th2);
            return -1L;
        }
    }

    private int h() {
        int iF = f();
        if (iF >= 0) {
            return iF;
        }
        if (g() >= 0) {
            return f();
        }
        return -1;
    }

    private Cursor i() {
        try {
            Uri uri = Uri.parse(f18392e);
            if (!ay.a(this.f18399m, uri)) {
                lw.c(f18388a, "provider uri invalid.");
                return null;
            }
            if (this.f18405s.e() == 0) {
                Calendar calendar = Calendar.getInstance();
                calendar.setTimeInMillis(this.f18405s.c());
                long time = calendar.getTime().getTime();
                calendar.setTimeInMillis(this.f18405s.d());
                return this.f18399m.getContentResolver().query(uri, null, "title=? and dtstart=? and dtend=?", new String[]{this.f18405s.a(), String.valueOf(time), String.valueOf(calendar.getTime().getTime())}, null);
            }
            long jA = a(new Date(this.f18405s.c()));
            long jA2 = a(new Date(this.f18405s.d()));
            if (jA == jA2 || this.f18405s.d() >= jA2) {
                lw.a(f18388a, "add one day");
                jA2 += 86400000;
            }
            lw.c(f18388a, "startTime = %s   endTime= %s", Long.valueOf(jA), Long.valueOf(jA2));
            return this.f18399m.getContentResolver().query(uri, null, "title=? and dtstart=? and dtend=?", new String[]{this.f18405s.a(), String.valueOf(jA), String.valueOf(jA2)}, null);
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("query failed: error= ", f18388a, th2);
            return null;
        }
    }

    public void a(AgendaBean agendaBean, String str) {
        String strF;
        int iH = h();
        if (iH < 0) {
            lw.c(f18388a, "appoint failed: get calendar account error");
            a(this.f18404r, 6, R.string.hiad_calender_appoint_failed);
            this.f18403q.a(this.f18400n, this.f18401o, 6);
            return;
        }
        try {
            ContentValues contentValues = new ContentValues();
            contentValues.put(com.huawei.openalliance.ad.constant.w.ck, agendaBean.a());
            contentValues.put("description", agendaBean.h());
            contentValues.put("eventLocation", agendaBean.b());
            contentValues.put("calendar_id", Integer.valueOf(iH));
            if (agendaBean.e() == 0) {
                Calendar calendar = Calendar.getInstance();
                calendar.setTimeInMillis(agendaBean.c());
                contentValues.put("dtstart", Long.valueOf(calendar.getTime().getTime()));
                calendar.setTimeInMillis(agendaBean.d());
                contentValues.put("dtend", Long.valueOf(calendar.getTime().getTime()));
                strF = agendaBean.f();
            } else {
                long jA = a(new Date(agendaBean.c()));
                long jA2 = a(new Date(agendaBean.d()));
                if (jA == jA2 || agendaBean.d() >= jA2) {
                    lw.a(f18388a, "add one day");
                    jA2 += 86400000;
                }
                contentValues.put("dtstart", Long.valueOf(jA));
                contentValues.put("dtend", Long.valueOf(jA2));
                strF = "UTC";
            }
            contentValues.put("eventTimezone", strF);
            contentValues.put("allDay", Integer.valueOf(agendaBean.e()));
            contentValues.put("hasAlarm", (Integer) 1);
            contentValues.put("guestsCanModify", (Integer) 1);
            Uri uri = Uri.parse(f18392e);
            if (!ay.a(this.f18399m, uri)) {
                lw.c(f18388a, "provider uri invalid.");
                a(this.f18404r, 9, R.string.hiad_calender_appoint_failed);
                this.f18403q.a(this.f18400n, this.f18401o, 9);
                return;
            }
            Uri uriInsert = this.f18399m.getContentResolver().insert(uri, contentValues);
            if (uriInsert == null) {
                lw.c(f18388a, "appoint failed: insert error");
                a(this.f18404r, 7, R.string.hiad_calender_appoint_failed);
                this.f18403q.a(this.f18400n, this.f18401o, 7);
                return;
            }
            lw.b(f18388a, "appoint success");
            a(this.f18404r, 0, R.string.hiad_calender_appoint_success);
            this.f18403q.a(this.f18400n, this.f18401o);
            if (agendaBean.g() == null || agendaBean.g().intValue() < 0) {
                return;
            }
            ContentValues contentValues2 = new ContentValues();
            contentValues2.put("event_id", Long.valueOf(ContentUris.parseId(uriInsert)));
            contentValues2.put("minutes", agendaBean.g());
            contentValues2.put("method", (Integer) 1);
            Uri uri2 = Uri.parse(f18393f);
            if (!ay.a(this.f18399m, uri2)) {
                lw.c(f18388a, "provider uri invalid.");
            } else if (this.f18399m.getContentResolver().insert(uri2, contentValues2) == null) {
                lw.c(f18388a, "add reminds error");
            }
        } catch (Throwable th2) {
            androidx.appcompat.widget.q.e("addCalendarEvent error: ", f18388a, th2);
            a(this.f18404r, 7, R.string.hiad_calender_appoint_failed);
            this.f18403q.a(this.f18400n, this.f18401o, 7);
        }
    }

    public void a(boolean z10, boolean z11) {
        if (!z10) {
            lw.c(f18388a, "appoint failed: not allowed permissions");
            if (z11) {
                a(this.f18404r, 5, R.string.hiad_calender_appoint_failed);
            } else {
                dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.5
                    @Override // java.lang.Runnable
                    public void run() {
                        bf bfVar = bf.this;
                        if (bfVar.a(bfVar.f18404r)) {
                            bf.this.f18402p.getWebView().loadUrl("javascript:" + bf.this.f18404r + "(5)");
                        }
                    }
                });
            }
            this.f18403q.a(this.f18400n, this.f18401o, 5);
            return;
        }
        if (!a()) {
            a(this.f18405s, this.f18404r);
            return;
        }
        lw.c(f18388a, "appoint failed: already appointed");
        a(this.f18404r, 3, R.string.hiad_calender_already_appoint);
        this.f18403q.a(this.f18400n, this.f18401o, 3);
    }

    public boolean a() {
        Cursor cursorI = i();
        if (cursorI != null) {
            try {
                if (cursorI.getCount() > 0) {
                    cursorI.close();
                    return true;
                }
            } catch (Throwable th2) {
                cursorI.close();
                throw th2;
            }
        }
        if (cursorI != null) {
            cursorI.close();
        }
        return false;
    }

    @JavascriptInterface
    public void appoint(String str, String str2) {
        lw.b(f18388a, "call appoint from js");
        if (de.a(str)) {
            lw.c(f18388a, "appoint failed: missing required parameters");
            a(str2, 1, R.string.hiad_calender_appoint_failed);
            this.f18403q.a(this.f18400n, this.f18401o, 1);
            return;
        }
        if (lw.a()) {
            lw.a(f18388a, "appoint info= %s", str);
        }
        if (de.a(str2)) {
            lw.c(f18388a, "appoint, recall funcName is empty.");
        }
        AgendaBean agendaBean = (AgendaBean) bq.b(str, AgendaBean.class, new Class[0]);
        if (agendaBean == null) {
            lw.c(f18388a, "appoint failed: missing required parameters");
            a(str2, 1, R.string.hiad_calender_appoint_failed);
            this.f18403q.a(this.f18400n, this.f18401o, 1);
            return;
        }
        if (de.a(agendaBean.a()) || de.a(agendaBean.h()) || a(agendaBean) || de.a(agendaBean.f())) {
            lw.c(f18388a, "appoint failed: missing required parameters");
            a(str2, 1, R.string.hiad_calender_appoint_failed);
            this.f18403q.a(this.f18400n, this.f18401o, 1);
        } else {
            if (agendaBean.c() < System.currentTimeMillis()) {
                lw.c(f18388a, "appoint failed: date start time before now");
                a(str2, 2, R.string.hiad_calender_appoint_failed);
                this.f18403q.a(this.f18400n, this.f18401o, 2);
                return;
            }
            if (agendaBean.e() != 1 && agendaBean.e() != 0) {
                agendaBean.a(0);
            }
            this.f18405s = agendaBean;
            this.f18404r = str2;
            if (a(this.f18401o)) {
                e();
            } else {
                d();
            }
        }
    }

    public void b(boolean z10, boolean z11) {
        if (z10) {
            b(this.f18406t);
            return;
        }
        lw.c(f18388a, "cancel failed, permissions deny.");
        if (z11) {
            a(this.u, 5, R.string.hiad_calender_cancel_failed);
        } else {
            dn.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.bf.6
                @Override // java.lang.Runnable
                public void run() {
                    bf bfVar = bf.this;
                    if (bfVar.a(bfVar.u)) {
                        bf.this.f18402p.getWebView().loadUrl("javascript:" + bf.this.u + "(5)");
                    }
                }
            });
        }
        this.f18403q.c(this.f18400n, this.f18401o, 5);
    }

    @JavascriptInterface
    public void cancel(String str, String str2) {
        if (de.a(str)) {
            lw.c(f18388a, "cancel failed, title is empty.");
            a(str2, 1, R.string.hiad_calender_cancel_failed);
            this.f18403q.c(this.f18400n, this.f18401o, 1);
            return;
        }
        if (lw.a()) {
            lw.a(f18388a, "cancel title= %s", str);
        }
        if (de.a(str2)) {
            lw.c(f18388a, "cancel, recall funcName is empty.");
        }
        this.u = str2;
        this.f18406t = str;
        if (a(this.f18401o)) {
            c();
        } else {
            b();
        }
    }
}
