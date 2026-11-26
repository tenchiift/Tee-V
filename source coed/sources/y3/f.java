package y3;

import android.database.Cursor;
import android.util.Base64;
import java.util.ArrayList;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class f implements g.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final f f37061a = new f();

    @Override // y3.g.a
    public final Object apply(Object obj) {
        Cursor cursor = (Cursor) obj;
        p3.b bVar = g.f37062e;
        ArrayList arrayList = new ArrayList();
        while (cursor.moveToNext()) {
            String string = cursor.getString(1);
            if (string == null) {
                throw new NullPointerException("Null backendName");
            }
            p3.c cVarB = b4.a.b(cursor.getInt(2));
            String string2 = cursor.getString(3);
            arrayList.add(new s3.c(string, string2 == null ? null : Base64.decode(string2, 0), cVarB));
        }
        return arrayList;
    }
}
