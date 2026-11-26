package vh;

import android.os.Build;
import android.os.Environment;
import java.io.File;
import java.util.LinkedHashSet;
import java.util.List;

/* JADX INFO: loaded from: classes4.dex */
public final class s {
    public static List a() {
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        try {
            studio.scillarium.ottnavigator.b bVar = studio.scillarium.ottnavigator.b.f33462g;
            studio.scillarium.ottnavigator.b bVarA = studio.scillarium.ottnavigator.b.a.a();
            b(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOWNLOADS), linkedHashSet);
            b(Environment.getExternalStoragePublicDirectory(Environment.DIRECTORY_DOCUMENTS), linkedHashSet);
            int i10 = Build.VERSION.SDK_INT;
            if (i10 >= 29) {
                b(bVarA.getExternalFilesDir(Environment.DIRECTORY_DOWNLOADS), linkedHashSet);
            }
            if (i10 >= 29) {
                b(bVarA.getExternalFilesDir(Environment.DIRECTORY_DOCUMENTS), linkedHashSet);
            }
            if (i10 < 29) {
                b(Environment.getExternalStorageDirectory(), linkedHashSet);
            }
        } catch (Exception e10) {
            ag.g0.b(e10, null);
        }
        return dc.s.x0(linkedHashSet);
    }

    public static void b(File file, LinkedHashSet linkedHashSet) {
        if (file == null) {
            return;
        }
        try {
            if (file.exists()) {
                linkedHashSet.add(file);
            }
        } catch (Exception unused) {
        }
    }
}
