package com.applovin.shadow.okio.internal;

import cc.j;
import com.applovin.shadow.okio.FileSystem;
import com.applovin.shadow.okio.Path;
import java.util.List;
import kotlin.jvm.internal.m;
import pc.a;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceFileSystem$roots$2 extends m implements a<List<? extends j<? extends FileSystem, ? extends Path>>> {
    final /* synthetic */ ResourceFileSystem this$0;

    /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
    public ResourceFileSystem$roots$2(ResourceFileSystem resourceFileSystem) {
        super(0);
        this.this$0 = resourceFileSystem;
    }

    @Override // pc.a
    public final List<j<FileSystem, Path>> invoke() {
        ResourceFileSystem resourceFileSystem = this.this$0;
        return resourceFileSystem.toClasspathRoots(resourceFileSystem.classLoader);
    }
}
