package com.huawei.openalliance.ad.provider;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import android.text.TextUtils;
import com.huawei.hms.ads.ex;
import com.huawei.openalliance.ad.inter.b;
import com.huawei.openalliance.ad.utils.an;
import com.huawei.openalliance.ad.utils.f;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public class PPSECProvider extends ContentProvider {
    private static final int B = 1;
    private static final int C = 2;
    private static final String Code = "PPSATProvider";
    private static final int D = 5;
    private static final int F = 4;
    private static final String I = "errcode";
    private static final int S = 3;
    private static final String V = "getAccessToken";
    private static final int Z = 0;
    private final Map<String, a> L = new HashMap();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final a f20345a = new a() { // from class: com.huawei.openalliance.ad.provider.PPSECProvider.1
        @Override // com.huawei.openalliance.ad.provider.a
        public Bundle Code(String str, Bundle bundle) {
            Bundle bundle2 = new Bundle();
            try {
                String strCode = an.Code(PPSECProvider.this.getContext());
                ex.V(PPSECProvider.Code, "callingPackage " + strCode);
                if (TextUtils.isEmpty(strCode)) {
                    bundle2.putInt(PPSECProvider.I, 2);
                    return bundle2;
                }
                if (!f.C(PPSECProvider.this.getContext(), strCode)) {
                    bundle2.putInt(PPSECProvider.I, 3);
                    return bundle2;
                }
                String strV = b.Code().V();
                if (TextUtils.isEmpty(strV)) {
                    ex.I(PPSECProvider.Code, "at is null.");
                    bundle2.putInt(PPSECProvider.I, 4);
                    return bundle2;
                }
                bundle2.putString("accessToken", strV);
                bundle2.putInt(PPSECProvider.I, 0);
                return bundle2;
            } catch (Throwable th2) {
                bundle2.putInt(PPSECProvider.I, 5);
                ex.I(PPSECProvider.Code, "getAccessToken exception: ".concat(th2.getClass().getSimpleName()));
                return bundle2;
            }
        }
    };

    @Override // android.content.ContentProvider
    public Bundle call(String str, String str2, Bundle bundle) {
        ex.V(Code, "call method: " + str);
        a aVar = this.L.get(str);
        if (aVar != null) {
            return aVar.Code(str2, bundle);
        }
        Bundle bundle2 = new Bundle();
        bundle2.putInt(I, 1);
        return bundle2;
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
        this.L.put(V, this.f20345a);
        return false;
    }

    @Override // android.content.ContentProvider
    public Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        return null;
    }

    @Override // android.content.ContentProvider
    public int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        return 0;
    }
}
