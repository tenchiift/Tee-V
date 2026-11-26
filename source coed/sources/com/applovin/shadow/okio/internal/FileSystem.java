package com.applovin.shadow.okio.internal;

import ag.w;
import androidx.appcompat.widget.x;
import cc.l;
import cc.r;
import com.applovin.shadow.okio.BufferedSink;
import com.applovin.shadow.okio.FileMetadata;
import com.applovin.shadow.okio.Okio;
import com.applovin.shadow.okio.Path;
import com.applovin.shadow.okio.Source;
import dc.i;
import gc.d;
import hc.a;
import ic.c;
import ic.e;
import ic.h;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.util.Iterator;
import pc.p;
import wc.j;
import wc.k;

/* JADX INFO: renamed from: com.applovin.shadow.okio.internal.-FileSystem, reason: invalid class name */
/* JADX INFO: loaded from: classes.dex */
public final class FileSystem {

    /* JADX INFO: renamed from: com.applovin.shadow.okio.internal.-FileSystem$collectRecursively$1, reason: invalid class name */
    @e(c = "com.applovin.shadow.okio.internal.-FileSystem", f = "FileSystem.kt", l = {116, 135, 145}, m = "collectRecursively")
    public static final class AnonymousClass1 extends c {
        Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        Object L$4;
        boolean Z$0;
        boolean Z$1;
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return FileSystem.collectRecursively(null, null, null, null, false, false, this);
        }
    }

    /* JADX INFO: renamed from: com.applovin.shadow.okio.internal.-FileSystem$commonListRecursively$1, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.applovin.shadow.okio.internal.-FileSystem$commonListRecursively$1", f = "FileSystem.kt", l = {96}, m = "invokeSuspend")
    public static final class C04121 extends h implements p<j<? super Path>, d<? super r>, Object> {
        final /* synthetic */ Path $dir;
        final /* synthetic */ boolean $followSymlinks;
        final /* synthetic */ com.applovin.shadow.okio.FileSystem $this_commonListRecursively;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        int label;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04121(Path path, com.applovin.shadow.okio.FileSystem fileSystem, boolean z10, d<? super C04121> dVar) {
            super(2, dVar);
            this.$dir = path;
            this.$this_commonListRecursively = fileSystem;
            this.$followSymlinks = z10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            C04121 c04121 = new C04121(this.$dir, this.$this_commonListRecursively, this.$followSymlinks, dVar);
            c04121.L$0 = obj;
            return c04121;
        }

        @Override // pc.p
        public final Object invoke(j<? super Path> jVar, d<? super r> dVar) {
            return ((C04121) create(jVar, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws Throwable {
            j jVar;
            i iVar;
            Iterator<Path> it;
            int i10 = this.label;
            if (i10 == 0) {
                l.a(obj);
                j jVar2 = (j) this.L$0;
                i iVar2 = new i();
                iVar2.addLast(this.$dir);
                jVar = jVar2;
                iVar = iVar2;
                it = this.$this_commonListRecursively.list(this.$dir).iterator();
            } else {
                if (i10 != 1) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                it = (Iterator) this.L$2;
                i iVar3 = (i) this.L$1;
                jVar = (j) this.L$0;
                l.a(obj);
                iVar = iVar3;
            }
            while (it.hasNext()) {
                Path next = it.next();
                com.applovin.shadow.okio.FileSystem fileSystem = this.$this_commonListRecursively;
                boolean z10 = this.$followSymlinks;
                this.L$0 = jVar;
                this.L$1 = iVar;
                this.L$2 = it;
                this.label = 1;
                Object objCollectRecursively = FileSystem.collectRecursively(jVar, fileSystem, iVar, next, z10, false, this);
                a aVar = a.f23978a;
                if (objCollectRecursively == aVar) {
                    return aVar;
                }
            }
            return r.f5602a;
        }
    }

    /* JADX WARN: Code duplicated, block: B:49:0x00ea A[Catch: all -> 0x0127, TRY_LEAVE, TryCatch #2 {all -> 0x0127, blocks: (B:47:0x00e4, B:49:0x00ea, B:46:0x00dc), top: B:74:0x00dc }] */
    /* JADX WARN: Code duplicated, block: B:54:0x011e A[RETURN] */
    /* JADX WARN: Code duplicated, block: B:55:0x011f  */
    /* JADX WARN: Code duplicated, block: B:7:0x0019  */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r10v1 */
    /* JADX WARN: Type inference failed for: r10v13 */
    /* JADX WARN: Type inference failed for: r10v14 */
    /* JADX WARN: Type inference failed for: r10v3 */
    /* JADX WARN: Type inference failed for: r10v4, types: [wc.j] */
    /* JADX WARN: Type inference failed for: r10v5, types: [java.lang.Object] */
    /* JADX WARN: Type inference failed for: r10v8 */
    /* JADX WARN: Type inference failed for: r11v10 */
    /* JADX WARN: Type inference failed for: r11v11 */
    /* JADX WARN: Type inference failed for: r11v14 */
    /* JADX WARN: Type inference failed for: r11v7 */
    /* JADX WARN: Type inference failed for: r15v0, types: [java.lang.Object, wc.j, wc.j<? super com.applovin.shadow.okio.Path>] */
    /* JADX WARN: Type inference failed for: r15v1, types: [wc.j] */
    /* JADX WARN: Unsupported multi-entry loop pattern (BACK_EDGE: B:55:0x011f -> B:20:0x005e). Please report as a decompilation issue!!! */
    /*  JADX ERROR: JadxOverflowException in pass: RegionMakerVisitor
        jadx.core.utils.exceptions.JadxOverflowException: Regions stack size limit reached
        	at jadx.core.utils.ErrorsCounter.addError(ErrorsCounter.java:59)
        	at jadx.core.utils.ErrorsCounter.error(ErrorsCounter.java:31)
        	at jadx.core.dex.attributes.nodes.NotificationAttrNode.addError(NotificationAttrNode.java:19)
        */
    public static final java.lang.Object collectRecursively(wc.j<? super com.applovin.shadow.okio.Path> r15, com.applovin.shadow.okio.FileSystem r16, dc.i<com.applovin.shadow.okio.Path> r17, com.applovin.shadow.okio.Path r18, boolean r19, boolean r20, gc.d<? super cc.r> r21) throws java.lang.Throwable {
        /*
            Method dump skipped, instruction units count: 334
            To view this dump change 'Code comments level' option to 'DEBUG'
        */
        throw new UnsupportedOperationException("Method not decompiled: com.applovin.shadow.okio.internal.FileSystem.collectRecursively(wc.j, com.applovin.shadow.okio.FileSystem, dc.i, com.applovin.shadow.okio.Path, boolean, boolean, gc.d):java.lang.Object");
    }

    public static final void commonCopy(com.applovin.shadow.okio.FileSystem fileSystem, Path path, Path path2) throws IOException {
        Throwable th2;
        Throwable th3;
        Long lValueOf;
        Source source = fileSystem.source(path);
        try {
            BufferedSink bufferedSinkBuffer = Okio.buffer(fileSystem.sink(path2));
            th2 = null;
            try {
                lValueOf = Long.valueOf(bufferedSinkBuffer.writeAll(source));
                if (bufferedSinkBuffer != null) {
                    try {
                        bufferedSinkBuffer.close();
                    } catch (Throwable th4) {
                        th3 = th4;
                    }
                }
                th3 = null;
            } catch (Throwable th5) {
                if (bufferedSinkBuffer != null) {
                    try {
                        bufferedSinkBuffer.close();
                    } catch (Throwable th6) {
                        a1.h.b(th5, th6);
                    }
                }
                th3 = th5;
                lValueOf = null;
            }
            if (th3 != null) {
                throw th3;
            }
            lValueOf.longValue();
            if (source != null) {
                try {
                    source.close();
                } catch (Throwable th7) {
                    th2 = th7;
                }
            }
            if (th2 != null) {
                throw th2;
            }
        } catch (Throwable th8) {
            if (source != null) {
                try {
                    source.close();
                } catch (Throwable th9) {
                    a1.h.b(th8, th9);
                }
            }
            th2 = th8;
        }
    }

    public static final void commonCreateDirectories(com.applovin.shadow.okio.FileSystem fileSystem, Path path, boolean z10) throws IOException {
        i iVar = new i();
        for (Path pathParent = path; pathParent != null && !fileSystem.exists(pathParent); pathParent = pathParent.parent()) {
            iVar.addFirst(pathParent);
        }
        if (z10 && iVar.isEmpty()) {
            throw new IOException(path + " already exists.");
        }
        Iterator<E> it = iVar.iterator();
        while (it.hasNext()) {
            fileSystem.createDirectory((Path) it.next());
        }
    }

    public static final void commonDeleteRecursively(com.applovin.shadow.okio.FileSystem fileSystem, Path path, boolean z10) throws IOException {
        wc.i iVarI = w.i(new FileSystem$commonDeleteRecursively$sequence$1(fileSystem, path, null));
        while (iVarI.hasNext()) {
            fileSystem.delete((Path) iVarI.next(), z10 && !iVarI.hasNext());
        }
    }

    public static final boolean commonExists(com.applovin.shadow.okio.FileSystem fileSystem, Path path) throws IOException {
        return fileSystem.metadataOrNull(path) != null;
    }

    public static final wc.h<Path> commonListRecursively(com.applovin.shadow.okio.FileSystem fileSystem, Path path, boolean z10) throws IOException {
        return new k(new C04121(path, fileSystem, z10, null));
    }

    public static final FileMetadata commonMetadata(com.applovin.shadow.okio.FileSystem fileSystem, Path path) throws IOException {
        FileMetadata fileMetadataMetadataOrNull = fileSystem.metadataOrNull(path);
        if (fileMetadataMetadataOrNull != null) {
            return fileMetadataMetadataOrNull;
        }
        throw new FileNotFoundException(x.d(path, "no such file: "));
    }

    public static final Path symlinkTarget(com.applovin.shadow.okio.FileSystem fileSystem, Path path) throws IOException {
        Path symlinkTarget = fileSystem.metadata(path).getSymlinkTarget();
        if (symlinkTarget == null) {
            return null;
        }
        return path.parent().resolve(symlinkTarget);
    }
}
