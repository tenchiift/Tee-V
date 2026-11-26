package gf;

import java.io.File;
import java.io.IOException;
import nc.d;

/* JADX INFO: loaded from: classes.dex */
public final class a {
    public static final void a(File file) throws IOException {
        if (!file.exists() || d.w(file)) {
            return;
        }
        throw new IOException("Can't delete " + file);
    }

    public static final void b(File file) throws IOException {
        if (!file.exists()) {
            if (file.mkdirs()) {
                return;
            }
            throw new IOException("Can't create " + file);
        }
        if (file.isDirectory()) {
            return;
        }
        throw new IOException(file + " is not a directory");
    }

    public static final void c(File file, File file2) throws IOException {
        if (file.renameTo(file2)) {
            return;
        }
        throw new IOException("Can't rename " + file + " to " + file2);
    }
}
