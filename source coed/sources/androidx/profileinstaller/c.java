package androidx.profileinstaller;

import android.content.Context;
import android.content.pm.ApplicationInfo;
import android.content.pm.PackageInfo;
import android.content.pm.PackageManager;
import android.content.res.AssetManager;
import android.os.Build;
import android.util.Log;
import java.io.ByteArrayInputStream;
import java.io.ByteArrayOutputStream;
import java.io.DataInputStream;
import java.io.DataOutputStream;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.nio.channels.FileChannel;
import java.nio.channels.FileLock;
import java.util.Arrays;
import java.util.concurrent.Executor;
import t1.g;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final a f3661a = new a();

    public class a implements InterfaceC0036c {
        @Override // androidx.profileinstaller.c.InterfaceC0036c
        public final void a(int i10, Object obj) {
        }
    }

    public class b implements InterfaceC0036c {
        @Override // androidx.profileinstaller.c.InterfaceC0036c
        public final void a(int i10, Object obj) {
            String str;
            switch (i10) {
                case 1:
                    str = "RESULT_INSTALL_SUCCESS";
                    break;
                case 2:
                    str = "RESULT_ALREADY_INSTALLED";
                    break;
                case 3:
                    str = "RESULT_UNSUPPORTED_ART_VERSION";
                    break;
                case 4:
                    str = "RESULT_NOT_WRITABLE";
                    break;
                case 5:
                    str = "RESULT_DESIRED_FORMAT_UNSUPPORTED";
                    break;
                case 6:
                    str = "RESULT_BASELINE_PROFILE_NOT_FOUND";
                    break;
                case 7:
                    str = "RESULT_IO_EXCEPTION";
                    break;
                case 8:
                    str = "RESULT_PARSE_EXCEPTION";
                    break;
                case 9:
                default:
                    str = "";
                    break;
                case 10:
                    str = "RESULT_INSTALL_SKIP_FILE_SUCCESS";
                    break;
                case 11:
                    str = "RESULT_DELETE_SKIP_FILE_SUCCESS";
                    break;
            }
            if (i10 == 6 || i10 == 7 || i10 == 8) {
                Log.e("ProfileInstaller", str, (Throwable) obj);
            }
        }
    }

    /* JADX INFO: renamed from: androidx.profileinstaller.c$c, reason: collision with other inner class name */
    public interface InterfaceC0036c {
        void a(int i10, Object obj);
    }

    public static void a(PackageInfo packageInfo, File file) {
        try {
            DataOutputStream dataOutputStream = new DataOutputStream(new FileOutputStream(new File(file, "profileinstaller_profileWrittenFor_lastUpdateTime.dat")));
            try {
                dataOutputStream.writeLong(packageInfo.lastUpdateTime);
                dataOutputStream.close();
            } catch (Throwable th2) {
                try {
                    dataOutputStream.close();
                } catch (Throwable th3) {
                    th2.addSuppressed(th3);
                }
                throw th2;
            }
        } catch (IOException unused) {
        }
    }

    /* JADX WARN: Code duplicated, block: B:110:0x016d A[Catch: all -> 0x016a, TRY_ENTER, TryCatch #4 {all -> 0x016a, blocks: (B:97:0x0148, B:99:0x0154, B:110:0x016d, B:111:0x0172), top: B:263:0x0148 }] */
    /* JADX WARN: Code duplicated, block: B:117:0x017c A[DONT_INVERT] */
    /* JADX WARN: Code duplicated, block: B:118:0x017e A[Catch: IllegalStateException -> 0x0163, IOException -> 0x0165, FileNotFoundException -> 0x0168, TRY_LEAVE, TryCatch #33 {FileNotFoundException -> 0x0168, IOException -> 0x0165, IllegalStateException -> 0x0163, blocks: (B:95:0x0140, B:100:0x015e, B:118:0x017e, B:116:0x017b, B:115:0x0178), top: B:301:0x0140 }] */
    /* JADX WARN: Code duplicated, block: B:125:0x0194  */
    /* JADX WARN: Code duplicated, block: B:135:0x01b7 A[Catch: all -> 0x01c6, TRY_LEAVE, TryCatch #22 {all -> 0x01c6, blocks: (B:133:0x01ab, B:135:0x01b7, B:144:0x01c9), top: B:280:0x01ab }] */
    /* JADX WARN: Code duplicated, block: B:144:0x01c9 A[Catch: all -> 0x01c6, TRY_ENTER, TRY_LEAVE, TryCatch #22 {all -> 0x01c6, blocks: (B:133:0x01ab, B:135:0x01b7, B:144:0x01c9), top: B:280:0x01ab }] */
    /* JADX WARN: Code duplicated, block: B:155:0x01e6  */
    /* JADX WARN: Code duplicated, block: B:159:0x01f0  */
    /* JADX WARN: Code duplicated, block: B:160:0x01f4  */
    /* JADX WARN: Code duplicated, block: B:169:0x0214 A[Catch: all -> 0x0253, TryCatch #31 {all -> 0x0253, blocks: (B:167:0x020e, B:169:0x0214, B:170:0x0218, B:172:0x021e), top: B:288:0x020e }] */
    /* JADX WARN: Code duplicated, block: B:172:0x021e A[Catch: all -> 0x0253, TRY_LEAVE, TryCatch #31 {all -> 0x0253, blocks: (B:167:0x020e, B:169:0x0214, B:170:0x0218, B:172:0x021e), top: B:288:0x020e }] */
    /* JADX WARN: Code duplicated, block: B:238:0x02a4  */
    /* JADX WARN: Code duplicated, block: B:242:0x02ae  */
    /* JADX WARN: Code duplicated, block: B:249:0x02be  */
    /* JADX WARN: Code duplicated, block: B:263:0x0148 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:288:0x020e A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:297:0x01f8 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:299:0x01a6 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:300:0x00e1 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:302:0x0223 A[EDGE_INSN: B:302:0x0223->B:174:0x0223 BREAK  A[LOOP:0: B:170:0x0218->B:303:?], SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:38:0x00b7  */
    /* JADX WARN: Code duplicated, block: B:56:0x00eb A[Catch: all -> 0x00fe, IllegalStateException -> 0x0101, IOException -> 0x0103, TRY_LEAVE, TryCatch #35 {IOException -> 0x0103, IllegalStateException -> 0x0101, blocks: (B:54:0x00e1, B:56:0x00eb, B:67:0x0105, B:68:0x010a), top: B:300:0x00e1, outer: #18 }] */
    /* JADX WARN: Code duplicated, block: B:67:0x0105 A[Catch: all -> 0x00fe, IllegalStateException -> 0x0101, IOException -> 0x0103, TRY_ENTER, TryCatch #35 {IOException -> 0x0103, IllegalStateException -> 0x0101, blocks: (B:54:0x00e1, B:56:0x00eb, B:67:0x0105, B:68:0x010a), top: B:300:0x00e1, outer: #18 }] */
    /* JADX WARN: Code duplicated, block: B:99:0x0154 A[Catch: all -> 0x016a, TRY_LEAVE, TryCatch #4 {all -> 0x016a, blocks: (B:97:0x0148, B:99:0x0154, B:110:0x016d, B:111:0x0172), top: B:263:0x0148 }] */
    public static void b(Context context, Executor executor, InterfaceC0036c interfaceC0036c, boolean z10) throws IOException {
        FileInputStream fileInputStreamA;
        byte[] bArr;
        t1.b[] bVarArrG;
        t1.b[] bVarArr;
        InterfaceC0036c interfaceC0036c2;
        t1.b[] bVarArr2;
        byte[] bArr2;
        byte[] bArr3;
        boolean z11;
        ByteArrayInputStream byteArrayInputStream;
        Throwable th2;
        FileOutputStream fileOutputStream;
        Throwable th3;
        FileChannel channel;
        FileLock fileLockTryLock;
        byte[] bArr4;
        int i10;
        boolean z12;
        ByteArrayOutputStream byteArrayOutputStream;
        int i11;
        androidx.profileinstaller.b bVar;
        FileInputStream fileInputStreamA2;
        boolean z13;
        boolean z14;
        Context applicationContext = context.getApplicationContext();
        String packageName = applicationContext.getPackageName();
        ApplicationInfo applicationInfo = applicationContext.getApplicationInfo();
        AssetManager assets = applicationContext.getAssets();
        String name = new File(applicationInfo.sourceDir).getName();
        try {
            PackageInfo packageInfo = context.getPackageManager().getPackageInfo(packageName, 0);
            File filesDir = context.getFilesDir();
            if (!z10) {
                File file = new File(filesDir, "profileinstaller_profileWrittenFor_lastUpdateTime.dat");
                if (file.exists()) {
                    try {
                        DataInputStream dataInputStream = new DataInputStream(new FileInputStream(file));
                        try {
                            long j = dataInputStream.readLong();
                            dataInputStream.close();
                            z14 = j == packageInfo.lastUpdateTime;
                            if (z14) {
                                interfaceC0036c.a(2, null);
                            }
                        } catch (Throwable th4) {
                            try {
                                dataInputStream.close();
                                throw th4;
                            } catch (Throwable th5) {
                                th4.addSuppressed(th5);
                                throw th4;
                            }
                        }
                    } catch (IOException unused) {
                        z14 = false;
                    }
                } else {
                    z14 = false;
                }
                if (z14) {
                    context.getPackageName();
                    d.c(context, false);
                    return;
                }
            }
            context.getPackageName();
            File file2 = new File(new File("/data/misc/profiles/cur/0", packageName), "primary.prof");
            androidx.profileinstaller.b bVar2 = new androidx.profileinstaller.b(assets, executor, interfaceC0036c, name, file2);
            byte[] bArr5 = bVar2.f3655c;
            if (bArr5 != null) {
                if (!file2.exists()) {
                    try {
                        if (file2.createNewFile()) {
                            bVar2.f3658f = true;
                            fileInputStreamA = bVar2.a(assets, "dexopt/baseline.prof");
                            bArr = g.f34035a;
                            if (fileInputStreamA != null) {
                                if (Arrays.equals(bArr, t1.c.b(fileInputStreamA, 4))) {
                                    throw new IllegalStateException("Invalid magic");
                                }
                                bVarArrG = g.g(fileInputStreamA, t1.c.b(fileInputStreamA, 4), bVar2.f3657e);
                                fileInputStreamA.close();
                                bVar2.f3659g = bVarArrG;
                            }
                            bVarArr = bVar2.f3659g;
                            if (bVarArr != null) {
                                fileInputStreamA2 = bVar2.a(assets, "dexopt/baseline.profm");
                                if (fileInputStreamA2 == null) {
                                    if (fileInputStreamA2 != null) {
                                        fileInputStreamA2.close();
                                    }
                                    bVar = null;
                                } else {
                                    if (Arrays.equals(g.f34036b, t1.c.b(fileInputStreamA2, 4))) {
                                        throw new IllegalStateException("Invalid magic");
                                    }
                                    bVar2.f3659g = g.d(fileInputStreamA2, t1.c.b(fileInputStreamA2, 4), bArr5, bVarArr);
                                    fileInputStreamA2.close();
                                    bVar = bVar2;
                                }
                                if (bVar != null) {
                                    bVar2 = bVar;
                                }
                            }
                            interfaceC0036c2 = bVar2.f3654b;
                            bVarArr2 = bVar2.f3659g;
                            bArr2 = bVar2.f3655c;
                            if (bVarArr2 != null) {
                                if (bVar2.f3658f) {
                                    throw new IllegalStateException("This device doesn't support aot. Did you call deviceSupportsAotProfile()?");
                                }
                                byteArrayOutputStream = new ByteArrayOutputStream();
                                byteArrayOutputStream.write(bArr);
                                byteArrayOutputStream.write(bArr2);
                                if (g.i(byteArrayOutputStream, bArr2, bVarArr2)) {
                                    bVar2.f3660h = byteArrayOutputStream.toByteArray();
                                    byteArrayOutputStream.close();
                                    bVar2.f3659g = null;
                                } else {
                                    interfaceC0036c2.a(5, null);
                                    bVar2.f3659g = null;
                                    byteArrayOutputStream.close();
                                }
                            }
                            bArr3 = bVar2.f3660h;
                            if (bArr3 != null) {
                                if (bVar2.f3658f) {
                                    throw new IllegalStateException("This device doesn't support aot. Did you call deviceSupportsAotProfile()?");
                                }
                                byteArrayInputStream = new ByteArrayInputStream(bArr3);
                                fileOutputStream = new FileOutputStream(bVar2.f3656d);
                                channel = fileOutputStream.getChannel();
                                fileLockTryLock = channel.tryLock();
                                if (fileLockTryLock != null) {
                                    if (fileLockTryLock.isValid()) {
                                        bArr4 = new byte[512];
                                        while (true) {
                                            i10 = byteArrayInputStream.read(bArr4);
                                            if (i10 > 0) {
                                                break;
                                                break;
                                            }
                                            fileOutputStream.write(bArr4, 0, i10);
                                        }
                                        bVar2.b(1, null);
                                        fileLockTryLock.close();
                                        channel.close();
                                        fileOutputStream.close();
                                        byteArrayInputStream.close();
                                        bVar2.f3660h = null;
                                        bVar2.f3659g = null;
                                        z11 = true;
                                    }
                                }
                                throw new IOException("Unable to acquire a lock on the underlying file channel.");
                            }
                            z11 = false;
                            if (z11) {
                                a(packageInfo, filesDir);
                            }
                            z12 = z11;
                        } else {
                            bVar2.b(4, null);
                        }
                    } catch (IOException unused2) {
                        bVar2.b(4, null);
                    }
                } else if (file2.canWrite()) {
                    bVar2.f3658f = true;
                    try {
                        fileInputStreamA = bVar2.a(assets, "dexopt/baseline.prof");
                    } catch (FileNotFoundException e10) {
                        interfaceC0036c.a(6, e10);
                        fileInputStreamA = null;
                    } catch (IOException e11) {
                        interfaceC0036c.a(7, e11);
                        fileInputStreamA = null;
                    }
                    bArr = g.f34035a;
                    try {
                        if (fileInputStreamA != null) {
                            try {
                                if (Arrays.equals(bArr, t1.c.b(fileInputStreamA, 4))) {
                                    throw new IllegalStateException("Invalid magic");
                                }
                                bVarArrG = g.g(fileInputStreamA, t1.c.b(fileInputStreamA, 4), bVar2.f3657e);
                                try {
                                    fileInputStreamA.close();
                                } catch (IOException e12) {
                                    interfaceC0036c.a(7, e12);
                                }
                                bVar2.f3659g = bVarArrG;
                            } catch (IOException e13) {
                                interfaceC0036c.a(7, e13);
                                try {
                                    fileInputStreamA.close();
                                } catch (IOException e14) {
                                    interfaceC0036c.a(7, e14);
                                }
                                bVarArrG = null;
                            } catch (IllegalStateException e15) {
                                interfaceC0036c.a(8, e15);
                                fileInputStreamA.close();
                                bVarArrG = null;
                            }
                        }
                        bVarArr = bVar2.f3659g;
                        if (bVarArr != null && (i11 = Build.VERSION.SDK_INT) >= 24 && (i11 >= 31 || i11 == 24 || i11 == 25)) {
                            try {
                                fileInputStreamA2 = bVar2.a(assets, "dexopt/baseline.profm");
                                if (fileInputStreamA2 == null) {
                                    try {
                                        if (Arrays.equals(g.f34036b, t1.c.b(fileInputStreamA2, 4))) {
                                            throw new IllegalStateException("Invalid magic");
                                        }
                                        bVar2.f3659g = g.d(fileInputStreamA2, t1.c.b(fileInputStreamA2, 4), bArr5, bVarArr);
                                        fileInputStreamA2.close();
                                        bVar = bVar2;
                                    } catch (Throwable th6) {
                                        try {
                                            fileInputStreamA2.close();
                                            throw th6;
                                        } catch (Throwable th7) {
                                            th6.addSuppressed(th7);
                                            throw th6;
                                        }
                                    }
                                } else {
                                    if (fileInputStreamA2 != null) {
                                        fileInputStreamA2.close();
                                    }
                                    bVar = null;
                                }
                            } catch (FileNotFoundException e16) {
                                interfaceC0036c.a(9, e16);
                            } catch (IOException e17) {
                                interfaceC0036c.a(7, e17);
                            } catch (IllegalStateException e18) {
                                bVar2.f3659g = null;
                                interfaceC0036c.a(8, e18);
                            }
                            if (bVar != null) {
                                bVar2 = bVar;
                            }
                        }
                        interfaceC0036c2 = bVar2.f3654b;
                        bVarArr2 = bVar2.f3659g;
                        bArr2 = bVar2.f3655c;
                        if (bVarArr2 != null && bArr2 != null) {
                            if (bVar2.f3658f) {
                                throw new IllegalStateException("This device doesn't support aot. Did you call deviceSupportsAotProfile()?");
                            }
                            try {
                                byteArrayOutputStream = new ByteArrayOutputStream();
                                try {
                                    byteArrayOutputStream.write(bArr);
                                    byteArrayOutputStream.write(bArr2);
                                    if (g.i(byteArrayOutputStream, bArr2, bVarArr2)) {
                                        interfaceC0036c2.a(5, null);
                                        bVar2.f3659g = null;
                                        byteArrayOutputStream.close();
                                    } else {
                                        bVar2.f3660h = byteArrayOutputStream.toByteArray();
                                        byteArrayOutputStream.close();
                                        bVar2.f3659g = null;
                                    }
                                } catch (Throwable th8) {
                                    try {
                                        byteArrayOutputStream.close();
                                        throw th8;
                                    } catch (Throwable th9) {
                                        th8.addSuppressed(th9);
                                        throw th8;
                                    }
                                }
                            } catch (IOException e19) {
                                interfaceC0036c2.a(7, e19);
                            } catch (IllegalStateException e20) {
                                interfaceC0036c2.a(8, e20);
                            }
                        }
                        bArr3 = bVar2.f3660h;
                        if (bArr3 != null) {
                            z11 = false;
                        } else {
                            try {
                                if (bVar2.f3658f) {
                                    throw new IllegalStateException("This device doesn't support aot. Did you call deviceSupportsAotProfile()?");
                                }
                                try {
                                    try {
                                        byteArrayInputStream = new ByteArrayInputStream(bArr3);
                                        try {
                                            try {
                                                fileOutputStream = new FileOutputStream(bVar2.f3656d);
                                                try {
                                                    try {
                                                        channel = fileOutputStream.getChannel();
                                                        try {
                                                            fileLockTryLock = channel.tryLock();
                                                            try {
                                                                try {
                                                                    if (fileLockTryLock != null) {
                                                                        try {
                                                                            if (fileLockTryLock.isValid()) {
                                                                                bArr4 = new byte[512];
                                                                                while (true) {
                                                                                    i10 = byteArrayInputStream.read(bArr4);
                                                                                    if (i10 > 0) {
                                                                                        break;
                                                                                    } else {
                                                                                        fileOutputStream.write(bArr4, 0, i10);
                                                                                    }
                                                                                }
                                                                                bVar2.b(1, null);
                                                                                fileLockTryLock.close();
                                                                                channel.close();
                                                                                fileOutputStream.close();
                                                                                byteArrayInputStream.close();
                                                                                bVar2.f3660h = null;
                                                                                bVar2.f3659g = null;
                                                                                z11 = true;
                                                                            }
                                                                        } catch (Throwable th10) {
                                                                            th = th10;
                                                                            Throwable th11 = th;
                                                                            if (fileLockTryLock == null) {
                                                                                throw th11;
                                                                            }
                                                                            try {
                                                                                fileLockTryLock.close();
                                                                                throw th11;
                                                                            } catch (Throwable th12) {
                                                                                th11.addSuppressed(th12);
                                                                                throw th11;
                                                                            }
                                                                        }
                                                                    }
                                                                    throw new IOException("Unable to acquire a lock on the underlying file channel.");
                                                                } catch (Throwable th13) {
                                                                    th = th13;
                                                                    Throwable th14 = th;
                                                                    if (channel == null) {
                                                                        throw th14;
                                                                    }
                                                                    try {
                                                                        channel.close();
                                                                        throw th14;
                                                                    } catch (Throwable th15) {
                                                                        th14.addSuppressed(th15);
                                                                        throw th14;
                                                                    }
                                                                }
                                                            } catch (Throwable th16) {
                                                                th = th16;
                                                            }
                                                        } catch (Throwable th17) {
                                                            th = th17;
                                                        }
                                                    } catch (Throwable th18) {
                                                        th = th18;
                                                        th3 = th;
                                                        try {
                                                            fileOutputStream.close();
                                                            throw th3;
                                                        } catch (Throwable th19) {
                                                            th3.addSuppressed(th19);
                                                            throw th3;
                                                        }
                                                    }
                                                } catch (Throwable th20) {
                                                    th = th20;
                                                    th3 = th;
                                                    fileOutputStream.close();
                                                    throw th3;
                                                }
                                            } catch (Throwable th21) {
                                                th = th21;
                                                th2 = th;
                                                try {
                                                    byteArrayInputStream.close();
                                                    throw th2;
                                                } catch (Throwable th22) {
                                                    th2.addSuppressed(th22);
                                                    throw th2;
                                                }
                                            }
                                        } catch (Throwable th23) {
                                            th = th23;
                                            th2 = th;
                                            byteArrayInputStream.close();
                                            throw th2;
                                        }
                                    } catch (FileNotFoundException e21) {
                                        e = e21;
                                        bVar2.b(6, e);
                                        bVar2.f3660h = null;
                                        bVar2.f3659g = null;
                                        z11 = false;
                                    } catch (IOException e22) {
                                        e = e22;
                                        bVar2.b(7, e);
                                        bVar2.f3660h = null;
                                        bVar2.f3659g = null;
                                        z11 = false;
                                    }
                                } catch (FileNotFoundException e23) {
                                    e = e23;
                                    bVar2.b(6, e);
                                    bVar2.f3660h = null;
                                    bVar2.f3659g = null;
                                    z11 = false;
                                } catch (IOException e24) {
                                    e = e24;
                                    bVar2.b(7, e);
                                    bVar2.f3660h = null;
                                    bVar2.f3659g = null;
                                    z11 = false;
                                }
                            } catch (Throwable th24) {
                                bVar2.f3660h = null;
                                bVar2.f3659g = null;
                                throw th24;
                            }
                        }
                        if (z11) {
                            a(packageInfo, filesDir);
                        }
                        z12 = z11;
                    } catch (Throwable th25) {
                        try {
                            fileInputStreamA.close();
                            throw th25;
                        } catch (IOException e25) {
                            interfaceC0036c.a(7, e25);
                            throw th25;
                        }
                    }
                } else {
                    bVar2.b(4, null);
                }
                if (z12 || !z10) {
                    z13 = false;
                } else {
                    z13 = true;
                }
                d.c(context, z13);
            }
            bVar2.b(3, Integer.valueOf(Build.VERSION.SDK_INT));
            z12 = false;
            if (z12) {
                z13 = false;
            } else {
                z13 = false;
            }
            d.c(context, z13);
        } catch (PackageManager.NameNotFoundException e26) {
            interfaceC0036c.a(7, e26);
            d.c(context, false);
        }
    }
}
