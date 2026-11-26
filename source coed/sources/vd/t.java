package vd;

import com.unity3d.ads.core.data.datasource.AndroidDynamicDeviceInfoDataSource;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InterruptedIOException;
import java.io.RandomAccessFile;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Logger;

/* JADX INFO: loaded from: classes3.dex */
public class t extends l {
    @Override // vd.l
    public final g0 a(z zVar) {
        File file = zVar.toFile();
        Logger logger = w.f35454a;
        return new y(new FileOutputStream(file, true), new j0());
    }

    @Override // vd.l
    public void b(z zVar, z zVar2) throws IOException {
        if (zVar.toFile().renameTo(zVar2.toFile())) {
            return;
        }
        throw new IOException("failed to move " + zVar + " to " + zVar2);
    }

    @Override // vd.l
    public final void c(z zVar) throws IOException {
        if (zVar.toFile().mkdir()) {
            return;
        }
        k kVarH = h(zVar);
        if (kVarH == null || !kVarH.f35429b) {
            throw new IOException("failed to create directory: " + zVar);
        }
    }

    @Override // vd.l
    public final void d(z zVar) throws IOException {
        if (Thread.interrupted()) {
            throw new InterruptedIOException("interrupted");
        }
        File file = zVar.toFile();
        if (file.delete() || !file.exists()) {
            return;
        }
        throw new IOException("failed to delete " + zVar);
    }

    @Override // vd.l
    public final List<z> f(z zVar) throws IOException {
        File file = zVar.toFile();
        String[] list = file.list();
        if (list == null) {
            if (file.exists()) {
                throw new IOException("failed to list " + zVar);
            }
            throw new FileNotFoundException("no such file: " + zVar);
        }
        ArrayList arrayList = new ArrayList();
        for (String str : list) {
            arrayList.add(zVar.d(str));
        }
        dc.p.R(arrayList);
        return arrayList;
    }

    @Override // vd.l
    public k h(z zVar) {
        File file = zVar.toFile();
        boolean zIsFile = file.isFile();
        boolean zIsDirectory = file.isDirectory();
        long jLastModified = file.lastModified();
        long length = file.length();
        if (!zIsFile && !zIsDirectory && jLastModified == 0 && length == 0 && !file.exists()) {
            return null;
        }
        return new k(zIsFile, zIsDirectory, null, Long.valueOf(length), null, Long.valueOf(jLastModified), null);
    }

    @Override // vd.l
    public final j i(z zVar) {
        return new s(new RandomAccessFile(zVar.toFile(), AndroidDynamicDeviceInfoDataSource.DIRECTORY_MODE_READ));
    }

    @Override // vd.l
    public final g0 j(z zVar) {
        File file = zVar.toFile();
        Logger logger = w.f35454a;
        return new y(new FileOutputStream(file, false), new j0());
    }

    @Override // vd.l
    public final i0 k(z zVar) {
        File file = zVar.toFile();
        Logger logger = w.f35454a;
        return new r(new FileInputStream(file), j0.NONE);
    }

    public String toString() {
        return "JvmSystemFileSystem";
    }
}
