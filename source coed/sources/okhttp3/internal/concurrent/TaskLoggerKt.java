package okhttp3.internal.concurrent;

import a0.g;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.logging.Level;
import pc.a;

/* JADX INFO: loaded from: classes3.dex */
public final class TaskLoggerKt {
    public static final String formatDuration(long j) {
        String strD;
        if (j <= -999500000) {
            strD = g.d(new StringBuilder(), (j - ((long) 500000000)) / ((long) 1000000000), " s ");
        } else if (j <= -999500) {
            strD = g.d(new StringBuilder(), (j - ((long) 500000)) / ((long) aw.fU), " ms");
        } else if (j <= 0) {
            strD = g.d(new StringBuilder(), (j - ((long) 500)) / ((long) 1000), " µs");
        } else if (j < 999500) {
            strD = g.d(new StringBuilder(), (j + ((long) 500)) / ((long) 1000), " µs");
        } else {
            strD = j < 999500000 ? g.d(new StringBuilder(), (j + ((long) 500000)) / ((long) aw.fU), " ms") : g.d(new StringBuilder(), (j + ((long) 500000000)) / ((long) 1000000000), " s ");
        }
        return String.format("%6s", Arrays.copyOf(new Object[]{strD}, 1));
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static final void log(Task task, TaskQueue taskQueue, String str) {
        TaskRunner.Companion.getLogger().fine(taskQueue.getName$okhttp() + ' ' + String.format("%-22s", Arrays.copyOf(new Object[]{str}, 1)) + ": " + task.getName());
    }

    public static final <T> T logElapsed(Task task, TaskQueue taskQueue, a<? extends T> aVar) {
        long jNanoTime;
        boolean zIsLoggable = TaskRunner.Companion.getLogger().isLoggable(Level.FINE);
        if (zIsLoggable) {
            jNanoTime = taskQueue.getTaskRunner$okhttp().getBackend().nanoTime();
            log(task, taskQueue, "starting");
        } else {
            jNanoTime = -1;
        }
        try {
            T t10 = (T) aVar.invoke();
            if (zIsLoggable) {
                long jNanoTime2 = taskQueue.getTaskRunner$okhttp().getBackend().nanoTime() - jNanoTime;
                StringBuilder sb2 = new StringBuilder("finished run in ");
            }
            return t10;
        } finally {
            if (zIsLoggable) {
                log(task, taskQueue, "failed a run in " + formatDuration(taskQueue.getTaskRunner$okhttp().getBackend().nanoTime() - jNanoTime));
            }
        }
    }

    public static final void taskLog(Task task, TaskQueue taskQueue, a<String> aVar) {
        if (TaskRunner.Companion.getLogger().isLoggable(Level.FINE)) {
            log(task, taskQueue, (String) aVar.invoke());
        }
    }
}
