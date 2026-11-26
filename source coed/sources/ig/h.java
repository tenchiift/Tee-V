package ig;

import android.content.Context;
import android.os.Build;
import androidx.appcompat.app.s;
import androidx.appcompat.widget.z;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.ArrayList;
import java.util.List;
import java.util.zip.ZipEntry;
import java.util.zip.ZipInputStream;

/* JADX INFO: loaded from: classes.dex */
public final class h {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final Context f24585a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String[] f24586b;

    public h(Context context) {
        ah.a.f(0L, xa.i.f36807a);
        this.f24585a = context;
        this.f24586b = Build.SUPPORTED_ABIS;
    }

    public static File b(Context context) {
        String[] strArr = xa.i.f36807a;
        File dir = context.getDir(ah.a.f(133143986176L, strArr), 0);
        ah.a.f(163208757248L, strArr);
        String absolutePath = dir.getAbsolutePath();
        String str = File.separator;
        return new File(s.f(absolutePath, str, "6", str, "so"));
    }

    public static void e(File file, File file2) throws IOException {
        file2.mkdirs();
        ZipInputStream zipInputStream = new ZipInputStream(new FileInputStream(file));
        while (true) {
            ZipEntry nextEntry = zipInputStream.getNextEntry();
            if (nextEntry == null) {
                zipInputStream.close();
                return;
            }
            String name = nextEntry.getName();
            String[] strArr = xa.i.f36807a;
            ah.a.f(270582939648L, strArr);
            if (nextEntry.isDirectory()) {
                String strD = z.d(1, 0, name);
                ah.a.f(326417514496L, strArr);
                new File(a9.b.c(file2.getAbsolutePath(), File.separator, strD)).mkdirs();
            } else {
                File file3 = new File(a9.b.c(file2.getAbsolutePath(), File.separator, name));
                file3.createNewFile();
                FileOutputStream fileOutputStream = new FileOutputStream(file3);
                byte[] bArr = new byte[1024];
                while (true) {
                    int i10 = zipInputStream.read(bArr);
                    if (i10 == -1) {
                        break;
                    }
                    fileOutputStream.write(bArr, 0, i10);
                    fileOutputStream.flush();
                }
                fileOutputStream.close();
            }
        }
    }

    public final boolean a() {
        File fileB = b(this.f24585a);
        if (!new File(fileB, ah.a.f(17179869184L, xa.i.f36807a)).exists()) {
            return false;
        }
        d(fileB);
        return true;
    }

    public final List<String> c() {
        ah.a.f(214748364800L, xa.i.f36807a);
        String[] strArr = this.f24586b;
        ArrayList arrayList = new ArrayList(strArr.length);
        for (String str : strArr) {
            arrayList.add("https://raw.githubusercontent.com/ottnav/ott-nav-vlc/master/6/" + str + "/so.zip");
        }
        return dc.s.x0(arrayList);
    }

    public final void d(File file) {
        ClassLoader classLoader = this.f24585a.getClassLoader();
        if (file.exists()) {
            int i10 = Build.VERSION.SDK_INT;
            if (i10 > 25) {
                try {
                    i.c.a(classLoader, file);
                } catch (Throwable unused) {
                    i.b.a(classLoader, file);
                }
            } else {
                if (i10 < 23) {
                    i.a.a(classLoader, file);
                    return;
                }
                try {
                    i.b.a(classLoader, file);
                } catch (Throwable unused2) {
                    i.a.a(classLoader, file);
                }
            }
        }
    }
}
