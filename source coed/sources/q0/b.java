package q0;

import android.content.ContentProviderClient;
import android.content.ContentUris;
import android.content.Context;
import android.content.pm.PackageManager;
import android.content.pm.ProviderInfo;
import android.content.pm.Signature;
import android.content.res.Resources;
import android.database.Cursor;
import android.graphics.Typeface;
import android.net.Uri;
import android.os.Build;
import android.os.RemoteException;
import android.os.Trace;
import android.util.Log;
import d7.y;
import j$.util.Objects;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Collections;
import java.util.List;
import java.util.concurrent.ExecutorService;

/* JADX INFO: loaded from: classes.dex */
public final class b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final v.f<d, ProviderInfo> f31085a = new v.f(2);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final y f31086b = new y(1);

    public interface a {
        Cursor a(Uri uri, String[] strArr, String[] strArr2);

        void close();
    }

    /* JADX INFO: renamed from: q0.b$b, reason: collision with other inner class name */
    public static class C0306b implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ContentProviderClient f31087a;

        public C0306b(Context context, Uri uri) {
            this.f31087a = context.getContentResolver().acquireUnstableContentProviderClient(uri);
        }

        @Override // q0.b.a
        public final Cursor a(Uri uri, String[] strArr, String[] strArr2) {
            ContentProviderClient contentProviderClient = this.f31087a;
            if (contentProviderClient == null) {
                return null;
            }
            try {
                return contentProviderClient.query(uri, strArr, "query = ?", strArr2, null, null);
            } catch (RemoteException e10) {
                Log.w("FontsProvider", "Unable to query the content provider", e10);
                return null;
            }
        }

        @Override // q0.b.a
        public final void close() {
            ContentProviderClient contentProviderClient = this.f31087a;
            if (contentProviderClient != null) {
                contentProviderClient.release();
            }
        }
    }

    public static class c implements a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final ContentProviderClient f31088a;

        public c(Context context, Uri uri) {
            this.f31088a = context.getContentResolver().acquireUnstableContentProviderClient(uri);
        }

        @Override // q0.b.a
        public final Cursor a(Uri uri, String[] strArr, String[] strArr2) {
            ContentProviderClient contentProviderClient = this.f31088a;
            if (contentProviderClient == null) {
                return null;
            }
            try {
                return contentProviderClient.query(uri, strArr, "query = ?", strArr2, null, null);
            } catch (RemoteException e10) {
                Log.w("FontsProvider", "Unable to query the content provider", e10);
                return null;
            }
        }

        /* JADX WARN: Multi-variable type inference failed */
        @Override // q0.b.a
        public final void close() throws Exception {
            ContentProviderClient contentProviderClient = this.f31088a;
            if (contentProviderClient != 0) {
                if (contentProviderClient instanceof AutoCloseable) {
                    contentProviderClient.close();
                } else if (contentProviderClient instanceof ExecutorService) {
                    k0.e.a((ExecutorService) contentProviderClient);
                } else {
                    contentProviderClient.release();
                }
            }
        }
    }

    public static class d {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public String f31089a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f31090b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public List<List<byte[]>> f31091c;

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (!(obj instanceof d)) {
                return false;
            }
            d dVar = (d) obj;
            return Objects.equals(this.f31089a, dVar.f31089a) && Objects.equals(this.f31090b, dVar.f31090b) && Objects.equals(this.f31091c, dVar.f31091c);
        }

        public final int hashCode() {
            return Objects.hash(this.f31089a, this.f31090b, this.f31091c);
        }
    }

    public static i a(Context context, List list) throws PackageManager.NameNotFoundException {
        String str;
        Typeface typefaceC;
        c2.a.a("FontProvider.getFontFamilyResult");
        try {
            ArrayList arrayList = new ArrayList();
            for (int i10 = 0; i10 < list.size(); i10++) {
                q0.c cVar = (q0.c) list.get(i10);
                if (Build.VERSION.SDK_INT < 31 || (typefaceC = l0.f.c((str = cVar.f31096e))) == null || l0.f.d(typefaceC) == null) {
                    ProviderInfo providerInfoB = b(context.getPackageManager(), cVar, context.getResources());
                    if (providerInfoB == null) {
                        return new i();
                    }
                    arrayList.add(c(context, cVar, providerInfoB.authority));
                } else {
                    arrayList.add(new j[]{new j(str, cVar.f31097f)});
                }
            }
            return new i(arrayList);
        } finally {
            Trace.endSection();
        }
    }

    public static ProviderInfo b(PackageManager packageManager, q0.c cVar, Resources resources) throws PackageManager.NameNotFoundException {
        y yVar = f31086b;
        v.f<d, ProviderInfo> fVar = f31085a;
        c2.a.a("FontProvider.getProvider");
        try {
            List<List<byte[]>> listB = cVar.f31095d;
            String str = cVar.f31092a;
            String str2 = cVar.f31093b;
            if (listB == null) {
                listB = k0.f.b(resources, 0);
            }
            d dVar = new d();
            dVar.f31089a = str;
            dVar.f31090b = str2;
            dVar.f31091c = listB;
            ProviderInfo providerInfo = (ProviderInfo) fVar.b(dVar);
            if (providerInfo != null) {
                Trace.endSection();
                return providerInfo;
            }
            ProviderInfo providerInfoResolveContentProvider = packageManager.resolveContentProvider(str, 0);
            if (providerInfoResolveContentProvider == null) {
                throw new PackageManager.NameNotFoundException("No package found for authority: " + str);
            }
            if (!providerInfoResolveContentProvider.packageName.equals(str2)) {
                throw new PackageManager.NameNotFoundException("Found content provider " + str + ", but package was not " + str2);
            }
            Signature[] signatureArr = packageManager.getPackageInfo(providerInfoResolveContentProvider.packageName, 64).signatures;
            ArrayList arrayList = new ArrayList();
            for (Signature signature : signatureArr) {
                arrayList.add(signature.toByteArray());
            }
            Collections.sort(arrayList, yVar);
            for (int i10 = 0; i10 < listB.size(); i10++) {
                ArrayList arrayList2 = new ArrayList(listB.get(i10));
                Collections.sort(arrayList2, yVar);
                if (arrayList.size() == arrayList2.size()) {
                    int i11 = 0;
                    while (true) {
                        if (i11 >= arrayList.size()) {
                            fVar.c(dVar, providerInfoResolveContentProvider);
                            Trace.endSection();
                            return providerInfoResolveContentProvider;
                        }
                        if (!Arrays.equals((byte[]) arrayList.get(i11), (byte[]) arrayList2.get(i11))) {
                            break;
                        }
                        i11++;
                    }
                }
            }
            Trace.endSection();
            return null;
        } catch (Throwable th2) {
            Trace.endSection();
            throw th2;
        }
    }

    public static j[] c(Context context, q0.c cVar, String str) {
        c2.a.a("FontProvider.query");
        try {
            ArrayList arrayList = new ArrayList();
            Uri uriBuild = new Uri.Builder().scheme("content").authority(str).build();
            Uri uriBuild2 = new Uri.Builder().scheme("content").authority(str).appendPath("file").build();
            a c0306b = Build.VERSION.SDK_INT < 24 ? new C0306b(context, uriBuild) : new c(context, uriBuild);
            Cursor cursorA = null;
            try {
                String[] strArr = {com.huawei.openalliance.ad.ppskit.db.bean.a.ID, "file_id", "font_ttc_index", "font_variation_settings", "font_weight", "font_italic", "result_code"};
                c2.a.a("ContentQueryWrapper.query");
                try {
                    cursorA = c0306b.a(uriBuild, strArr, new String[]{cVar.f31094c});
                    Trace.endSection();
                    if (cursorA != null && cursorA.getCount() > 0) {
                        int columnIndex = cursorA.getColumnIndex("result_code");
                        ArrayList arrayList2 = new ArrayList();
                        int columnIndex2 = cursorA.getColumnIndex(com.huawei.openalliance.ad.ppskit.db.bean.a.ID);
                        int columnIndex3 = cursorA.getColumnIndex("file_id");
                        int columnIndex4 = cursorA.getColumnIndex("font_ttc_index");
                        int columnIndex5 = cursorA.getColumnIndex("font_weight");
                        int columnIndex6 = cursorA.getColumnIndex("font_italic");
                        while (cursorA.moveToNext()) {
                            int i10 = columnIndex != -1 ? cursorA.getInt(columnIndex) : 0;
                            arrayList2.add(new j(columnIndex3 == -1 ? ContentUris.withAppendedId(uriBuild, cursorA.getLong(columnIndex2)) : ContentUris.withAppendedId(uriBuild2, cursorA.getLong(columnIndex3)), columnIndex4 != -1 ? cursorA.getInt(columnIndex4) : 0, columnIndex5 != -1 ? cursorA.getInt(columnIndex5) : 400, columnIndex6 != -1 && cursorA.getInt(columnIndex6) == 1, i10));
                        }
                        arrayList = arrayList2;
                    }
                    if (cursorA != null) {
                        cursorA.close();
                    }
                    c0306b.close();
                    return (j[]) arrayList.toArray(new j[0]);
                } finally {
                    Trace.endSection();
                }
            } catch (Throwable th2) {
                if (cursorA != null) {
                    cursorA.close();
                }
                c0306b.close();
                throw th2;
            }
        } catch (Throwable th3) {
            Trace.endSection();
            throw th3;
        }
    }
}
