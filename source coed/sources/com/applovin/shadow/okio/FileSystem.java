package com.applovin.shadow.okio;

import a1.h;
import com.applovin.shadow.okio.internal.ResourceFileSystem;
import java.io.IOException;
import java.util.List;
import kotlin.jvm.internal.g;
import pc.l;

/* JADX INFO: loaded from: classes.dex */
public abstract class FileSystem {
    public static final Companion Companion = new Companion(null);
    public static final FileSystem RESOURCES;
    public static final FileSystem SYSTEM;
    public static final Path SYSTEM_TEMPORARY_DIRECTORY;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        public final FileSystem get(java.nio.file.FileSystem fileSystem) {
            return new NioFileSystemWrappingFileSystem(fileSystem);
        }
    }

    /* JADX INFO: renamed from: -write$default, reason: not valid java name */
    public static /* synthetic */ Object m148write$default(FileSystem fileSystem, Path path, boolean z10, l lVar, int i10, Object obj) throws Throwable {
        Object objInvoke;
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: write");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        BufferedSink bufferedSinkBuffer = Okio.buffer(fileSystem.sink(path, z10));
        Throwable th2 = null;
        try {
            objInvoke = lVar.invoke(bufferedSinkBuffer);
            if (bufferedSinkBuffer != null) {
                try {
                    bufferedSinkBuffer.close();
                } catch (Throwable th3) {
                    th2 = th3;
                }
            }
        } catch (Throwable th4) {
            if (bufferedSinkBuffer != null) {
                try {
                    bufferedSinkBuffer.close();
                } catch (Throwable th5) {
                    h.b(th4, th5);
                }
            }
            objInvoke = null;
            th2 = th4;
        }
        if (th2 == null) {
            return objInvoke;
        }
        throw th2;
    }

    static {
        FileSystem jvmSystemFileSystem;
        try {
            Class.forName("java.nio.file.Files");
            jvmSystemFileSystem = new NioSystemFileSystem();
        } catch (ClassNotFoundException unused) {
            jvmSystemFileSystem = new JvmSystemFileSystem();
        }
        SYSTEM = jvmSystemFileSystem;
        SYSTEM_TEMPORARY_DIRECTORY = Path.Companion.get$default(Path.Companion, System.getProperty("java.io.tmpdir"), false, 1, (Object) null);
        RESOURCES = new ResourceFileSystem(ResourceFileSystem.class.getClassLoader(), false, null, 4, null);
    }

    public static /* synthetic */ Sink appendingSink$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: appendingSink");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        return fileSystem.appendingSink(path, z10);
    }

    public static /* synthetic */ void createDirectories$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createDirectories");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        fileSystem.createDirectories(path, z10);
    }

    public static /* synthetic */ void createDirectory$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: createDirectory");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        fileSystem.createDirectory(path, z10);
    }

    public static /* synthetic */ void delete$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: delete");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        fileSystem.delete(path, z10);
    }

    public static /* synthetic */ void deleteRecursively$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: deleteRecursively");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        fileSystem.deleteRecursively(path, z10);
    }

    public static final FileSystem get(java.nio.file.FileSystem fileSystem) {
        return Companion.get(fileSystem);
    }

    public static /* synthetic */ wc.h listRecursively$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: listRecursively");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        return fileSystem.listRecursively(path, z10);
    }

    public static /* synthetic */ FileHandle openReadWrite$default(FileSystem fileSystem, Path path, boolean z10, boolean z11, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: openReadWrite");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        if ((i10 & 4) != 0) {
            z11 = false;
        }
        return fileSystem.openReadWrite(path, z10, z11);
    }

    public static /* synthetic */ Sink sink$default(FileSystem fileSystem, Path path, boolean z10, int i10, Object obj) throws IOException {
        if (obj != null) {
            throw new UnsupportedOperationException("Super calls with default arguments not supported in this target, function: sink");
        }
        if ((i10 & 2) != 0) {
            z10 = false;
        }
        return fileSystem.sink(path, z10);
    }

    /* JADX INFO: renamed from: -read, reason: not valid java name */
    public final <T> T m149read(Path path, l<? super BufferedSource, ? extends T> lVar) throws Throwable {
        T t10;
        BufferedSource bufferedSourceBuffer = Okio.buffer(source(path));
        Throwable th2 = null;
        try {
            t10 = (T) lVar.invoke(bufferedSourceBuffer);
            if (bufferedSourceBuffer != null) {
                try {
                    bufferedSourceBuffer.close();
                } catch (Throwable th3) {
                    th2 = th3;
                }
            }
        } catch (Throwable th4) {
            if (bufferedSourceBuffer != null) {
                try {
                    bufferedSourceBuffer.close();
                } catch (Throwable th5) {
                    h.b(th4, th5);
                }
            }
            th2 = th4;
            t10 = null;
        }
        if (th2 == null) {
            return t10;
        }
        throw th2;
    }

    /* JADX INFO: renamed from: -write, reason: not valid java name */
    public final <T> T m150write(Path path, boolean z10, l<? super BufferedSink, ? extends T> lVar) throws Throwable {
        T t10;
        BufferedSink bufferedSinkBuffer = Okio.buffer(sink(path, z10));
        Throwable th2 = null;
        try {
            t10 = (T) lVar.invoke(bufferedSinkBuffer);
            if (bufferedSinkBuffer != null) {
                try {
                    bufferedSinkBuffer.close();
                } catch (Throwable th3) {
                    th2 = th3;
                }
            }
        } catch (Throwable th4) {
            if (bufferedSinkBuffer != null) {
                try {
                    bufferedSinkBuffer.close();
                } catch (Throwable th5) {
                    h.b(th4, th5);
                }
            }
            t10 = null;
            th2 = th4;
        }
        if (th2 == null) {
            return t10;
        }
        throw th2;
    }

    public final Sink appendingSink(Path path) throws IOException {
        return appendingSink(path, false);
    }

    public abstract Sink appendingSink(Path path, boolean z10) throws IOException;

    public abstract void atomicMove(Path path, Path path2) throws IOException;

    public abstract Path canonicalize(Path path) throws IOException;

    public void copy(Path path, Path path2) throws IOException {
        com.applovin.shadow.okio.internal.FileSystem.commonCopy(this, path, path2);
    }

    public final void createDirectories(Path path) throws IOException {
        createDirectories(path, false);
    }

    public final void createDirectories(Path path, boolean z10) throws IOException {
        com.applovin.shadow.okio.internal.FileSystem.commonCreateDirectories(this, path, z10);
    }

    public final void createDirectory(Path path) throws IOException {
        createDirectory(path, false);
    }

    public abstract void createDirectory(Path path, boolean z10) throws IOException;

    public abstract void createSymlink(Path path, Path path2) throws IOException;

    public final void delete(Path path) throws IOException {
        delete(path, false);
    }

    public abstract void delete(Path path, boolean z10) throws IOException;

    public final void deleteRecursively(Path path) throws IOException {
        deleteRecursively(path, false);
    }

    public void deleteRecursively(Path path, boolean z10) throws IOException {
        com.applovin.shadow.okio.internal.FileSystem.commonDeleteRecursively(this, path, z10);
    }

    public final boolean exists(Path path) throws IOException {
        return com.applovin.shadow.okio.internal.FileSystem.commonExists(this, path);
    }

    public abstract List<Path> list(Path path) throws IOException;

    public abstract List<Path> listOrNull(Path path);

    public final wc.h<Path> listRecursively(Path path) {
        return listRecursively(path, false);
    }

    public wc.h<Path> listRecursively(Path path, boolean z10) {
        return com.applovin.shadow.okio.internal.FileSystem.commonListRecursively(this, path, z10);
    }

    public final FileMetadata metadata(Path path) throws IOException {
        return com.applovin.shadow.okio.internal.FileSystem.commonMetadata(this, path);
    }

    public abstract FileMetadata metadataOrNull(Path path) throws IOException;

    public abstract FileHandle openReadOnly(Path path) throws IOException;

    public final FileHandle openReadWrite(Path path) throws IOException {
        return openReadWrite(path, false, false);
    }

    public abstract FileHandle openReadWrite(Path path, boolean z10, boolean z11) throws IOException;

    public final Sink sink(Path path) throws IOException {
        return sink(path, false);
    }

    public abstract Sink sink(Path path, boolean z10) throws IOException;

    public abstract Source source(Path path) throws IOException;
}
