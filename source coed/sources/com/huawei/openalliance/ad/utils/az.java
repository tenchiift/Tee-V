package com.huawei.openalliance.ad.utils;

import com.huawei.hms.ads.ex;
import java.util.concurrent.Callable;
import java.util.concurrent.TimeUnit;

/* JADX INFO: loaded from: classes3.dex */
public abstract class az {
    private static final String Code = "az";
    private static final int V = 1;

    public static <RESULT> RESULT Code(Callable<RESULT> callable, long j, RESULT result) {
        return (RESULT) Code(callable, result, j, TimeUnit.MILLISECONDS);
    }

    public static <RESULT> RESULT Code(Callable<RESULT> callable, RESULT result) {
        return (RESULT) Code(callable, result, 1L, TimeUnit.SECONDS);
    }

    private static <RESULT> RESULT Code(Callable<RESULT> callable, RESULT result, long j, TimeUnit timeUnit) {
        if (callable != null) {
            try {
                return (RESULT) g.Code(callable, g.a.SYNC_CALL).get(j, timeUnit);
            } catch (InterruptedException e10) {
                ex.I(Code, "call ".concat(e10.getClass().getSimpleName()));
            } catch (Throwable th2) {
                androidx.appcompat.widget.x.g("call ", Code, th2);
            }
        }
        return result;
    }
}
