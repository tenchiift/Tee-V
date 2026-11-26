package ha;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import com.huawei.openalliance.ad.ppskit.constant.cy;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import com.huawei.opendevice.open.IOaidManager;
import java.io.File;

/* JADX INFO: loaded from: classes3.dex */
public final class q {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final /* synthetic */ int f23912a = 0;

    static {
        String str = File.separator;
    }

    public static void a(Context context, boolean z10) {
        ContentValues contentValues = new ContentValues();
        contentValues.put("limit_track", Boolean.valueOf(z10));
        Uri uriF = dh.f(context, cy.f14657h);
        if (ay.a(context, uriF)) {
            context.getContentResolver().update(uriF, contentValues, null, null);
        } else {
            lw.c("OaidAccessUtil", "provider uri invalid.");
        }
    }

    public static Pair<String, Boolean> b(Context context, String str) {
        if (dh.l(context)) {
            IOaidManager iOaidManagerA = s.a(context);
            return new Pair<>(iOaidManagerA.getOpenAnonymousID(str), Boolean.valueOf(iOaidManagerA.isLimitTracking(str)));
        }
        Cursor cursor = null;
        try {
            try {
                try {
                    Uri uriF = dh.f(context, cy.f14654e);
                    if (!ay.a(context, uriF)) {
                        lw.c("OaidAccessUtil", "provider uri invalid.");
                        return null;
                    }
                    Cursor cursorQuery = context.getContentResolver().query(uriF, null, null, new String[]{str}, null);
                    if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                        throw new r("no cursor found");
                    }
                    Pair<String, Boolean> pair = new Pair<>(cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("oaid")), Boolean.valueOf(TextUtils.equals(Boolean.TRUE.toString(), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("limit_track")))));
                    cursorQuery.close();
                    return pair;
                } catch (Exception e10) {
                    String strConcat = "getOaidAndTrackLimit ".concat(e10.getClass().getSimpleName());
                    lw.c("OaidAccessUtil", strConcat);
                    throw new r(strConcat);
                }
            } catch (IllegalArgumentException unused) {
                lw.c("OaidAccessUtil", "getOaidAndTrackLimit IllegalArgumentException");
                throw new r("getOaidAndTrackLimit IllegalArgumentException");
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            cursor.close();
            throw th2;
        }
    }

    public static String c(Context context) {
        String packageName = context.getPackageName();
        if (dh.l(context)) {
            return s.a(context).getOpenAnonymousID(packageName);
        }
        Cursor cursor = null;
        try {
            try {
                Uri uriF = dh.f(context, cy.f14654e);
                if (!ay.a(context, uriF)) {
                    lw.c("OaidAccessUtil", "provider uri invalid.");
                    return null;
                }
                Cursor cursorQuery = context.getContentResolver().query(uriF, null, null, new String[]{packageName}, null);
                if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                    throw new r("no cursor found");
                }
                String string = cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("oaid"));
                cursorQuery.close();
                return string != null ? string : "";
            } catch (IllegalArgumentException unused) {
                lw.c("OaidAccessUtil", "getOaid IllegalArgumentException");
                throw new r("getOaid IllegalArgumentException");
            } catch (Exception e10) {
                String strConcat = "getOaid ".concat(e10.getClass().getSimpleName());
                lw.c("OaidAccessUtil", strConcat);
                throw new r(strConcat);
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            cursor.close();
            throw th2;
        }
    }

    public static void d(Context context, boolean z10) {
        if (context == null) {
            return;
        }
        ContentValues contentValues = new ContentValues();
        contentValues.put("limit_track", Boolean.valueOf(z10));
        Uri uriF = dh.f(context, cy.f14658i);
        if (ay.a(context, uriF)) {
            context.getContentResolver().update(uriF, contentValues, null, null);
        } else {
            lw.c("OaidAccessUtil", "provider uri invalid.");
        }
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0077  */
    public static boolean e(Context context) {
        String packageName = context.getPackageName();
        if (dh.l(context)) {
            return s.a(context).isLimitTracking(packageName);
        }
        Cursor cursor = null;
        try {
            try {
                Uri uriF = dh.f(context, cy.f14654e);
                if (!ay.a(context, uriF)) {
                    lw.c("OaidAccessUtil", "provider uri invalid.");
                    return true;
                }
                Cursor cursorQuery = context.getContentResolver().query(uriF, null, null, new String[]{packageName}, null);
                if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                    if (cursorQuery != null) {
                        cursorQuery.close();
                        return true;
                    }
                    return true;
                }
                boolean zEquals = TextUtils.equals(Boolean.TRUE.toString(), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("limit_track")));
                cursorQuery.close();
                return zEquals;
            } catch (IllegalArgumentException unused) {
                lw.c("OaidAccessUtil", "isLimitTracking IllegalArgumentException");
                if (0 != 0) {
                    cursor.close();
                }
            } catch (Exception e10) {
                lw.c("OaidAccessUtil", "isLimitTracking ".concat(e10.getClass().getSimpleName()));
                if (0 != 0) {
                    cursor.close();
                }
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            cursor.close();
            throw th2;
        }
    }

    public static boolean f(Context context) {
        Cursor cursorQuery = null;
        try {
            try {
                Uri uriF = dh.f(context, cy.f14654e);
                if (!ay.a(context, uriF)) {
                    lw.c("OaidAccessUtil", "provider uri invalid.");
                    return true;
                }
                cursorQuery = context.getContentResolver().query(uriF, null, null, null, null);
                if (cursorQuery == null || !cursorQuery.moveToFirst()) {
                    if (cursorQuery == null) {
                        return false;
                    }
                    cursorQuery.close();
                    return false;
                }
                boolean zEquals = TextUtils.equals(Boolean.TRUE.toString(), cursorQuery.getString(cursorQuery.getColumnIndexOrThrow("disable_collection")));
                cursorQuery.close();
                return zEquals;
            } catch (IllegalArgumentException unused) {
                lw.c("OaidAccessUtil", "isDisableOaidCollection IllegalArgumentException");
                if (0 == 0) {
                    return false;
                }
            } catch (Exception e10) {
                lw.c("OaidAccessUtil", "isDisableOaidCollection ".concat(e10.getClass().getSimpleName()));
                if (0 == 0) {
                    return false;
                }
            }
        } catch (Throwable th2) {
            if (0 == 0) {
                throw th2;
            }
            cursorQuery.close();
            throw th2;
        }
    }

    public static boolean g(Context context) {
        if (f(context) || !com.huawei.openalliance.ad.ppskit.s.b(context)) {
            return true;
        }
        return (com.huawei.openalliance.ad.ppskit.s.a(context).c() || ah.b()) ? false : true;
    }
}
