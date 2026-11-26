package ru.ok.tracer.startup;

import android.content.ContentProvider;
import android.content.ContentValues;
import android.content.Context;
import android.content.res.Resources;
import android.database.Cursor;
import android.net.Uri;
import android.os.Bundle;
import java.util.ArrayList;
import java.util.concurrent.atomic.AtomicReference;
import rf.a;
import rf.b;
import tf.c;
import xc.l;
import ze.i;

/* JADX INFO: loaded from: classes.dex */
public final class InitializationProvider extends ContentProvider {
    @Override // android.content.ContentProvider
    public final int delete(Uri uri, String str, String[] strArr) {
        throw new UnsupportedOperationException();
    }

    @Override // android.content.ContentProvider
    public final String getType(Uri uri) {
        throw new UnsupportedOperationException();
    }

    @Override // android.content.ContentProvider
    public final Uri insert(Uri uri, ContentValues contentValues) {
        throw new UnsupportedOperationException();
    }

    @Override // android.content.ContentProvider
    public final boolean onCreate() {
        String string;
        Context context = getContext();
        if (context == null) {
            throw new IllegalStateException();
        }
        AtomicReference<Context> atomicReference = b.f32139a;
        Context applicationContext = context.getApplicationContext();
        if (applicationContext == null) {
            throw new IllegalArgumentException("applicationContext required");
        }
        AtomicReference<Context> atomicReference2 = b.f32139a;
        do {
            if (atomicReference2.compareAndSet(null, applicationContext)) {
                String packageName = context.getPackageName();
                Resources resources = context.getResources();
                int identifier = resources.getIdentifier("tracer_is_disabled", "bool", packageName);
                Boolean boolValueOf = identifier != 0 ? Boolean.valueOf(resources.getBoolean(identifier)) : null;
                int i10 = 0;
                if (boolValueOf != null ? boolValueOf.booleanValue() : false) {
                    c cVar = c.f34435a;
                    i.f37619b = true;
                    return true;
                }
                Bundle bundle = cf.b.a(applicationContext.getPackageManager(), applicationContext.getPackageName()).metaData;
                ArrayList arrayList = new ArrayList();
                for (String str : bundle.keySet()) {
                    if (l.w(str, "ru.ok.tracer.startup.Initializer@", false) && (string = bundle.getString(str)) != null) {
                        arrayList.add(Class.forName(string));
                    }
                }
                if (arrayList.isEmpty()) {
                    c cVar2 = c.f34435a;
                    return true;
                }
                ArrayList arrayList2 = new ArrayList(arrayList.size());
                int size = arrayList.size();
                int i11 = 0;
                while (i11 < size) {
                    Object obj = arrayList.get(i11);
                    i11++;
                    b.a(arrayList2, (Class) obj);
                }
                int size2 = arrayList2.size();
                while (i10 < size2) {
                    Object obj2 = arrayList2.get(i10);
                    i10++;
                    ((a) obj2).create(applicationContext);
                }
            }
            return true;
        } while (atomicReference2.get() == null);
        if (applicationContext != b.f32139a.get()) {
            throw new IllegalStateException("Trying to initialize again with different app context");
        }
        return true;
    }

    @Override // android.content.ContentProvider
    public final Cursor query(Uri uri, String[] strArr, String str, String[] strArr2, String str2) {
        throw new UnsupportedOperationException();
    }

    @Override // android.content.ContentProvider
    public final int update(Uri uri, ContentValues contentValues, String str, String[] strArr) {
        throw new UnsupportedOperationException();
    }
}
