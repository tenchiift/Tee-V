package com.huawei.openalliance.ad.ppskit.handlers;

import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import com.huawei.openalliance.ad.ppskit.Cif;
import com.huawei.openalliance.ad.ppskit.ij;
import com.huawei.openalliance.ad.ppskit.ka;
import com.huawei.openalliance.ad.ppskit.kl;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public abstract class i implements ka {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected kl f15956a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    protected Context f15957b;

    public i(Context context) {
        this.f15957b = context.getApplicationContext();
        this.f15956a = af.a(context);
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> int a(Class<T> cls, ContentValues contentValues, ah ahVar, String[] strArr) {
        if (!this.f15956a.c()) {
            return 0;
        }
        Cif cifC = c();
        try {
            return cifC.a(cls.getSimpleName(), contentValues, ahVar.a(), strArr);
        } finally {
            a(cifC);
        }
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> int a(Class<T> cls, ah ahVar, String[] strArr) {
        Cif cifC = c();
        try {
            return cifC.a(cls.getSimpleName(), ahVar == null ? null : ahVar.a(), strArr);
        } finally {
            a(cifC);
        }
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> long a(Class<T> cls, ContentValues contentValues) {
        if (!this.f15956a.c()) {
            return 0L;
        }
        Cif cifC = c();
        try {
            return cifC.a(cls.getSimpleName(), contentValues);
        } finally {
            a(cifC);
        }
    }

    public abstract String a();

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> List<T> a(Class<T> cls, String str, String[] strArr) {
        Cursor cursor;
        ArrayList arrayList = new ArrayList();
        Cif cif = null;
        Cursor cursorA = null;
        try {
            Cif cifC = c();
            try {
                cursorA = cifC.a(str, strArr);
                if (cursorA != null) {
                    while (cursorA.moveToNext()) {
                        try {
                            T tNewInstance = cls.newInstance();
                            tNewInstance.a(cursorA);
                            arrayList.add(tNewInstance);
                        } catch (Throwable th2) {
                            lw.d(a(), "query:" + th2.getClass().getSimpleName());
                        }
                    }
                }
                a(cursorA);
                a(cifC);
            } catch (Throwable th3) {
                th = th3;
                cursor = cursorA;
                cif = cifC;
                try {
                    lw.d(a(), "query db exception: %s", th.getClass().getSimpleName());
                    return arrayList;
                } finally {
                    a(cursor);
                    a(cif);
                }
            }
        } catch (Throwable th4) {
            th = th4;
            cursor = null;
        }
        return arrayList;
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> List<T> a(Class<T> cls, String[] strArr, ah ahVar, String[] strArr2, String str, String str2) {
        Object obj;
        Cursor cursor;
        ArrayList arrayList = new ArrayList();
        Cif cif = null;
        Cursor cursorA = null;
        String strA = ahVar == null ? null : ahVar.a();
        try {
            Cif cifC = c();
            try {
                cursorA = cifC.a(cls.getSimpleName(), strArr, strA, strArr2, str, str2);
                if (cursorA != null) {
                    while (cursorA.moveToNext()) {
                        try {
                            T tNewInstance = cls.newInstance();
                            tNewInstance.a(cursorA);
                            arrayList.add(tNewInstance);
                        } catch (Throwable th2) {
                            lw.d(a(), "query:" + th2.getClass().getSimpleName());
                        }
                    }
                }
                a(cursorA);
                a(cifC);
            } catch (Throwable th3) {
                obj = th3;
                cursor = cursorA;
                cif = cifC;
                try {
                    lw.d(a(), "query db exception: %s", obj.getClass().getSimpleName());
                    return arrayList;
                } finally {
                    a(cursor);
                    a(cif);
                }
            }
        } catch (Throwable th4) {
            obj = th4;
            cursor = null;
        }
        return arrayList;
    }

    public List<String> a(String str, String[] strArr, String str2) {
        Cursor cursor;
        ArrayList arrayList = new ArrayList();
        Cif cif = null;
        Cursor cursorA = null;
        try {
            Cif cifC = c();
            try {
                cursorA = cifC.a(str, strArr);
                if (cursorA != null) {
                    while (cursorA.moveToNext()) {
                        try {
                            arrayList.add(cursorA.getString(cursorA.getColumnIndex(str2)));
                        } catch (Exception unused) {
                            lw.d(a(), "query exception");
                        }
                    }
                }
                a(cursorA);
                a(cifC);
            } catch (Throwable th2) {
                th = th2;
                cursor = cursorA;
                cif = cifC;
                try {
                    lw.d(a(), "query db exception: %s", th.getClass().getSimpleName());
                } finally {
                    a(cursor);
                    a(cif);
                }
            }
        } catch (Throwable th3) {
            th = th3;
            cursor = null;
        }
        return arrayList;
    }

    public void a(Cursor cursor) {
        if (cursor == null) {
            return;
        }
        try {
            cursor.close();
        } catch (Throwable unused) {
            lw.d(a(), "closeCursor exception");
        }
    }

    public void a(Cif cif) {
        if (cif != null) {
            cif.d();
        }
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> void a(Class<T> cls, ContentValues contentValues, ah ahVar, List<String> list) {
        Cif cifC = c();
        try {
            cifC.a(cls.getSimpleName(), contentValues, ahVar.a(), list);
        } finally {
            a(cifC);
        }
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> void a(Class<T> cls, ah ahVar, List<String> list) {
        Cif cifC = c();
        try {
            cifC.a(cls.getSimpleName(), ahVar.a(), list);
        } finally {
            a(cifC);
        }
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> void a(List<ij> list) {
        Cif cifC = c();
        try {
            cifC.a(list);
        } finally {
            a(cifC);
        }
    }

    @Override // com.huawei.openalliance.ad.ppskit.ka
    public void b(String str) {
    }

    public <T extends com.huawei.openalliance.ad.ppskit.db.bean.a> void b(List<ij> list) {
        Cif cifC = c();
        try {
            cifC.b(list);
        } finally {
            a(cifC);
        }
    }

    public abstract Cif c();
}
