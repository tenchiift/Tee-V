package y3;

import android.database.sqlite.SQLiteDatabase;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class j implements l.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final j f37071a = new j();

    @Override // y3.l.a
    public final void a(SQLiteDatabase sQLiteDatabase) {
        List<l.a> list = l.f37073c;
        sQLiteDatabase.execSQL("ALTER TABLE events ADD COLUMN payload_encoding TEXT");
    }
}
