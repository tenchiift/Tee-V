package com.huawei.openalliance.ad.ppskit;

import a0.a;
import android.content.ContentValues;
import android.content.Context;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteOpenHelper;
import com.huawei.openalliance.ad.ppskit.utils.dd;
import java.util.Iterator;
import java.util.List;
import java.util.Locale;
import java.util.concurrent.atomic.AtomicInteger;

/* JADX INFO: renamed from: com.huawei.openalliance.ad.ppskit.if, reason: invalid class name */
/* JADX INFO: loaded from: classes3.dex */
public abstract class Cif extends SQLiteOpenHelper {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    protected static AtomicInteger f16125a = new AtomicInteger();

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private SQLiteDatabase f16126b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private int f16127c;

    public Cif(Context context, String str, SQLiteDatabase.CursorFactory cursorFactory, int i10) {
        super(context, str, cursorFactory, i10);
        this.f16126b = null;
        this.f16127c = i10;
    }

    private void a(int i10, boolean z10) {
        try {
            try {
                ig igVarC = c();
                this.f16126b.beginTransaction();
                if (z10) {
                    igVarC.e();
                } else {
                    igVarC.d();
                }
                this.f16126b.setTransactionSuccessful();
            } catch (jb unused) {
                lw.c(a(), "initTables error");
            }
        } finally {
            this.f16126b.endTransaction();
        }
    }

    private boolean a(SQLiteDatabase sQLiteDatabase, ij ijVar) {
        Cursor cursorQuery = null;
        try {
            try {
                cursorQuery = sQLiteDatabase.query(ijVar.a(), ijVar.b(), ijVar.c(), ijVar.d(), ijVar.e(), ijVar.f(), ijVar.g(), ijVar.h());
                if (cursorQuery != null) {
                    return cursorQuery.getCount() > 0;
                }
            } catch (Exception e10) {
                lw.d(a(), "query exception：%s", e10.getClass().getSimpleName());
            }
            return false;
        } finally {
            dd.a(cursorQuery);
        }
    }

    private boolean g(String str) {
        return c().a(str);
    }

    public synchronized int a(String str, ContentValues contentValues, String str2, String[] strArr) {
        int iUpdate;
        try {
            iUpdate = getWritableDatabase().update(str, contentValues, str2, strArr);
        } catch (Throwable th2) {
            lw.c(a(), "update %s", th2.getClass().getSimpleName());
            lw.a(a(), "update " + th2.getMessage());
            iUpdate = 0;
        }
        return iUpdate;
    }

    public synchronized int a(String str, String str2, String[] strArr) {
        int iDelete;
        try {
            iDelete = getWritableDatabase().delete(str, str2, strArr);
        } catch (Exception unused) {
            lw.c(a(), "delete ex");
            iDelete = 0;
        }
        return iDelete;
    }

    public synchronized long a(String str, ContentValues contentValues) {
        long jInsertOrThrow;
        try {
            jInsertOrThrow = getWritableDatabase().insertOrThrow(str, null, contentValues);
        } catch (Throwable th2) {
            lw.a(a(), "insert ex %s", th2.getMessage());
            lw.c(a(), "insert ex ".concat(th2.getClass().getSimpleName()));
            lw.a(3, th2);
            jInsertOrThrow = -1;
        }
        return jInsertOrThrow;
    }

    public synchronized Cursor a(String str, String[] strArr) {
        return getReadableDatabase().rawQuery(str, strArr);
    }

    public synchronized Cursor a(String str, String[] strArr, String str2, String[] strArr2, String str3, String str4) {
        return getReadableDatabase().query(str, strArr, str2, strArr2, null, null, str3, str4);
    }

    public abstract String a();

    public void a(String str) {
        if (!g(str)) {
            lw.c(a(), "tableName: %s is invalid", str);
            return;
        }
        try {
            this.f16126b.execSQL(" DROP TABLE _temp_" + str);
        } catch (Exception e10) {
            lw.c(a(), "delete temp tableName: %s failed, exception: %s", str, e10.getClass().getSimpleName());
        }
    }

    public synchronized void a(String str, ContentValues contentValues, String str2, List<String> list) {
        SQLiteDatabase writableDatabase;
        if (list != null) {
            if (!list.isEmpty()) {
                try {
                    writableDatabase = getWritableDatabase();
                    try {
                        writableDatabase.beginTransaction();
                        Iterator<String> it = list.iterator();
                        while (it.hasNext()) {
                            writableDatabase.update(str, contentValues, str2, new String[]{it.next()});
                        }
                        writableDatabase.setTransactionSuccessful();
                    } catch (Throwable th2) {
                        th = th2;
                        try {
                            lw.a(5, a(), "update ", th);
                            if (writableDatabase != null) {
                            }
                            return;
                        } catch (Throwable th3) {
                            if (writableDatabase != null) {
                                writableDatabase.endTransaction();
                            }
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                    writableDatabase = null;
                }
                writableDatabase.endTransaction();
                return;
            }
        }
        lw.a(a(), "nothing update, items is empty");
    }

    public synchronized void a(String str, String str2, List<String> list) {
        SQLiteDatabase writableDatabase;
        if (list != null) {
            if (!list.isEmpty()) {
                try {
                    writableDatabase = getWritableDatabase();
                    try {
                        writableDatabase.beginTransaction();
                        Iterator<String> it = list.iterator();
                        while (it.hasNext()) {
                            writableDatabase.delete(str, str2, new String[]{it.next()});
                        }
                        writableDatabase.setTransactionSuccessful();
                        writableDatabase.endTransaction();
                        return;
                    } catch (Throwable th2) {
                        th = th2;
                        if (writableDatabase != null) {
                            writableDatabase.endTransaction();
                        }
                        throw th;
                    }
                } catch (Throwable th3) {
                    th = th3;
                    writableDatabase = null;
                }
            }
        }
        lw.a(a(), "noting delete, items is empty");
    }

    public synchronized void a(List<ij> list) {
        if (list != null) {
            if (!list.isEmpty()) {
                SQLiteDatabase sQLiteDatabase = null;
                try {
                    SQLiteDatabase writableDatabase = getWritableDatabase();
                    try {
                        writableDatabase.beginTransaction();
                        for (ij ijVar : list) {
                            if (a(writableDatabase, ijVar)) {
                                writableDatabase.update(ijVar.a(), ijVar.k(), ijVar.i(), ijVar.j());
                            } else {
                                writableDatabase.insertOrThrow(ijVar.a(), null, ijVar.k());
                            }
                        }
                        writableDatabase.setTransactionSuccessful();
                        writableDatabase.endTransaction();
                    } catch (Throwable th2) {
                        th = th2;
                        sQLiteDatabase = writableDatabase;
                        try {
                            lw.a(5, a(), "insertOrUpdate ", th);
                            if (sQLiteDatabase != null) {
                                sQLiteDatabase.endTransaction();
                            }
                        } catch (Throwable th3) {
                            if (sQLiteDatabase != null) {
                                sQLiteDatabase.endTransaction();
                            }
                            throw th3;
                        }
                    }
                } catch (Throwable th4) {
                    th = th4;
                }
            }
        }
    }

    public void b(String str) {
        if (!g(str)) {
            lw.c(a(), "tableName: %s is invalid", str);
            return;
        }
        try {
            this.f16126b.execSQL(" DROP TABLE " + str);
        } catch (Exception e10) {
            lw.c(a(), "delete table: %s fail, exception: %s", str, e10.getClass().getSimpleName());
        }
    }

    public synchronized void b(List<ij> list) {
        if (com.huawei.openalliance.ad.ppskit.utils.br.a(list)) {
            return;
        }
        SQLiteDatabase sQLiteDatabase = null;
        try {
            SQLiteDatabase writableDatabase = getWritableDatabase();
            try {
                writableDatabase.beginTransaction();
                for (ij ijVar : list) {
                    writableDatabase.insertOrThrow(ijVar.a(), null, ijVar.k());
                }
                writableDatabase.setTransactionSuccessful();
                writableDatabase.endTransaction();
            } catch (Throwable th2) {
                th = th2;
                sQLiteDatabase = writableDatabase;
                try {
                    lw.a(a(), "insert ex %s", th.getMessage());
                    lw.c(a(), "insert ex " + th.getClass().getSimpleName());
                    lw.a(3, th);
                    if (sQLiteDatabase != null) {
                        sQLiteDatabase.endTransaction();
                    }
                } catch (Throwable th3) {
                    if (sQLiteDatabase != null) {
                        sQLiteDatabase.endTransaction();
                    }
                    throw th3;
                }
            }
        } catch (Throwable th4) {
            th = th4;
        }
    }

    public abstract ig c();

    public void c(String str) throws jb {
        try {
            this.f16126b.execSQL(str);
        } catch (Exception unused) {
            lw.c(a(), "executeSQL error");
            throw new jb("execute sql failed");
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
    public synchronized void close() {
        if (f16125a.decrementAndGet() <= 0) {
            super.close();
        }
    }

    public synchronized void d() {
        close();
    }

    public String[] d(String str) throws jb {
        if (!g(str)) {
            Locale locale = Locale.ENGLISH;
            throw new jb(a.b("tableName: ", str.trim(), " is invalid"));
        }
        Cursor cursorRawQuery = null;
        try {
            try {
                cursorRawQuery = this.f16126b.rawQuery(a.b(" select * from ", str, " order by _id asc LIMIT 1"), null);
                cursorRawQuery.moveToNext();
                String[] columnNames = cursorRawQuery.getColumnNames();
                cursorRawQuery.close();
                return columnNames;
            } catch (Exception unused) {
                lw.c(a(), "getColumnNames error");
                Locale locale2 = Locale.ENGLISH;
                throw new jb("get new tableName: " + str.trim() + " column names failed");
            }
        } catch (Throwable th2) {
            if (cursorRawQuery != null) {
                cursorRawQuery.close();
            }
            throw th2;
        }
    }

    public boolean e(String str) throws jb {
        if (!g(str)) {
            Locale locale = Locale.ENGLISH;
            throw new jb(a.b("tableName: ", str.trim(), " is invalid"));
        }
        Cursor cursorRawQuery = null;
        try {
            try {
                cursorRawQuery = this.f16126b.rawQuery("select count(1) as c from sqlite_master where type ='table' and name = ?", new String[]{str.trim()});
                boolean z10 = false;
                if (cursorRawQuery.moveToNext() && cursorRawQuery.getInt(0) > 0) {
                    z10 = true;
                }
                cursorRawQuery.close();
                return z10;
            } catch (Throwable th2) {
                if (cursorRawQuery != null) {
                    cursorRawQuery.close();
                }
                throw th2;
            }
        } catch (Throwable unused) {
            Locale locale2 = Locale.ENGLISH;
            throw new jb("query tableName: " + str.trim() + " failed");
        }
    }

    public void f(String str) throws jb {
        if (!g(str)) {
            Locale locale = Locale.ENGLISH;
            throw new jb(a.b("tableName: ", str.trim(), " is invalid"));
        }
        try {
            this.f16126b.execSQL(" ALTER TABLE " + str + " RENAME TO _temp_" + str);
        } catch (Throwable unused) {
            lw.c(a(), "modifyTableName fail");
            Locale locale2 = Locale.ENGLISH;
            throw new jb(a.b("modify tableName: ", str.trim(), " name failed"));
        }
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onCreate(SQLiteDatabase sQLiteDatabase) {
        f16125a.incrementAndGet();
        this.f16126b = sQLiteDatabase;
        a(this.f16127c, false);
        f16125a.decrementAndGet();
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onDowngrade(SQLiteDatabase sQLiteDatabase, int i10, int i11) {
        f16125a.incrementAndGet();
        this.f16126b = sQLiteDatabase;
        a(i11, false);
        f16125a.decrementAndGet();
    }

    @Override // android.database.sqlite.SQLiteOpenHelper
    public void onUpgrade(SQLiteDatabase sQLiteDatabase, int i10, int i11) {
        f16125a.incrementAndGet();
        this.f16126b = sQLiteDatabase;
        a(i11, false);
        f16125a.decrementAndGet();
    }
}
