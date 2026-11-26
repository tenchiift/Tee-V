package a3;

import android.os.StatFs;
import java.io.Closeable;
import java.io.File;
import uc.j;
import vd.l;
import vd.t;
import vd.z;
import zc.r0;

/* JADX INFO: loaded from: classes.dex */
public interface a {

    /* JADX INFO: renamed from: a3.a$a, reason: collision with other inner class name */
    public static final class C0003a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public z f278a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final t f279b = l.f35440a;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public double f280c = 0.02d;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final long f281d = 10485760;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public final long f282e = 262144000;

        /* JADX INFO: renamed from: f, reason: collision with root package name */
        public final gd.b f283f = r0.f37555b;

        public final g a() {
            long jR;
            z zVar = this.f278a;
            if (zVar == null) {
                throw new IllegalStateException("directory == null");
            }
            if (this.f280c > 0.0d) {
                try {
                    File file = zVar.toFile();
                    file.mkdir();
                    StatFs statFs = new StatFs(file.getAbsolutePath());
                    jR = j.r((long) (this.f280c * statFs.getBlockCountLong() * statFs.getBlockSizeLong()), this.f281d, this.f282e);
                } catch (Exception unused) {
                    jR = this.f281d;
                }
            } else {
                jR = 0;
            }
            return new g(jR, this.f279b, zVar, this.f283f);
        }
    }

    public interface b extends Closeable {
        g.a H();

        z getData();

        z n();
    }

    g.a a(String str);

    g.b b(String str);

    void clear();

    l getFileSystem();
}
