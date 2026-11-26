package a2;

import android.database.sqlite.SQLiteProgram;
import java.io.Closeable;

/* JADX INFO: loaded from: classes.dex */
public class d implements Closeable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final SQLiteProgram f276a;

    public d(SQLiteProgram sQLiteProgram) {
        this.f276a = sQLiteProgram;
    }

    public final void a(int i10, byte[] bArr) {
        this.f276a.bindBlob(i10, bArr);
    }

    public final void b(int i10, long j) {
        this.f276a.bindLong(i10, j);
    }

    @Override // java.io.Closeable, java.lang.AutoCloseable
    public final void close() {
        this.f276a.close();
    }

    public final void d(int i10) {
        this.f276a.bindNull(i10);
    }

    public final void h(int i10, String str) {
        this.f276a.bindString(i10, str);
    }
}
