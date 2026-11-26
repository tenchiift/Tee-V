package ru.ok.tracer.utils;

import android.content.Context;
import java.util.Collections;
import java.util.List;
import rf.a;
import tf.c;
import ze.d;

/* JADX INFO: loaded from: classes.dex */
public final class LoggerInitializer implements a {
    /* JADX WARN: Multi-variable type inference failed */
    @Override // rf.a
    public final Object create(Context context) {
        c cVar = c.f34435a;
        try {
            if (context instanceof d) {
                ((d) context).a();
                c cVar2 = c.f34435a;
            }
        } catch (Exception unused) {
            c cVar3 = c.f34435a;
        }
        return c.f34435a;
    }

    @Override // rf.a
    public final List<Class<? extends a<?>>> dependencies() {
        return Collections.EMPTY_LIST;
    }
}
