package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class dq {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18654a = "VIdentifierManager";

    public static String a(Context context) {
        String string = "";
        Cursor cursorQuery = null;
        try {
            cursorQuery = context.getContentResolver().query(Uri.parse("content://com.vivo.vms.IdProvider/IdentifierId/OAID"), null, null, null, null);
            if (cursorQuery != null && cursorQuery.moveToNext()) {
                string = cursorQuery.getString(cursorQuery.getColumnIndex("value"));
            }
            return string;
        } catch (Exception unused) {
            lw.c(f18654a, "contentResolver query exception");
            return "";
        } finally {
            if (cursorQuery != null) {
                cursorQuery.close();
            }
        }
    }
}
