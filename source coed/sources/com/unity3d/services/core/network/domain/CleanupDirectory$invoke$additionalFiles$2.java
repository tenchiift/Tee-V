package com.unity3d.services.core.network.domain;

import cc.j;
import dc.s;
import java.io.File;
import java.util.List;
import kotlin.jvm.internal.m;
import pc.p;

/* JADX INFO: loaded from: classes3.dex */
public final class CleanupDirectory$invoke$additionalFiles$2 extends m implements p<j<? extends Long, ? extends List<? extends File>>, File, j<? extends Long, ? extends List<? extends File>>> {
    public static final CleanupDirectory$invoke$additionalFiles$2 INSTANCE = new CleanupDirectory$invoke$additionalFiles$2();

    public CleanupDirectory$invoke$additionalFiles$2() {
        super(2);
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // pc.p
    public final j<Long, List<File>> invoke(j<Long, ? extends List<? extends File>> jVar, File file) {
        return new j(Long.valueOf(((Number) jVar.f5588a).longValue() - file.length()), s.m0((List) jVar.f5589b, file));
    }
}
