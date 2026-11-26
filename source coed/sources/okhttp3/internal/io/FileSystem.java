package okhttp3.internal.io;

import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.util.logging.Logger;
import vd.g0;
import vd.i0;
import vd.j0;
import vd.r;
import vd.w;
import vd.y;

/* JADX INFO: loaded from: classes3.dex */
public interface FileSystem {
    public static final Companion Companion = Companion.$$INSTANCE;
    public static final FileSystem SYSTEM = new Companion.SystemFileSystem();

    public static final class Companion {
        static final /* synthetic */ Companion $$INSTANCE = new Companion();

        public static final class SystemFileSystem implements FileSystem {
            @Override // okhttp3.internal.io.FileSystem
            public g0 appendingSink(File file) throws FileNotFoundException {
                try {
                    Logger logger = w.f35454a;
                    return new y(new FileOutputStream(file, true), new j0());
                } catch (FileNotFoundException unused) {
                    file.getParentFile().mkdirs();
                    Logger logger2 = w.f35454a;
                    return new y(new FileOutputStream(file, true), new j0());
                }
            }

            @Override // okhttp3.internal.io.FileSystem
            public void delete(File file) throws IOException {
                if (file.delete() || !file.exists()) {
                    return;
                }
                throw new IOException("failed to delete " + file);
            }

            @Override // okhttp3.internal.io.FileSystem
            public void deleteContents(File file) throws IOException {
                File[] fileArrListFiles = file.listFiles();
                if (fileArrListFiles == null) {
                    throw new IOException("not a readable directory: " + file);
                }
                for (File file2 : fileArrListFiles) {
                    if (file2.isDirectory()) {
                        deleteContents(file2);
                    }
                    if (!file2.delete()) {
                        throw new IOException("failed to delete " + file2);
                    }
                }
            }

            @Override // okhttp3.internal.io.FileSystem
            public boolean exists(File file) {
                return file.exists();
            }

            @Override // okhttp3.internal.io.FileSystem
            public void rename(File file, File file2) throws IOException {
                delete(file2);
                if (file.renameTo(file2)) {
                    return;
                }
                throw new IOException("failed to rename " + file + " to " + file2);
            }

            @Override // okhttp3.internal.io.FileSystem
            public g0 sink(File file) throws FileNotFoundException {
                try {
                    Logger logger = w.f35454a;
                    return new y(new FileOutputStream(file, false), new j0());
                } catch (FileNotFoundException unused) {
                    file.getParentFile().mkdirs();
                    Logger logger2 = w.f35454a;
                    return new y(new FileOutputStream(file, false), new j0());
                }
            }

            @Override // okhttp3.internal.io.FileSystem
            public long size(File file) {
                return file.length();
            }

            @Override // okhttp3.internal.io.FileSystem
            public i0 source(File file) throws FileNotFoundException {
                Logger logger = w.f35454a;
                return new r(new FileInputStream(file), j0.NONE);
            }

            public String toString() {
                return "FileSystem.SYSTEM";
            }
        }

        private Companion() {
        }
    }

    g0 appendingSink(File file) throws FileNotFoundException;

    void delete(File file) throws IOException;

    void deleteContents(File file) throws IOException;

    boolean exists(File file);

    void rename(File file, File file2) throws IOException;

    g0 sink(File file) throws FileNotFoundException;

    long size(File file);

    i0 source(File file) throws FileNotFoundException;
}
