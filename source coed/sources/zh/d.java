package zh;

import cc.r;
import com.huawei.hms.framework.common.hianalytics.CrashHianalyticsData;
import com.huawei.openalliance.ad.ppskit.constant.fv;
import java.io.PrintWriter;
import java.util.Map;
import org.json.JSONException;
import org.json.JSONObject;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static Thread.UncaughtExceptionHandler f37677a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final a f37678b = new a();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final long f37679c = System.currentTimeMillis();

    public static void a(Throwable th2, Map map, int i10) throws JSONException {
        boolean z10 = (i10 & 2) == 0;
        if ((i10 & 4) != 0) {
            map = null;
        }
        JSONObject jSONObject = new JSONObject();
        jSONObject.put("type", z10 ? CrashHianalyticsData.EVENT_ID_CRASH : fv.f15047q);
        jSONObject.put("stack", b(th2));
        if (map != null && !map.isEmpty()) {
            jSONObject.put("params", new JSONObject(map));
        }
        jSONObject.put("at", System.currentTimeMillis());
        jSONObject.put("after", (System.currentTimeMillis() - f37679c) / ((long) 1000));
        if (z10) {
            try {
                for (Map.Entry<Thread, StackTraceElement[]> entry : Thread.getAllStackTraces().entrySet()) {
                    Thread key = entry.getKey();
                    StackTraceElement[] value = entry.getValue();
                    if (value.length != 0) {
                        StackTraceElement stackTraceElement = value[0];
                        Thread.State state = key.getState();
                        if (state != Thread.State.TIMED_WAITING && (!l.q(stackTraceElement.getClassName(), "Object", false) || !kotlin.jvm.internal.l.a(stackTraceElement.getMethodName(), "wait"))) {
                            if (!l.q(stackTraceElement.getClassName(), "MessageQueue", false) || !kotlin.jvm.internal.l.a(stackTraceElement.getMethodName(), "nativePollOnce")) {
                                if (!l.q(stackTraceElement.getClassName(), "Unsafe", false) || !kotlin.jvm.internal.l.a(stackTraceElement.getMethodName(), "park")) {
                                    if (!kotlin.jvm.internal.l.a(stackTraceElement.getMethodName(), "getThreadStackTrace")) {
                                        String str = "thread-" + key.getName();
                                        c cVar = new c("<!!!>" + state);
                                        cVar.setStackTrace(value);
                                        r rVar = r.f5602a;
                                        jSONObject.put(str, n.d0(b(cVar), "<!!!>"));
                                    }
                                }
                            }
                        }
                    }
                }
            } catch (Throwable unused) {
            }
        }
        jSONObject.toString();
    }

    public static String b(Throwable th2) {
        String string;
        try {
            a aVar = f37678b;
            synchronized (aVar) {
                aVar.f37675a.setLength(0);
                th2.printStackTrace(new PrintWriter(aVar));
                string = aVar.f37675a.toString();
            }
            return string;
        } catch (Throwable unused) {
            return "<?>";
        }
    }
}
