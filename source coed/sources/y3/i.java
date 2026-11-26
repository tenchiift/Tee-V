package y3;

import android.database.sqlite.SQLiteDatabase;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class i implements l.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final i f37070a = new i();

    @Override // y3.l.a
    public final void a(SQLiteDatabase sQLiteDatabase) {
        List<l.a> list = l.f37073c;
        sQLiteDatabase.execSQL("ALTER TABLE transport_contexts ADD COLUMN extras BLOB");
        sQLiteDatabase.execSQL("CREATE UNIQUE INDEX contexts_backend_priority_extras on transport_contexts(backend_name, priority, extras)");
        sQLiteDatabase.execSQL("DROP INDEX contexts_backend_priority");
    }
}
