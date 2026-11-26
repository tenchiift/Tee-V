package a2;

import android.database.Cursor;
import android.database.SQLException;
import android.database.sqlite.SQLiteCursor;
import android.database.sqlite.SQLiteCursorDriver;
import android.database.sqlite.SQLiteDatabase;
import android.database.sqlite.SQLiteQuery;
import java.io.IOException;
import vg.o0;

/* JADX INFO: loaded from: classes.dex */
public final class a implements z1.a {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final String[] f261b = new String[0];

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SQLiteDatabase f262a;

    /* JADX INFO: renamed from: a2.a$a, reason: collision with other inner class name */
    public class C0001a implements SQLiteDatabase.CursorFactory {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final /* synthetic */ z1.c f263a;

        public C0001a(z1.c cVar) {
            this.f263a = cVar;
        }

        @Override // android.database.sqlite.SQLiteDatabase.CursorFactory
        public final Cursor newCursor(SQLiteDatabase sQLiteDatabase, SQLiteCursorDriver sQLiteCursorDriver, String str, SQLiteQuery sQLiteQuery) {
            this.f263a.b(new d(sQLiteQuery));
            return new SQLiteCursor(sQLiteCursorDriver, str, sQLiteQuery);
        }
    }

    public a(SQLiteDatabase sQLiteDatabase) {
        this.f262a = sQLiteDatabase;
    }

    public final void a() {
        this.f262a.beginTransaction();
    }

    public final void b() {
        this.f262a.endTransaction();
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() throws IOException {
        this.f262a.close();
    }

    public final void d(String str) throws SQLException {
        this.f262a.execSQL(str);
    }

    public final Cursor h(String str) {
        return i(new o0(str));
    }

    public final Cursor i(z1.c cVar) {
        return this.f262a.rawQueryWithFactory(new C0001a(cVar), cVar.a(), f261b, null);
    }

    public final void k() {
        this.f262a.setTransactionSuccessful();
    }
}
