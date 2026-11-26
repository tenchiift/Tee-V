package com.huawei.opendevice.open;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.SharedPreferences;
import android.content.UriMatcher;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.text.TextUtils;
import android.util.Pair;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.cu;
import com.huawei.openalliance.ad.ppskit.constant.cy;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.jw;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.td;
import com.huawei.openalliance.ad.ppskit.tn;
import com.huawei.openalliance.ad.ppskit.utils.bq;
import com.huawei.openalliance.ad.ppskit.utils.bv;
import com.huawei.openalliance.ad.ppskit.utils.dp;
import ha.k;
import ha.l;
import ha.m;
import ha.s;
import ha.v;
import ha.y;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class OaidDataProvider extends ContentProvider {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final String[] f20892c = {"oaid", "limit_track", "disable_collection"};

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final String[] f20893d = {cu.aD, cu.aE, cu.aF, cu.aG};

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final String[] f20894e = {"app_track_switch"};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final UriMatcher f20895a = new UriMatcher(-1);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public Context f20896b;

    public static MatrixCursor a(Context context) {
        jw jwVarA = ConfigSpHandler.a(context);
        MatrixCursor matrixCursor = new MatrixCursor(f20893d, 1);
        matrixCursor.addRow(new Object[]{jwVarA.E(), jwVarA.F(), jwVarA.G(), jwVarA.H()});
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public final void attachInfo(Context context, ProviderInfo providerInfo) {
        super.attachInfo(context, providerInfo);
        if (context != null) {
            this.f20896b = context.getApplicationContext();
        }
    }

    public final MatrixCursor b(String str) {
        boolean zBooleanValue;
        Pair pair;
        String strE;
        IOaidManager iOaidManagerA = s.a(this.f20896b);
        String str2 = "";
        if (iOaidManagerA instanceof PpsOaidManager) {
            PpsOaidManager ppsOaidManager = (PpsOaidManager) iOaidManagerA;
            String openAnonymousID = ppsOaidManager.getOpenAnonymousID(str);
            zBooleanValue = ppsOaidManager.isLimitTracking(str);
            str2 = openAnonymousID;
        } else if (iOaidManagerA instanceof l) {
            l lVar = (l) iOaidManagerA;
            synchronized (lVar.f1549c) {
                try {
                    try {
                        boolean zG = lVar.g(str);
                        y yVar = (y) lVar.f1548b;
                        if (zG) {
                            yVar.getClass();
                            strE = aw.ex;
                        } else {
                            strE = yVar.e();
                        }
                        lw.a("ATCOaidManager", "check %s track limit: %s", str, Boolean.valueOf(zG));
                        v.c(lVar.f1547a, (y) lVar.f1548b, lVar.h(), Boolean.FALSE, false, false, false);
                        pair = new Pair(strE, Boolean.valueOf(zG));
                    } catch (Throwable th2) {
                        lw.c("ATCOaidManager", "getOaidAndTrackLimit ".concat(th2.getClass().getSimpleName()));
                        pair = new Pair("", Boolean.TRUE);
                    }
                } catch (Throwable th3) {
                    throw th3;
                }
            }
            str2 = (String) pair.first;
            zBooleanValue = ((Boolean) pair.second).booleanValue();
        } else {
            zBooleanValue = true;
        }
        boolean zIsDisableOaidCollection = iOaidManagerA.isDisableOaidCollection();
        MatrixCursor matrixCursor = new MatrixCursor(f20892c, 1);
        matrixCursor.addRow(new Object[]{str2, Boolean.valueOf(zBooleanValue), Boolean.valueOf(zIsDisableOaidCollection)});
        return matrixCursor;
    }

    public String c() {
        return cy.f14652c;
    }

    public final void d(ContentValues contentValues) {
        if (contentValues != null) {
            String asString = contentValues.getAsString("package_name_list");
            if (TextUtils.isEmpty(asString)) {
                return;
            }
            l.e(this.f20896b).f((List) bq.b(asString, List.class, String.class));
        }
    }

    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        lw.a("OaidDataProvider", "delete");
        return 0;
    }

    public final MatrixCursor e() {
        String strH;
        l lVarE = l.e(this.f20896b);
        synchronized (lVarE.f1549c) {
            try {
                try {
                    strH = lVarE.h();
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "getOpenAnonymousID %s", th2.getClass().getSimpleName());
                    strH = "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        boolean zIsLimitTracking = lVarE.isLimitTracking("app_track");
        boolean zIsDisableOaidCollection = lVarE.isDisableOaidCollection();
        MatrixCursor matrixCursor = new MatrixCursor(f20892c, 1);
        matrixCursor.addRow(new Object[]{strH, Boolean.valueOf(zIsLimitTracking), Boolean.valueOf(zIsDisableOaidCollection)});
        return matrixCursor;
    }

    public final void f(ContentValues contentValues) {
        Boolean asBoolean;
        if (contentValues == null || (asBoolean = contentValues.getAsBoolean("limit_track")) == null) {
            return;
        }
        l lVarE = l.e(this.f20896b);
        boolean zBooleanValue = asBoolean.booleanValue();
        synchronized (lVarE.f1549c) {
            try {
                lVarE.f23899e.a(zBooleanValue);
                v.c(lVarE.f1547a, (y) lVarE.f1548b, lVarE.h(), Boolean.FALSE, true, false, true);
            } catch (Throwable th2) {
                lw.c("ATCOaidManager", "updateAppTrackSwitch ex: %s", th2.getClass().getSimpleName());
            }
        }
    }

    public final MatrixCursor g() {
        String strB;
        l lVarE = l.e(this.f20896b);
        synchronized (lVarE.f1549c) {
            try {
                try {
                    SharedPreferences sharedPreferencesC = lVarE.f23899e.c();
                    if (!sharedPreferencesC.contains("app_track")) {
                        sharedPreferencesC.edit().putBoolean("app_track", false).apply();
                    }
                    Map<String, ?> all = sharedPreferencesC.getAll();
                    HashMap map = new HashMap();
                    if (!bv.a(all)) {
                        for (Map.Entry<String, ?> entry : all.entrySet()) {
                            if (entry != null && !TextUtils.isEmpty(entry.getKey()) && (entry.getValue() instanceof Boolean)) {
                                String key = entry.getKey();
                                Boolean bool = (Boolean) entry.getValue();
                                if (lVarE.f23898d.a(lVarE.f1547a, key)) {
                                    m mVar = lVarE.f23899e;
                                    mVar.getClass();
                                    if (!TextUtils.isEmpty(key) && !TextUtils.equals("app_track", key)) {
                                        mVar.c().edit().remove(key).apply();
                                    }
                                } else {
                                    map.put(key, bool);
                                }
                            }
                        }
                    }
                    strB = bv.a(map) ? "" : bq.b(map);
                    v.c(lVarE.f1547a, (y) lVarE.f1548b, lVarE.h(), Boolean.FALSE, false, false, false);
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "getAppTrackSwitches ex: %s", th2.getClass().getSimpleName());
                    strB = "";
                }
            } catch (Throwable th3) {
                throw th3;
            }
        }
        MatrixCursor matrixCursor = new MatrixCursor(f20894e, 1);
        matrixCursor.addRow(new Object[]{strB});
        return matrixCursor;
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        lw.a("OaidDataProvider", "getType");
        return null;
    }

    public final void h(ContentValues contentValues) {
        if (contentValues != null) {
            String asString = contentValues.getAsString("package_name");
            Boolean asBoolean = contentValues.getAsBoolean("limit_track");
            if (asBoolean == null || TextUtils.isEmpty(asString)) {
                return;
            }
            l lVarE = l.e(this.f20896b);
            boolean zBooleanValue = asBoolean.booleanValue();
            synchronized (lVarE.f1549c) {
                try {
                    lVarE.f23899e.c().edit().putBoolean(asString, zBooleanValue).apply();
                    v.c(lVarE.f1547a, (y) lVarE.f1548b, lVarE.h(), Boolean.FALSE, true, false, true);
                } catch (Throwable th2) {
                    lw.c("ATCOaidManager", "updateAppTrackSwitch ex: %s", th2.getClass().getSimpleName());
                }
            }
        }
    }

    public final int i(ContentValues contentValues) {
        if (contentValues == null || this.f20896b == null) {
            return 0;
        }
        new td(this.f20896b).a(contentValues.getAsInteger("consent_result_type").intValue(), contentValues.getAsString("consent_result"));
        return 1;
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        lw.a("OaidDataProvider", "insert");
        return null;
    }

    public final MatrixCursor j() {
        PpsOaidManager ppsOaidManager = PpsOaidManager.getInstance(this.f20896b);
        String openAnonymousID = ppsOaidManager.getOpenAnonymousID("");
        boolean zIsLimitTrackingForShow = ppsOaidManager.isLimitTrackingForShow();
        boolean zIsDisableOaidCollection = ppsOaidManager.isDisableOaidCollection();
        MatrixCursor matrixCursor = new MatrixCursor(f20892c, 1);
        matrixCursor.addRow(new Object[]{openAnonymousID, Boolean.valueOf(zIsLimitTrackingForShow), Boolean.valueOf(zIsDisableOaidCollection)});
        return matrixCursor;
    }

    public final int k(ContentValues contentValues) {
        Boolean asBoolean;
        if (contentValues == null || (asBoolean = contentValues.getAsBoolean("limit_track")) == null) {
            return 0;
        }
        PpsOaidManager ppsOaidManager = PpsOaidManager.getInstance(this.f20896b);
        boolean zBooleanValue = asBoolean.booleanValue();
        synchronized (ppsOaidManager.f1549c) {
            try {
                y yVar = (y) ppsOaidManager.f1548b;
                yVar.d().edit().putBoolean("oaid_track_limit", zBooleanValue).apply();
                int iQ = ConfigSpHandler.a(yVar.f23933b).q();
                lw.b("PpsOpenDevicePreference", "getOaidMode: " + iQ);
                if (1 != iQ && zBooleanValue) {
                    yVar.b();
                }
                v.b(ppsOaidManager.f1547a, (y) ppsOaidManager.f1548b, Boolean.TRUE, true);
            } catch (Throwable th2) {
                lw.c("PpsOaidManager", "enableLimitTracking ".concat(th2.getClass().getSimpleName()));
            }
        }
        return 1;
    }

    public final void l(ContentValues contentValues) {
        if (contentValues != null) {
            Boolean asBoolean = contentValues.getAsBoolean("limit_track");
            if (asBoolean != null) {
                s.a(this.f20896b).resetAnonymousId(Boolean.valueOf(!asBoolean.booleanValue()));
            } else {
                s.a(this.f20896b).resetAnonymousId(null);
            }
        }
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        UriMatcher uriMatcher = this.f20895a;
        try {
            uriMatcher.addURI(c(), cy.f14654e, 1);
            uriMatcher.addURI(c(), cy.f14656g, 6);
            uriMatcher.addURI(c(), cy.f14657h, 2);
            uriMatcher.addURI(c(), cy.f14658i, 3);
            uriMatcher.addURI(c(), cy.j, 4);
            uriMatcher.addURI(c(), cy.f14655f, 5);
            uriMatcher.addURI(c(), cy.f14659k, 7);
            uriMatcher.addURI(c(), cy.f14663o, 8);
            uriMatcher.addURI(c(), cy.f14664p, 9);
            uriMatcher.addURI(c(), cy.f14667s, 11);
            uriMatcher.addURI(c(), cy.f14668t, 12);
            uriMatcher.addURI(c(), cy.u, 13);
            uriMatcher.addURI(c(), cy.f14669v, 15);
            uriMatcher.addURI(c(), cy.f14671x, 16);
            return true;
        } catch (RuntimeException e10) {
            r.h(e10, "onCreate ", "OaidDataProvider");
            return true;
        } catch (Throwable th2) {
            q.e("onCreate ex: ", "OaidDataProvider", th2);
            return true;
        }
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        StringBuilder sb2;
        if (uri == null) {
            return null;
        }
        try {
            if (this.f20896b == null) {
                this.f20896b = getContext();
            }
            if (this.f20896b == null) {
                return null;
            }
            int iMatch = this.f20895a.match(uri);
            lw.b("OaidDataProvider", "query code: " + iMatch);
            if (iMatch == 1) {
                String str3 = "UNKNOWN";
                if (strArr2 != null && strArr2.length > 0) {
                    str3 = strArr2[0];
                }
                return b(str3);
            }
            if (iMatch == 6) {
                return j();
            }
            if (iMatch == 8) {
                return a(this.f20896b);
            }
            if (iMatch == 11) {
                return g();
            }
            if (iMatch == 16) {
                return e();
            }
            return null;
        } catch (RuntimeException e10) {
            e = e10;
            sb2 = new StringBuilder("query ");
            sb2.append(e.getClass().getSimpleName());
            sb2.append(" msg: ");
            sb2.append(dp.a(e.getMessage()));
            lw.c("OaidDataProvider", sb2.toString());
            lw.a(5, e);
            return null;
        } catch (Throwable th2) {
            e = th2;
            sb2 = new StringBuilder("query ex: ");
            sb2.append(e.getClass().getSimpleName());
            sb2.append(" msg: ");
            sb2.append(dp.a(e.getMessage()));
            lw.c("OaidDataProvider", sb2.toString());
            lw.a(5, e);
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        Boolean asBoolean;
        if (uri == null) {
            return 0;
        }
        try {
            if (this.f20896b == null) {
                this.f20896b = getContext();
            }
            Context context = this.f20896b;
            if (context == null) {
                return 0;
            }
            new tn(context).a((tn.a) null);
            int iMatch = this.f20895a.match(uri);
            lw.b("OaidDataProvider", "update code: " + iMatch);
            if (iMatch == 2) {
                l(contentValues);
                return 1;
            }
            if (iMatch == 3) {
                return k(contentValues);
            }
            if (iMatch == 4) {
                if (contentValues == null || (asBoolean = contentValues.getAsBoolean("disable_collection")) == null) {
                    return 0;
                }
                s.a(this.f20896b).disableOaidCollection(asBoolean.booleanValue());
                return 1;
            }
            if (iMatch == 5) {
                return i(contentValues);
            }
            if (iMatch == 7) {
                if (this.f20896b == null) {
                    return 1;
                }
                com.huawei.openalliance.ad.ppskit.utils.r.b(new k(this));
                return 1;
            }
            if (iMatch == 12) {
                h(contentValues);
                return 1;
            }
            if (iMatch == 13) {
                f(contentValues);
                return 1;
            }
            if (iMatch != 15) {
                return 0;
            }
            d(contentValues);
            return 1;
        } catch (RuntimeException e10) {
            r.h(e10, "update ", "OaidDataProvider");
            return 0;
        } catch (Throwable th2) {
            q.e("update ex: ", "OaidDataProvider", th2);
            return 0;
        }
    }
}
