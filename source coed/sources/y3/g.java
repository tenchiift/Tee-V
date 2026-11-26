package y3;

import android.content.ContentValues;
import android.database.Cursor;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteDatabaseLockedException;
import android.os.SystemClock;
import android.util.Base64;
import i7.u;
import java.util.ArrayList;
import java.util.Arrays;
import java.util.Iterator;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class g implements c, z3.b {

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final p3.b f37062e = new p3.b("proto");

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final l f37063a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final a4.a f37064b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final a4.a f37065c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final y3.a f37066d;

    public interface a<T, U> {
        U apply(T t10);
    }

    public static class b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f37067a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f37068b;

        public b(String str, String str2) {
            this.f37067a = str;
            this.f37068b = str2;
        }
    }

    public g(a4.a aVar, a4.a aVar2, y3.a aVar3, l lVar) {
        this.f37063a = lVar;
        this.f37064b = aVar;
        this.f37065c = aVar2;
        this.f37066d = aVar3;
    }

    public static Long d(SQLiteDatabase sQLiteDatabase, s3.c cVar) {
        StringBuilder sb2 = new StringBuilder("backend_name = ? and priority = ?");
        ArrayList arrayList = new ArrayList(Arrays.asList(cVar.f32385a, String.valueOf(b4.a.a(cVar.f32387c))));
        byte[] bArr = cVar.f32386b;
        if (bArr != null) {
            sb2.append(" and extras = ?");
            arrayList.add(Base64.encodeToString(bArr, 0));
        }
        Cursor cursorQuery = sQLiteDatabase.query("transport_contexts", new String[]{com.huawei.openalliance.ad.ppskit.db.bean.a.ID}, sb2.toString(), (String[]) arrayList.toArray(new String[0]), null, null, null);
        try {
            Cursor cursor = cursorQuery;
            return !cursor.moveToNext() ? null : Long.valueOf(cursor.getLong(0));
        } finally {
            cursorQuery.close();
        }
    }

    public static String i(Iterable<d> iterable) {
        StringBuilder sb2 = new StringBuilder("(");
        Iterator<d> it = iterable.iterator();
        while (it.hasNext()) {
            sb2.append(it.next().b());
            if (it.hasNext()) {
                sb2.append(',');
            }
        }
        sb2.append(')');
        return sb2.toString();
    }

    public static <T> T k(Cursor cursor, a<Cursor, T> aVar) {
        try {
            return aVar.apply(cursor);
        } finally {
            cursor.close();
        }
    }

    @Override // y3.c
    public final boolean B(s3.c cVar) {
        Boolean bool;
        SQLiteDatabase sQLiteDatabaseB = b();
        sQLiteDatabaseB.beginTransaction();
        try {
            Long lD = d(sQLiteDatabaseB, cVar);
            if (lD == null) {
                bool = Boolean.FALSE;
            } else {
                Cursor cursorRawQuery = b().rawQuery("SELECT 1 FROM events WHERE context_id = ? LIMIT 1", new String[]{lD.toString()});
                try {
                    Boolean boolValueOf = Boolean.valueOf(cursorRawQuery.moveToNext());
                    cursorRawQuery.close();
                    bool = boolValueOf;
                } catch (Throwable th2) {
                    cursorRawQuery.close();
                    throw th2;
                }
            }
            sQLiteDatabaseB.setTransactionSuccessful();
            sQLiteDatabaseB.endTransaction();
            return bool.booleanValue();
        } catch (Throwable th3) {
            sQLiteDatabaseB.endTransaction();
            throw th3;
        }
    }

    @Override // y3.c
    public final y3.b E(s3.c cVar, s3.f fVar) {
        p3.c cVar2 = cVar.f32387c;
        fVar.g();
        h3.k.b("SQLiteEventStore");
        new StringBuilder("Storing event with priority=").append(cVar2);
        long jLongValue = ((Long) h(new u(this, cVar, fVar))).longValue();
        if (jLongValue < 1) {
            return null;
        }
        return new y3.b(jLongValue, cVar, fVar);
    }

    @Override // y3.c
    public final Iterable J(s3.c cVar) {
        return (Iterable) h(new androidx.appcompat.widget.g(this, cVar));
    }

    @Override // y3.c
    public final long N(s3.i iVar) {
        Cursor cursorRawQuery = b().rawQuery("SELECT next_request_ms FROM transport_contexts WHERE backend_name = ? and priority = ?", new String[]{iVar.a(), String.valueOf(b4.a.a(iVar.c()))});
        try {
            Cursor cursor = cursorRawQuery;
            return (cursor.moveToNext() ? Long.valueOf(cursor.getLong(0)) : 0L).longValue();
        } finally {
            cursorRawQuery.close();
        }
    }

    @Override // z3.b
    public final <T> T a(z3.b.a<T> aVar) {
        SQLiteDatabase sQLiteDatabaseB = b();
        a4.a aVar2 = this.f37065c;
        long jA = aVar2.a();
        while (true) {
            try {
                sQLiteDatabaseB.beginTransaction();
                try {
                    T tExecute = aVar.execute();
                    sQLiteDatabaseB.setTransactionSuccessful();
                    return tExecute;
                } finally {
                    sQLiteDatabaseB.endTransaction();
                }
            } catch (SQLiteDatabaseLockedException e10) {
                if (aVar2.a() >= ((long) this.f37066d.a()) + jA) {
                    throw new z3.a("Timed out while trying to acquire the lock.", e10);
                }
                SystemClock.sleep(50L);
            }
        }
    }

    public final SQLiteDatabase b() {
        l lVar = this.f37063a;
        lVar.getClass();
        a4.a aVar = this.f37065c;
        long jA = aVar.a();
        while (true) {
            try {
                return lVar.getWritableDatabase();
            } catch (SQLiteDatabaseLockedException e10) {
                if (aVar.a() >= ((long) this.f37066d.a()) + jA) {
                    throw new z3.a("Timed out while trying to open db.", e10);
                }
                SystemClock.sleep(50L);
            }
        }
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f37063a.close();
    }

    @Override // y3.c
    public final int e() {
        long jA = this.f37064b.a() - this.f37066d.b();
        SQLiteDatabase sQLiteDatabaseB = b();
        sQLiteDatabaseB.beginTransaction();
        try {
            int iDelete = sQLiteDatabaseB.delete("events", "timestamp_ms < ?", new String[]{String.valueOf(jA)});
            sQLiteDatabaseB.setTransactionSuccessful();
            return iDelete;
        } finally {
            sQLiteDatabaseB.endTransaction();
        }
    }

    @Override // y3.c
    public final void f(Iterable<d> iterable) {
        if (iterable.iterator().hasNext()) {
            b().compileStatement("DELETE FROM events WHERE _id in " + i(iterable)).execute();
        }
    }

    @Override // y3.c
    public final Iterable<s3.i> g() {
        SQLiteDatabase sQLiteDatabaseB = b();
        sQLiteDatabaseB.beginTransaction();
        try {
            List list = (List) k(sQLiteDatabaseB.rawQuery("SELECT distinct t._id, t.backend_name, t.priority, t.extras FROM transport_contexts AS t, events AS e WHERE e.context_id = t._id", new String[0]), f.f37061a);
            sQLiteDatabaseB.setTransactionSuccessful();
            return list;
        } finally {
            sQLiteDatabaseB.endTransaction();
        }
    }

    public final <T> T h(a<SQLiteDatabase, T> aVar) {
        SQLiteDatabase sQLiteDatabaseB = b();
        sQLiteDatabaseB.beginTransaction();
        try {
            T tApply = aVar.apply(sQLiteDatabaseB);
            sQLiteDatabaseB.setTransactionSuccessful();
            return tApply;
        } finally {
            sQLiteDatabaseB.endTransaction();
        }
    }

    @Override // y3.c
    public final void t(final long j, final s3.c cVar) {
        h(new a(j, cVar) { // from class: y3.e

            /* JADX INFO: renamed from: a, reason: collision with root package name */
            public final long f37059a;

            /* JADX INFO: renamed from: b, reason: collision with root package name */
            public final s3.c f37060b;

            {
                this.f37059a = j;
                this.f37060b = cVar;
            }

            @Override // y3.g.a
            public final Object apply(Object obj) {
                SQLiteDatabase sQLiteDatabase = (SQLiteDatabase) obj;
                p3.b bVar = g.f37062e;
                ContentValues contentValues = new ContentValues();
                contentValues.put("next_request_ms", Long.valueOf(this.f37059a));
                s3.c cVar2 = this.f37060b;
                String str = cVar2.f32385a;
                p3.c cVar3 = cVar2.f32387c;
                if (sQLiteDatabase.update("transport_contexts", contentValues, "backend_name = ? and priority = ?", new String[]{str, String.valueOf(b4.a.a(cVar3))}) < 1) {
                    contentValues.put("backend_name", str);
                    contentValues.put("priority", Integer.valueOf(b4.a.a(cVar3)));
                    sQLiteDatabase.insert("transport_contexts", null, contentValues);
                }
                return null;
            }
        });
    }

    @Override // y3.c
    public final void y(Iterable<d> iterable) {
        if (iterable.iterator().hasNext()) {
            String str = "UPDATE events SET num_attempts = num_attempts + 1 WHERE _id in " + i(iterable);
            SQLiteDatabase sQLiteDatabaseB = b();
            sQLiteDatabaseB.beginTransaction();
            try {
                sQLiteDatabaseB.compileStatement(str).execute();
                sQLiteDatabaseB.compileStatement("DELETE FROM events WHERE num_attempts >= 16").execute();
                sQLiteDatabaseB.setTransactionSuccessful();
            } finally {
                sQLiteDatabaseB.endTransaction();
            }
        }
    }
}
