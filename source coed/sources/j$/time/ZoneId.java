package j$.time;

import com.huawei.openalliance.ad.ppskit.constant.aw;
import j$.util.Objects;
import java.io.DataOutput;
import java.io.InvalidObjectException;
import java.io.ObjectInputStream;
import java.io.Serializable;
import java.util.Collections;
import java.util.HashMap;
import java.util.Map;

/* JADX INFO: loaded from: classes2.dex */
public abstract class ZoneId implements Serializable {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final Map f24602a;
    private static final long serialVersionUID = 8352817235686L;

    static {
        Map.Entry[] entryArr = {j$.com.android.tools.r8.a.x("ACT", "Australia/Darwin"), j$.com.android.tools.r8.a.x("AET", "Australia/Sydney"), j$.com.android.tools.r8.a.x("AGT", "America/Argentina/Buenos_Aires"), j$.com.android.tools.r8.a.x("ART", "Africa/Cairo"), j$.com.android.tools.r8.a.x("AST", "America/Anchorage"), j$.com.android.tools.r8.a.x("BET", "America/Sao_Paulo"), j$.com.android.tools.r8.a.x("BST", "Asia/Dhaka"), j$.com.android.tools.r8.a.x("CAT", "Africa/Harare"), j$.com.android.tools.r8.a.x("CNT", "America/St_Johns"), j$.com.android.tools.r8.a.x("CST", "America/Chicago"), j$.com.android.tools.r8.a.x("CTT", "Asia/Shanghai"), j$.com.android.tools.r8.a.x("EAT", "Africa/Addis_Ababa"), j$.com.android.tools.r8.a.x("ECT", "Europe/Paris"), j$.com.android.tools.r8.a.x("IET", "America/Indiana/Indianapolis"), j$.com.android.tools.r8.a.x("IST", "Asia/Kolkata"), j$.com.android.tools.r8.a.x("JST", "Asia/Tokyo"), j$.com.android.tools.r8.a.x("MIT", "Pacific/Apia"), j$.com.android.tools.r8.a.x("NET", "Asia/Yerevan"), j$.com.android.tools.r8.a.x("NST", "Pacific/Auckland"), j$.com.android.tools.r8.a.x("PLT", "Asia/Karachi"), j$.com.android.tools.r8.a.x("PNT", "America/Phoenix"), j$.com.android.tools.r8.a.x("PRT", "America/Puerto_Rico"), j$.com.android.tools.r8.a.x("PST", "America/Los_Angeles"), j$.com.android.tools.r8.a.x("SST", "Pacific/Guadalcanal"), j$.com.android.tools.r8.a.x("VST", "Asia/Ho_Chi_Minh"), j$.com.android.tools.r8.a.x("EST", "-05:00"), j$.com.android.tools.r8.a.x("MST", "-07:00"), j$.com.android.tools.r8.a.x("HST", "-10:00")};
        HashMap map = new HashMap(28);
        for (int i10 = 0; i10 < 28; i10++) {
            Map.Entry entry = entryArr[i10];
            Object objRequireNonNull = Objects.requireNonNull(entry.getKey());
            if (map.put(objRequireNonNull, Objects.requireNonNull(entry.getValue())) != null) {
                throw new IllegalArgumentException("duplicate key: " + objRequireNonNull);
            }
        }
        f24602a = Collections.unmodifiableMap(map);
    }

    public ZoneId() {
        if (getClass() != x.class && getClass() != y.class) {
            throw new AssertionError("Invalid subclass");
        }
    }

    public static ZoneId D(String str, boolean z10) {
        Objects.requireNonNull(str, "zoneId");
        if (str.length() <= 1 || str.startsWith("+") || str.startsWith(aw.ky)) {
            return x.H(str);
        }
        if (str.startsWith("UTC") || str.startsWith("GMT")) {
            return F(str, 3, z10);
        }
        return str.startsWith("UT") ? F(str, 2, z10) : y.H(str, z10);
    }

    public static ZoneId E(String str, x xVar) {
        Objects.requireNonNull(str, "prefix");
        Objects.requireNonNull(xVar, "offset");
        if (str.isEmpty()) {
            return xVar;
        }
        if (!str.equals("GMT") && !str.equals("UTC") && !str.equals("UT")) {
            throw new IllegalArgumentException("prefix should be GMT, UTC or UT, is: ".concat(str));
        }
        if (xVar.f24804b != 0) {
            str = str.concat(xVar.f24805c);
        }
        return new y(str, xVar.C());
    }

    public static ZoneId F(String str, int i10, boolean z10) {
        String strSubstring = str.substring(0, i10);
        if (str.length() == i10) {
            return E(strSubstring, x.f24801f);
        }
        if (str.charAt(i10) != '+' && str.charAt(i10) != '-') {
            return y.H(str, z10);
        }
        try {
            x xVarH = x.H(str.substring(i10));
            return xVarH == x.f24801f ? E(strSubstring, xVarH) : E(strSubstring, xVarH);
        } catch (a e10) {
            throw new a("Invalid ID for offset-based ZoneId: ".concat(str), e10);
        }
    }

    private void readObject(ObjectInputStream objectInputStream) throws InvalidObjectException {
        throw new InvalidObjectException("Deserialization via serialization delegate");
    }

    private Object writeReplace() {
        return new s((byte) 7, this);
    }

    public abstract j$.time.zone.f C();

    public abstract void G(DataOutput dataOutput);

    public boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj instanceof ZoneId) {
            return h().equals(((ZoneId) obj).h());
        }
        return false;
    }

    public abstract String h();

    public int hashCode() {
        return h().hashCode();
    }

    public String toString() {
        return h();
    }
}
