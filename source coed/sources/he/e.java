package he;

import java.io.BufferedReader;
import java.io.File;
import java.io.FileInputStream;
import java.io.IOException;
import java.io.InputStreamReader;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.List;
import java.util.logging.Level;
import java.util.logging.Logger;
import java.util.regex.Matcher;
import java.util.regex.Pattern;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class e extends a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e f24003d = new e();

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final Logger f24004e = Logger.getLogger(e.class.getName());

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final Pattern f24005f = Pattern.compile("^nameserver\\s+(.*)$");

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public static ArrayList f24006g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public static long f24007h;

    public e() {
        super(e.class.getSimpleName(), 2000);
    }

    /* JADX WARN: Code duplicated, block: B:51:0x0092 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r4v0 */
    /* JADX WARN: Type inference failed for: r4v1, types: [java.io.BufferedReader] */
    /* JADX WARN: Type inference failed for: r4v3 */
    /* JADX WARN: Type inference failed for: r7v0, types: [long] */
    @Override // he.d
    public final List<String> c0() throws Throwable {
        BufferedReader bufferedReader;
        ArrayList arrayList;
        Logger logger = f24004e;
        File file = new File("/etc/resolv.conf");
        ?? r10 = 0;
        if (file.exists()) {
            long jLastModified = file.lastModified();
            ?? r11 = f24007h;
            if (jLastModified == r11 && (arrayList = f24006g) != null) {
                return arrayList;
            }
            ArrayList arrayList2 = new ArrayList();
            try {
                try {
                    bufferedReader = new BufferedReader(new InputStreamReader(new FileInputStream(file), StandardCharsets.UTF_8));
                    while (true) {
                        try {
                            String line = bufferedReader.readLine();
                            if (line != null) {
                                Matcher matcher = f24005f.matcher(line);
                                if (matcher.matches()) {
                                    arrayList2.add(matcher.group(1).trim());
                                }
                            } else {
                                try {
                                    break;
                                } catch (IOException e10) {
                                    logger.log(Level.WARNING, "Could not close reader", (Throwable) e10);
                                }
                            }
                        } catch (IOException e11) {
                            e = e11;
                            logger.log(Level.WARNING, "Could not read from /etc/resolv.conf", (Throwable) e);
                            if (bufferedReader != null) {
                                try {
                                    bufferedReader.close();
                                } catch (IOException e12) {
                                    logger.log(Level.WARNING, "Could not close reader", (Throwable) e12);
                                }
                            }
                            return null;
                        }
                    }
                    bufferedReader.close();
                    if (arrayList2.isEmpty()) {
                        logger.fine("Could not find any nameservers in /etc/resolv.conf");
                        return null;
                    }
                    f24006g = arrayList2;
                    f24007h = jLastModified;
                    return arrayList2;
                } catch (Throwable th2) {
                    th = th2;
                    r10 = r11;
                    if (r10 != 0) {
                        try {
                            r10.close();
                        } catch (IOException e13) {
                            logger.log(Level.WARNING, "Could not close reader", (Throwable) e13);
                        }
                    }
                    throw th;
                }
            } catch (IOException e14) {
                e = e14;
                bufferedReader = null;
            } catch (Throwable th3) {
                th = th3;
                if (r10 != 0) {
                    r10.close();
                }
                throw th;
            }
        }
        return null;
    }

    @Override // he.d
    public final boolean d0() {
        if (g0.c()) {
            return false;
        }
        try {
            return new File("/etc/resolv.conf").exists();
        } catch (SecurityException e10) {
            f24004e.log(Level.FINE, "Access to /etc/resolv.conf not possible", (Throwable) e10);
            return false;
        }
    }
}
