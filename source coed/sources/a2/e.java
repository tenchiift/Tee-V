package a2;

import android.database.sqlite.SQLiteStatement;

/* JADX INFO: loaded from: classes.dex */
public final class e extends d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final SQLiteStatement f277b;

    public e(SQLiteStatement sQLiteStatement) {
        super(sQLiteStatement);
        this.f277b = sQLiteStatement;
    }

    public final void i() {
        this.f277b.executeUpdateDelete();
    }
}
