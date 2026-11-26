package com.huawei.openalliance.ad.ppskit.provider;

import android.content.Context;
import android.net.Uri;
import android.text.TextUtils;
import androidx.appcompat.widget.y;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import com.huawei.openalliance.ad.ppskit.constant.et;
import com.huawei.openalliance.ad.ppskit.im;
import com.huawei.openalliance.ad.ppskit.ip;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.ah;
import com.huawei.openalliance.ad.ppskit.utils.ao;
import java.io.File;
import java.io.IOException;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
public interface a {

    /* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.provider.a$a, reason: collision with other inner class name */
    public static class C0160a implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private final String f17298a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private final HashMap<String, File> f17299b = new HashMap<>();

        public C0160a(String str) {
            this.f17298a = str;
        }

        @Override // com.huawei.openalliance.ad.ppskit.provider.a
        public Uri a(File file) {
            try {
                String canonicalPath = file.getCanonicalPath();
                Map.Entry<String, File> entry = null;
                for (Map.Entry<String, File> entry2 : this.f17299b.entrySet()) {
                    String path = entry2.getValue().getPath();
                    if (canonicalPath.startsWith(path) && (entry == null || path.length() > entry.getValue().getPath().length())) {
                        entry = entry2;
                    }
                }
                if (entry == null) {
                    throw new IllegalArgumentException(y.e("Failed to find configured root that contains ", canonicalPath));
                }
                String path2 = entry.getValue().getPath();
                boolean zEndsWith = path2.endsWith("/");
                int length = path2.length();
                if (!zEndsWith) {
                    length++;
                }
                return new Uri.Builder().scheme("content").authority(this.f17298a).encodedPath(Uri.encode(entry.getKey()) + '/' + Uri.encode(canonicalPath.substring(length), "/")).build();
            } catch (IOException unused) {
                throw new IllegalArgumentException("Failed to resolve canonical path for " + file);
            }
        }

        @Override // com.huawei.openalliance.ad.ppskit.provider.a
        public File a(Uri uri) {
            if (uri == null) {
                throw new IllegalArgumentException("Empty uri");
            }
            String encodedPath = uri.getEncodedPath();
            if (encodedPath == null) {
                throw new IllegalArgumentException("Failed to getEncodedPath ");
            }
            int iIndexOf = encodedPath.indexOf(47, 1);
            String strDecode = Uri.decode(encodedPath.substring(1, iIndexOf));
            String strDecode2 = Uri.decode(encodedPath.substring(iIndexOf + 1));
            File file = this.f17299b.get(strDecode);
            if (file == null) {
                throw new IllegalArgumentException("Unable to find configured root");
            }
            try {
                File canonicalFile = new File(file, strDecode2).getCanonicalFile();
                if (canonicalFile.getPath().startsWith(file.getPath())) {
                    return canonicalFile;
                }
                throw new SecurityException("Resolved path jumped beyond configured root");
            } catch (IOException unused) {
                throw new IllegalArgumentException("Failed to resolve canonical path");
            }
        }

        public void a(String str, File file) {
            if (TextUtils.isEmpty(str)) {
                throw new IllegalArgumentException("Name must not be empty");
            }
            try {
                this.f17299b.put(str, file.getCanonicalFile());
            } catch (IOException e10) {
                throw new IllegalArgumentException("Failed to resolve canonical path for " + file, e10);
            }
        }
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        private static final String f17300a = "cache-path";

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        private static final String f17301b = "ce-cache-path";

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        private static final String f17302c = "external-cache-path";

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        private static final String f17303d = "PathStrategy.Util";

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        private static final HashMap<String, a> f17304e = new HashMap<>();

        public static Uri a(Context context, String str, File file) {
            a aVarB = b(context, str);
            return aVarB != null ? aVarB.a(file) : new Uri.Builder().build();
        }

        private static File a(File file, String... strArr) {
            for (String str : strArr) {
                if (str != null) {
                    file = new File(file, str);
                }
            }
            return file;
        }

        public static String a(Context context, String str) {
            return a(context, str, aw.hr);
        }

        public static String a(Context context, String str, String str2) {
            String strC;
            if (!ao.d(str)) {
                return str;
            }
            if (str.startsWith(et.f14873c)) {
                strC = str.substring(7);
            } else if (ip.c(str)) {
                if (TextUtils.isEmpty(str2)) {
                    str2 = aw.hr;
                }
                strC = im.a(context, str2).c(context, str);
            } else {
                strC = str;
            }
            Uri uriA = a(context, InnerApiProvider.a(context), new File(strC));
            return uriA != null ? uriA.toString() : str;
        }

        public static a b(Context context, String str) {
            a aVarC;
            HashMap<String, a> map = f17304e;
            synchronized (map) {
                try {
                    aVarC = map.get(str);
                    if (aVarC == null) {
                        try {
                            aVarC = c(context, str);
                        } catch (IllegalArgumentException unused) {
                            lw.c(f17303d, "getPathStrategy IllegalArgumentException");
                        } catch (Throwable th2) {
                            lw.c(f17303d, "getPathStrategy ".concat(th2.getClass().getSimpleName()));
                        }
                        f17304e.put(str, aVarC);
                    }
                } catch (Throwable th3) {
                    throw th3;
                }
            }
            return aVarC;
        }

        private static a c(Context context, String str) {
            File cacheDir;
            C0160a c0160a = new C0160a(str);
            Context contextF = ah.f(context);
            String[] strArr = {f17300a, f17302c, f17301b};
            String[] strArr2 = {"file_cache_download", "file_download", "file_ce_cache_download"};
            for (int i10 = 0; i10 < 3; i10++) {
                String str2 = strArr[i10];
                String str3 = strArr2[i10];
                if (f17300a.equals(str2)) {
                    cacheDir = contextF.getCacheDir();
                } else if (f17302c.equals(str2)) {
                    cacheDir = contextF.getExternalCacheDir();
                } else {
                    cacheDir = f17301b.equals(str2) ? context.getCacheDir() : null;
                }
                if (cacheDir != null) {
                    c0160a.a(str3, a(cacheDir, "pps"));
                }
            }
            return c0160a;
        }
    }

    Uri a(File file);

    File a(Uri uri);
}
