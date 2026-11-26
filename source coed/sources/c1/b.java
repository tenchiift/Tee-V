package c1;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.util.Log;
import androidx.appcompat.widget.z;

/* JADX INFO: loaded from: classes.dex */
public final class b {
    public static void a(Cursor cursor) {
        if (cursor != null) {
            try {
                z.h(cursor);
            } catch (RuntimeException e10) {
                throw e10;
            } catch (Exception unused) {
            }
        }
    }

    public static String b(Context context, Uri uri, String str) throws Throwable {
        Cursor cursorQuery;
        Throwable th2;
        Exception exc;
        ContentResolver contentResolver = context.getContentResolver();
        String string = null;
        try {
            cursorQuery = contentResolver.query(uri, new String[]{str}, null, null, null);
            try {
                try {
                    if (cursorQuery.moveToFirst() && !cursorQuery.isNull(0)) {
                        string = cursorQuery.getString(0);
                    }
                } catch (Exception e10) {
                    exc = e10;
                    Log.w("DocumentFile", "Failed query: " + exc);
                }
            } catch (Throwable th3) {
                th2 = th3;
                a(cursorQuery);
                throw th2;
            }
        } catch (Exception e11) {
            exc = e11;
            cursorQuery = null;
        } catch (Throwable th4) {
            cursorQuery = null;
            th2 = th4;
            a(cursorQuery);
            throw th2;
        }
        a(cursorQuery);
        return string;
    }
}
