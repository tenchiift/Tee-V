package com.applovin.shadow.okhttp3.internal.concurrent;

import a0.g;
import com.huawei.openalliance.ad.ppskit.constant.aw;
import java.util.Arrays;
import java.util.logging.Level;
import pc.a;

/* JADX INFO: loaded from: classes.dex */
public final class TaskLoggerKt {
    public static final /* synthetic */ void access$log(Task task, TaskQueue taskQueue, String str) {
    }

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

    private static final void log(Task task, TaskQueue taskQueue, String str) {
        TaskRunner.Companion.getLogger().fine(taskQueue.getName$okhttp() + ' ' + String.format("%-22s", Arrays.copyOf(new Object[]{str}, 1)) + ": " + task.getName());
    }

    public static final <T> T logElapsed(Task task, TaskQueue taskQueue, a<? extends T> aVar) {
        boolean zIsLoggable = TaskRunner.Companion.getLogger().isLoggable(Level.FINE);
        long jNanoTime = zIsLoggable ? taskQueue.getTaskRunner$okhttp().getBackend().nanoTime() : -1L;
        try {
            T t10 = (T) aVar.invoke();
            if (zIsLoggable) {
                long jNanoTime2 = taskQueue.getTaskRunner$okhttp().getBackend().nanoTime() - jNanoTime;
                StringBuilder sb2 = new StringBuilder("finished run in ");
            }
            return t10;
        } finally {
            if (zIsLoggable) {
                String str = "failed a run in " + formatDuration(taskQueue.getTaskRunner$okhttp().getBackend().nanoTime() - jNanoTime);
            }
        }
    }

    public static final void taskLog(Task task, TaskQueue taskQueue, a<String> aVar) {
        if (TaskRunner.Companion.getLogger().isLoggable(Level.FINE)) {
        }
    }
}
