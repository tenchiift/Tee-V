package ru.ok.tracer.heap.dumps;

import android.content.Context;
import com.applovin.impl.sdk.z;
import java.util.Collections;
import java.util.List;
import nf.d;
import rf.a;
import ru.ok.tracer.TracerInitializer;
import tf.h;

/* JADX INFO: loaded from: classes.dex */
public final class HeapDumpInitializer implements a {
    @Override // rf.a
    public final Object create(Context context) {
        h.a(new z(context, 2));
        return d.f29007a;
    }

    @Override // rf.a
    public final List<Class<? extends a<?>>> dependencies() {
        return Collections.singletonList(TracerInitializer.class);
    }
}
