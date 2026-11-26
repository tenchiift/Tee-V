package com.applovin.shadow.okio.internal;

import kotlin.jvm.internal.m;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceFileSystem$toJarRoot$zip$1 extends m implements l<ZipEntry, Boolean> {
    public static final ResourceFileSystem$toJarRoot$zip$1 INSTANCE = new ResourceFileSystem$toJarRoot$zip$1();

    public ResourceFileSystem$toJarRoot$zip$1() {
        super(1);
    }

    @Override // pc.l
    public final Boolean invoke(ZipEntry zipEntry) {
        return Boolean.valueOf(ResourceFileSystem.Companion.keepPath(zipEntry.getCanonicalPath()));
    }
}
