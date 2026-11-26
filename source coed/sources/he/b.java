package he;

import com.ctc.wstx.shaded.msv_core.datatype.xsd.Comparator;
import java.io.IOException;
import java.io.InputStreamReader;
import java.io.LineNumberReader;
import java.net.InetAddress;
import java.nio.charset.StandardCharsets;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.logging.Level;
import zc.g0;

/* JADX INFO: loaded from: classes.dex */
public final class b extends a {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final b f24000d = new b();

    public b() {
        super(b.class.getSimpleName(), Comparator.UNDECIDABLE);
    }

    public static HashSet a(LineNumberReader lineNumberReader) throws IOException {
        String hostAddress;
        HashSet hashSet = new HashSet(6);
        while (true) {
            String line = lineNumberReader.readLine();
            if (line == null) {
                return hashSet;
            }
            int iIndexOf = line.indexOf("]: [");
            if (iIndexOf != -1) {
                String strSubstring = line.substring(1, iIndexOf);
                int i10 = iIndexOf + 4;
                int length = line.length() - 1;
                if (length < i10) {
                    a.f23997c.warning("Malformed property detected: \"" + line + "\"");
                } else {
                    String strSubstring2 = line.substring(i10, length);
                    if (!strSubstring2.isEmpty() && (strSubstring.endsWith(".dns") || strSubstring.endsWith(".dns1") || strSubstring.endsWith(".dns2") || strSubstring.endsWith(".dns3") || strSubstring.endsWith(".dns4"))) {
                        InetAddress byName = InetAddress.getByName(strSubstring2);
                        if (byName != null && (hostAddress = byName.getHostAddress()) != null && hostAddress.length() != 0) {
                            hashSet.add(hostAddress);
                        }
                    }
                }
            }
        }
    }

    @Override // he.d
    public final List<String> c0() {
        try {
            HashSet hashSetA = a(new LineNumberReader(new InputStreamReader(Runtime.getRuntime().exec("getprop").getInputStream(), StandardCharsets.UTF_8)));
            if (hashSetA.size() <= 0) {
                return null;
            }
            ArrayList arrayList = new ArrayList(hashSetA.size());
            arrayList.addAll(hashSetA);
            return arrayList;
        } catch (IOException e10) {
            a.f23997c.log(Level.WARNING, "Exception in findDNSByExec", (Throwable) e10);
            return null;
        }
    }

    @Override // he.d
    public final boolean d0() {
        return g0.c();
    }
}
