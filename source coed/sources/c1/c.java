package c1;

import android.content.ContentResolver;
import android.content.Context;
import android.database.Cursor;
import android.net.Uri;
import android.provider.DocumentsContract;
import android.text.TextUtils;
import android.util.Log;
import androidx.appcompat.widget.z;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final class c extends a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f4703a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final Uri f4704b;

    public c(Context context, Uri uri) {
        this.f4703a = context;
        this.f4704b = uri;
    }

    @Override // c1.a
    public final String b() {
        return b.b(this.f4703a, this.f4704b, "_display_name");
    }

    @Override // c1.a
    public final Uri c() {
        return this.f4704b;
    }

    @Override // c1.a
    public final boolean d() throws Throwable {
        String strB = b.b(this.f4703a, this.f4704b, "mime_type");
        return ("vnd.android.document/directory".equals(strB) || TextUtils.isEmpty(strB)) ? false : true;
    }

    public final boolean e() {
        boolean z10 = false;
        Cursor cursorQuery = null;
        try {
            cursorQuery = this.f4703a.getContentResolver().query(this.f4704b, new String[]{"document_id"}, null, null, null);
            if (cursorQuery.getCount() > 0) {
                z10 = true;
            }
        } catch (Exception e10) {
            Log.w("DocumentFile", "Failed query: " + e10);
        } finally {
            b.a(cursorQuery);
        }
        return z10;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x0074 A[LOOP:1: B:25:0x0071->B:27:0x0074, LOOP_END] */
    public final a[] f() {
        Uri[] uriArr;
        a[] aVarArr;
        Context context = this.f4703a;
        ContentResolver contentResolver = context.getContentResolver();
        Uri uri = this.f4704b;
        Uri uriBuildChildDocumentsUriUsingTree = DocumentsContract.buildChildDocumentsUriUsingTree(uri, DocumentsContract.getDocumentId(uri));
        ArrayList arrayList = new ArrayList();
        Cursor cursorQuery = null;
        try {
            try {
                try {
                    cursorQuery = contentResolver.query(uriBuildChildDocumentsUriUsingTree, new String[]{"document_id"}, null, null, null);
                    while (cursorQuery.moveToNext()) {
                        arrayList.add(DocumentsContract.buildDocumentUriUsingTree(uri, cursorQuery.getString(0)));
                    }
                    try {
                        z.h(cursorQuery);
                    } catch (RuntimeException e10) {
                        throw e10;
                    }
                } catch (Exception e11) {
                    Log.w("DocumentFile", "Failed query: " + e11);
                    Cursor cursor = cursorQuery;
                    if (cursor != null) {
                        try {
                            z.h(cursor);
                        } catch (RuntimeException e12) {
                            throw e12;
                        }
                    }
                    uriArr = (Uri[]) arrayList.toArray(new Uri[0]);
                    aVarArr = new a[uriArr.length];
                    for (int i10 = 0; i10 < uriArr.length; i10++) {
                        aVarArr[i10] = new c(context, uriArr[i10]);
                    }
                    return aVarArr;
                }
            } catch (Throwable th2) {
                Cursor cursor2 = cursorQuery;
                if (cursor2 != null) {
                    try {
                        z.h(cursor2);
                    } catch (RuntimeException e13) {
                        throw e13;
                    } catch (Exception unused) {
                    }
                }
                throw th2;
            }
        } catch (Exception unused2) {
        }
        uriArr = (Uri[]) arrayList.toArray(new Uri[0]);
        aVarArr = new a[uriArr.length];
        while (i10 < uriArr.length) {
            aVarArr[i10] = new c(context, uriArr[i10]);
        }
        return aVarArr;
    }
}
