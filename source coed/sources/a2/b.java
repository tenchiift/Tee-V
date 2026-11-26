package a2;

import android.content.Context;
import android.database.Cursor;
import android.database.DatabaseErrorHandler;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteException;
import android.database.sqlite.SQLiteOpenHelper;
import android.os.Build;
import android.util.Log;
import android.util.Pair;
import androidx.work.impl.WorkDatabase_Impl;
import java.io.File;
import java.io.IOException;
import java.util.Iterator;
import java.util.List;
import v1.f;
import v1.g;
import v1.h;
import vg.o0;

/* JADX INFO: loaded from: classes.dex */
public final class b implements z1.b {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f264a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f265b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final z1.b.a f266c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final boolean f267d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final Object f268e = new Object();

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public a f269f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public boolean f270g;

    public static class a extends SQLiteOpenHelper {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final a2.a[] f271a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final z1.b.a f272b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public boolean f273c;

        /* JADX INFO: renamed from: a2.b$a$a, reason: collision with other inner class name */
        public class C0002a implements DatabaseErrorHandler {

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final /* synthetic */ z1.b.a f274a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final /* synthetic */ a2.a[] f275b;

            public C0002a(z1.b.a aVar, a2.a[] aVarArr) {
                this.f274a = aVar;
                this.f275b = aVarArr;
            }

            @Override // android.database.DatabaseErrorHandler
            public final void onCorruption(SQLiteDatabase sQLiteDatabase) {
                a2.a aVarA = a.a(this.f275b, sQLiteDatabase);
                this.f274a.getClass();
                Log.e("SupportSQLite", "Corruption reported by sqlite on database: " + aVarA.f262a.getPath());
                SQLiteDatabase sQLiteDatabase2 = aVarA.f262a;
                if (!sQLiteDatabase2.isOpen()) {
                    z1.b.a.a(sQLiteDatabase2.getPath());
                    return;
                }
                List<Pair<String, String>> attachedDbs = null;
                try {
                    try {
                        attachedDbs = sQLiteDatabase2.getAttachedDbs();
                    } finally {
                        if (attachedDbs != null) {
                            Iterator<Pair<String, String>> it = attachedDbs.iterator();
                            while (it.hasNext()) {
                                z1.b.a.a((String) it.next().second);
                            }
                        } else {
                            z1.b.a.a(sQLiteDatabase2.getPath());
                        }
                    }
                } catch (SQLiteException unused) {
                }
                try {
                    aVarA.close();
                } catch (IOException unused2) {
                }
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public a(Context context, String str, a2.a[] aVarArr, z1.b.a aVar) {
            super(context, str, null, 12, new C0002a(aVar, aVarArr));
            aVar.getClass();
            this.f272b = aVar;
            this.f271a = aVarArr;
        }

        public static a2.a a(a2.a[] aVarArr, SQLiteDatabase sQLiteDatabase) {
            a2.a aVar = aVarArr[0];
            if (aVar == null || aVar.f262a != sQLiteDatabase) {
                aVarArr[0] = new a2.a(sQLiteDatabase);
            }
            return aVarArr[0];
        }

        public final synchronized z1.a b() {
            this.f273c = false;
            SQLiteDatabase writableDatabase = getWritableDatabase();
            if (!this.f273c) {
                return a(this.f271a, writableDatabase);
            }
            close();
            return b();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper, java.lang.AutoCloseable
        public final synchronized void close() {
            super.close();
            this.f271a[0] = null;
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onConfigure(SQLiteDatabase sQLiteDatabase) {
            a(this.f271a, sQLiteDatabase);
            this.f272b.getClass();
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onCreate(SQLiteDatabase sQLiteDatabase) {
            a2.a aVarA = a(this.f271a, sQLiteDatabase);
            h hVar = (h) this.f272b;
            WorkDatabase_Impl.a aVar = hVar.f34946b;
            Cursor cursorH = aVarA.h("SELECT count(*) FROM sqlite_master WHERE name != 'android_metadata'");
            try {
                boolean z10 = cursorH.moveToFirst() && cursorH.getInt(0) == 0;
                cursorH.close();
                aVar.a(aVarA);
                if (!z10) {
                    h.b bVarB = aVar.b(aVarA);
                    if (!bVarB.f34947a) {
                        throw new IllegalStateException("Pre-packaged database has an invalid schema: " + bVarB.f34948b);
                    }
                }
                hVar.c(aVarA);
                WorkDatabase_Impl workDatabase_Impl = WorkDatabase_Impl.this;
                int i10 = WorkDatabase_Impl.f4277s;
                List<g.b> list = workDatabase_Impl.f34928g;
                if (list != null) {
                    int size = list.size();
                    for (int i11 = 0; i11 < size; i11++) {
                        workDatabase_Impl.f34928g.get(i11).getClass();
                    }
                }
            } catch (Throwable th2) {
                cursorH.close();
                throw th2;
            }
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onDowngrade(SQLiteDatabase sQLiteDatabase, int i10, int i11) {
            this.f273c = true;
            ((h) this.f272b).b(a(this.f271a, sQLiteDatabase), i10, i11);
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onOpen(SQLiteDatabase sQLiteDatabase) {
            if (this.f273c) {
                return;
            }
            z1.b.a aVar = this.f272b;
            a2.a aVarA = a(this.f271a, sQLiteDatabase);
            h hVar = (h) aVar;
            WorkDatabase_Impl.a aVar2 = hVar.f34946b;
            Cursor cursorH = aVarA.h("SELECT 1 FROM sqlite_master WHERE type = 'table' AND name='room_master_table'");
            try {
                boolean z10 = cursorH.moveToFirst() && cursorH.getInt(0) != 0;
                cursorH.close();
                if (z10) {
                    Cursor cursorI = aVarA.i(new o0("SELECT identity_hash FROM room_master_table WHERE id = 42 LIMIT 1"));
                    try {
                        String string = cursorI.moveToFirst() ? cursorI.getString(0) : null;
                        cursorI.close();
                        if (!"c103703e120ae8cc73c9248622f3cd1e".equals(string) && !"49f946663a8deb7054212b8adda248c6".equals(string)) {
                            throw new IllegalStateException("Room cannot verify the data integrity. Looks like you've changed schema but forgot to update the version number. You can simply fix this by increasing the version number.");
                        }
                    } catch (Throwable th2) {
                        cursorI.close();
                        throw th2;
                    }
                } else {
                    h.b bVarB = aVar2.b(aVarA);
                    if (!bVarB.f34947a) {
                        throw new IllegalStateException("Pre-packaged database has an invalid schema: " + bVarB.f34948b);
                    }
                    hVar.c(aVarA);
                }
                WorkDatabase_Impl.a aVar3 = hVar.f34946b;
                WorkDatabase_Impl workDatabase_Impl = WorkDatabase_Impl.this;
                int i10 = WorkDatabase_Impl.f4277s;
                workDatabase_Impl.f34922a = aVarA;
                aVarA.d("PRAGMA foreign_keys = ON");
                f fVar = WorkDatabase_Impl.this.f34925d;
                synchronized (fVar) {
                    try {
                        if (fVar.f34911e) {
                            Log.e("ROOM", "Invalidation tracker is initialized twice :/.");
                        } else {
                            aVarA.d("PRAGMA temp_store = MEMORY;");
                            aVarA.d("PRAGMA recursive_triggers='ON';");
                            aVarA.d("CREATE TEMP TABLE room_table_modification_log(table_id INTEGER PRIMARY KEY, invalidated INTEGER NOT NULL DEFAULT 0)");
                            fVar.c(aVarA);
                            fVar.f34912f = new e(aVarA.f262a.compileStatement("UPDATE room_table_modification_log SET invalidated = 0 WHERE invalidated = 1 "));
                            fVar.f34911e = true;
                        }
                    } catch (Throwable th3) {
                        throw th3;
                    }
                }
                List<g.b> list = WorkDatabase_Impl.this.f34928g;
                if (list != null) {
                    int size = list.size();
                    for (int i11 = 0; i11 < size; i11++) {
                        WorkDatabase_Impl.this.f34928g.get(i11).a(aVarA);
                    }
                }
                hVar.f34945a = null;
            } catch (Throwable th4) {
                cursorH.close();
                throw th4;
            }
        }

        @Override // android.database.sqlite.SQLiteOpenHelper
        public final void onUpgrade(SQLiteDatabase sQLiteDatabase, int i10, int i11) {
            this.f273c = true;
            this.f272b.b(a(this.f271a, sQLiteDatabase), i10, i11);
        }
    }

    public b(Context context, String str, z1.b.a aVar, boolean z10) {
        this.f264a = context;
        this.f265b = str;
        this.f266c = aVar;
        this.f267d = z10;
    }

    @Override // z1.b
    public final z1.a I() {
        return a().b();
    }

    public final a a() {
        a aVar;
        synchronized (this.f268e) {
            try {
                if (this.f269f == null) {
                    a2.a[] aVarArr = new a2.a[1];
                    if (Build.VERSION.SDK_INT < 23 || this.f265b == null || !this.f267d) {
                        this.f269f = new a(this.f264a, this.f265b, aVarArr, this.f266c);
                    } else {
                        this.f269f = new a(this.f264a, new File(this.f264a.getNoBackupFilesDir(), this.f265b).getAbsolutePath(), aVarArr, this.f266c);
                    }
                    this.f269f.setWriteAheadLoggingEnabled(this.f270g);
                }
                aVar = this.f269f;
            } catch (Throwable th2) {
                throw th2;
            }
        }
        return aVar;
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        a().close();
    }

    @Override // z1.b
    public final void setWriteAheadLoggingEnabled(boolean z10) {
        synchronized (this.f268e) {
            try {
                a aVar = this.f269f;
                if (aVar != null) {
                    aVar.setWriteAheadLoggingEnabled(z10);
                }
                this.f270g = z10;
            } catch (Throwable th2) {
                throw th2;
            }
        }
    }
}
