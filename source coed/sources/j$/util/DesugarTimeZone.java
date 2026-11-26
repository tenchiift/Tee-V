package j$.util;

import j$.time.ZoneId;
import java.util.TimeZone;

/* JADX INFO: loaded from: classes2.dex */
public class DesugarTimeZone {
    public static TimeZone getTimeZone(String str) {
        return TimeZone.getTimeZone(str);
    }

    public static ZoneId toZoneId(TimeZone timeZone) {
        String id2 = timeZone.getID();
        java.util.Map map = ZoneId.f24602a;
        Objects.requireNonNull(id2, "zoneId");
        Objects.requireNonNull(map, "aliasMap");
        Object objRequireNonNull = (String) map.get(id2);
        if (objRequireNonNull == null) {
            objRequireNonNull = Objects.requireNonNull(id2, "defaultObj");
        }
        return ZoneId.D((String) objRequireNonNull, true);
    }
}
