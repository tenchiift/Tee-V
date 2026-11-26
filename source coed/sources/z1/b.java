package z1;

import android.content.Context;
import android.database.sqlite.SQLiteDatabase;
import android.util.Log;
import java.io.Closeable;
import java.io.File;

/* JADX INFO: loaded from: classes.dex */
public interface b extends Closeable {

    public static abstract class a {
        public static void a(String str) {
            if (str.equalsIgnoreCase(":memory:") || str.trim().length() == 0) {
                return;
            }
            Log.w("SupportSQLite", "deleting the database file: ".concat(str));
            try {
                SQLiteDatabase.deleteDatabase(new File(str));
            } catch (Exception e10) {
                Log.w("SupportSQLite", "delete failed: ", e10);
            }
        }

        public abstract void b(a2.a aVar, int i10, int i11);
    }

    /* JADX INFO: renamed from: z1.b$b, reason: collision with other inner class name */
    public static class C0402b {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final Context f37262a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final String f37263b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public final a f37264c;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final boolean f37265d;

        public C0402b(Context context, String str, a aVar, boolean z10) {
            this.f37262a = context;
            this.f37263b = str;
            this.f37264c = aVar;
            this.f37265d = z10;
        }
    }

    public interface c {
        b a(C0402b c0402b);
    }

    z1.a I();

    void setWriteAheadLoggingEnabled(boolean z10);
}
