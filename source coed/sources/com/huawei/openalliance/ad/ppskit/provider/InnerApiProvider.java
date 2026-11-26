package com.huawei.openalliance.ad.ppskit.provider;

import android.content.ContentValues;
import android.content.Context;
import android.content.UriMatcher;
import android.content.pm.ProviderInfo;
import android.database.Cursor;
import android.database.MatrixCursor;
import android.net.Uri;
import android.os.ParcelFileDescriptor;
import androidx.appcompat.view.menu.r;
import androidx.appcompat.widget.q;
import com.huawei.hms.ads.jsb.constant.Constant;
import com.huawei.openalliance.ad.ppskit.bi;
import com.huawei.openalliance.ad.ppskit.constant.fs;
import com.huawei.openalliance.ad.ppskit.fa;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ay;
import com.huawei.openalliance.ad.ppskit.utils.dh;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class InnerApiProvider extends BaseContentProvider {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    private static final String f17293d = "InnerApiProvider";

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    private static final int f17294e = 100;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    private static final String[] f17295f = {Constant.CALLBACK_KEY_CODE, "content"};

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    private static final String f17296g = ".pps.innerapiprovider";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    protected UriMatcher f17297c = new UriMatcher(-1);

    private Cursor a(String str, String[] strArr) {
        StringBuilder sb2;
        String string;
        if (strArr == null || strArr.length <= 0) {
            lw.c(f17293d, "callApiCmd - empty args");
            return null;
        }
        String str2 = strArr[0];
        String str3 = strArr.length > 1 ? strArr[1] : "";
        fa faVarA = bi.a().a(str2);
        int i10 = -1;
        if (faVarA != null) {
            try {
                lw.b(f17293d, "call api: " + str2);
                JSONObject jSONObject = new JSONObject(str3);
                string = faVarA.a(getContext(), str, jSONObject.optString("sdk_version"), jSONObject.optString("content"));
                i10 = 200;
            } catch (RuntimeException e10) {
                e = e10;
                lw.c(f17293d, "call method RuntimeException: ".concat(e.getClass().getSimpleName()));
                sb2 = new StringBuilder("call ");
                sb2.append(str2);
                sb2.append(" ");
                sb2.append(e.getClass().getSimpleName());
                sb2.append(":");
                sb2.append(e.getMessage());
                string = sb2.toString();
            } catch (Throwable th2) {
                e = th2;
                lw.c(f17293d, "call method : ".concat(e.getClass().getSimpleName()));
                sb2 = new StringBuilder("call ");
                sb2.append(str2);
                sb2.append(" ");
                sb2.append(e.getClass().getSimpleName());
                sb2.append(":");
                sb2.append(e.getMessage());
                string = sb2.toString();
            }
        } else {
            string = a0.a.b("api for ", str2, " is not found");
        }
        MatrixCursor matrixCursor = new MatrixCursor(f17295f);
        matrixCursor.addRow(new Object[]{Integer.valueOf(i10), string});
        return matrixCursor;
    }

    public static String a(Context context) {
        if (ay.b(context)) {
            return fs.f15006z;
        }
        return context.getPackageName() + f17296g;
    }

    public static String a(Context context, String str) {
        return a.b.a(context, str);
    }

    public static String a(Context context, String str, String str2) {
        return a.b.a(context, str, str2);
    }

    @Override // android.content.ContentProvider
    public void attachInfo(Context context, ProviderInfo providerInfo) {
        super.attachInfo(context, providerInfo);
        this.f17291b = providerInfo.authority;
        b();
    }

    @Override // android.content.ContentProvider
    public int delete(Uri uri, String str, String[] strArr) {
        return 0;
    }

    @Override // android.content.ContentProvider
    public String getType(Uri uri) {
        return null;
    }

    @Override // android.content.ContentProvider
    public Uri insert(Uri uri, ContentValues contentValues) {
        return null;
    }

    @Override // android.content.ContentProvider
    public boolean onCreate() {
        try {
            this.f17297c.addURI(a(getContext()), fs.A, 100);
            return true;
        } catch (RuntimeException e10) {
            r.h(e10, "onCreate ", f17293d);
            return true;
        } catch (Throwable th2) {
            q.e("onCreate ex: ", f17293d, th2);
            return true;
        }
    }

    @Override // android.content.ContentProvider
    public ParcelFileDescriptor openFile(Uri uri, String str) {
        if (this.f17290a == null) {
            a();
        }
        a aVar = this.f17290a;
        if (aVar == null) {
            return null;
        }
        return ParcelFileDescriptor.open(aVar.a(uri), 268435456);
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        try {
            String strF = dh.f(getContext());
            int iMatch = this.f17297c.match(uri);
            lw.a(f17293d, "QUERY code: %s caller: ", Integer.valueOf(iMatch), strF);
            if (iMatch == 100) {
                return a(strF, strArr2);
            }
            return null;
        } catch (RuntimeException e10) {
            r.h(e10, "query ", f17293d);
            return null;
        } catch (Throwable th2) {
            q.e("query ex: ", f17293d, th2);
            return null;
        }
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
