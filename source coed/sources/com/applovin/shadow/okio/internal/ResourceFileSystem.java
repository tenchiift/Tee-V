package com.applovin.shadow.okio.internal;

import androidx.appcompat.widget.x;
import cc.e;
import cc.j;
import com.applovin.shadow.okio.FileHandle;
import com.applovin.shadow.okio.FileMetadata;
import com.applovin.shadow.okio.FileSystem;
import com.applovin.shadow.okio.Okio;
import com.applovin.shadow.okio.Path;
import com.applovin.shadow.okio.Sink;
import com.applovin.shadow.okio.Source;
import dc.m;
import dc.p;
import dc.s;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.IOException;
import java.io.InputStream;
import java.net.URI;
import java.net.URL;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Iterator;
import java.util.LinkedHashSet;
import java.util.List;
import kotlin.jvm.internal.g;
import xc.l;
import xc.n;

/* JADX INFO: loaded from: classes.dex */
public final class ResourceFileSystem extends FileSystem {
    private static final Companion Companion = new Companion(null);
    private static final Path ROOT = Path.Companion.get$default(Path.Companion, "/", false, 1, (Object) null);
    private final ClassLoader classLoader;
    private final e roots$delegate;
    private final FileSystem systemFileSystem;

    public static final class Companion {
        private Companion() {
        }

        public /* synthetic */ Companion(g gVar) {
            this();
        }

        /* JADX INFO: Access modifiers changed from: private */
        public final boolean keepPath(Path path) {
            return !l.q(path.name(), ".class", true);
        }

        public final Path getROOT() {
            return ResourceFileSystem.ROOT;
        }

        public final Path removeBase(Path path, Path path2) {
            return getROOT().resolve(n.R(path.toString(), path2.toString()).replace('\\', '/'));
        }
    }

    public ResourceFileSystem(ClassLoader classLoader, boolean z10, FileSystem fileSystem) {
        this.classLoader = classLoader;
        this.systemFileSystem = fileSystem;
        this.roots$delegate = new cc.n(new ResourceFileSystem$roots$2(this));
        if (z10) {
            getRoots().size();
        }
    }

    public /* synthetic */ ResourceFileSystem(ClassLoader classLoader, boolean z10, FileSystem fileSystem, int i10, g gVar) {
        this(classLoader, z10, (i10 & 4) != 0 ? FileSystem.SYSTEM : fileSystem);
    }

    private final Path canonicalizeInternal(Path path) {
        return ROOT.resolve(path, true);
    }

    private final List<j<FileSystem, Path>> getRoots() {
        return (List) this.roots$delegate.getValue();
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final List<j<FileSystem, Path>> toClasspathRoots(ClassLoader classLoader) {
        ArrayList list = Collections.list(classLoader.getResources(""));
        ArrayList arrayList = new ArrayList();
        int size = list.size();
        int i10 = 0;
        int i11 = 0;
        while (i11 < size) {
            Object obj = list.get(i11);
            i11++;
            j<FileSystem, Path> fileRoot = toFileRoot((URL) obj);
            if (fileRoot != null) {
                arrayList.add(fileRoot);
            }
        }
        ArrayList list2 = Collections.list(classLoader.getResources("META-INF/MANIFEST.MF"));
        ArrayList arrayList2 = new ArrayList();
        int size2 = list2.size();
        while (i10 < size2) {
            Object obj2 = list2.get(i10);
            i10++;
            j<FileSystem, Path> jarRoot = toJarRoot((URL) obj2);
            if (jarRoot != null) {
                arrayList2.add(jarRoot);
            }
        }
        return s.l0(arrayList2, arrayList);
    }

    private final j<FileSystem, Path> toFileRoot(URL url) {
        if (kotlin.jvm.internal.l.a(url.getProtocol(), "file")) {
            return new j(this.systemFileSystem, Path.Companion.get$default(Path.Companion, new File(url.toURI()), false, 1, (Object) null));
        }
        return null;
    }

    private final j<FileSystem, Path> toJarRoot(URL url) {
        int iK;
        String string = url.toString();
        if (l.w(string, "jar:file:", false) && (iK = n.K(6, string, "!")) != -1) {
            return new j(ZipFilesKt.openZip(Path.Companion.get$default(Path.Companion, new File(URI.create(string.substring(4, iK))), false, 1, (Object) null), this.systemFileSystem, ResourceFileSystem$toJarRoot$zip$1.INSTANCE), ROOT);
        }
        return null;
    }

    private final String toRelativePath(Path path) {
        return canonicalizeInternal(path).relativeTo(ROOT).toString();
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public Sink appendingSink(Path path, boolean z10) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public void atomicMove(Path path, Path path2) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public Path canonicalize(Path path) {
        return canonicalizeInternal(path);
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public void createDirectory(Path path, boolean z10) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public void createSymlink(Path path, Path path2) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public void delete(Path path, boolean z10) throws IOException {
        throw new IOException(this + " is read-only");
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.applovin.shadow.okio.FileSystem
    public List<Path> list(Path path) throws FileNotFoundException {
        String relativePath = toRelativePath(path);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        boolean z10 = false;
        for (j<FileSystem, Path> jVar : getRoots()) {
            FileSystem fileSystem = (FileSystem) jVar.f5588a;
            Path path2 = (Path) jVar.f5589b;
            try {
                List<Path> list = fileSystem.list(path2.resolve(relativePath));
                ArrayList arrayList = new ArrayList();
                for (Object obj : list) {
                    if (Companion.keepPath((Path) obj)) {
                        arrayList.add(obj);
                    }
                }
                ArrayList arrayList2 = new ArrayList(m.O(arrayList));
                int size = arrayList.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj2 = arrayList.get(i10);
                    i10++;
                    arrayList2.add(Companion.removeBase((Path) obj2, path2));
                }
                p.P(arrayList2, linkedHashSet);
                z10 = true;
            } catch (IOException unused) {
            }
        }
        if (z10) {
            return s.x0(linkedHashSet);
        }
        throw new FileNotFoundException(x.d(path, "file not found: "));
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.applovin.shadow.okio.FileSystem
    public List<Path> listOrNull(Path path) {
        String relativePath = toRelativePath(path);
        LinkedHashSet linkedHashSet = new LinkedHashSet();
        Iterator<j<FileSystem, Path>> it = getRoots().iterator();
        boolean z10 = false;
        while (true) {
            ArrayList arrayList = null;
            if (!it.hasNext()) {
                break;
            }
            j<FileSystem, Path> next = it.next();
            FileSystem fileSystem = (FileSystem) next.f5588a;
            Path path2 = (Path) next.f5589b;
            List<Path> listListOrNull = fileSystem.listOrNull(path2.resolve(relativePath));
            if (listListOrNull != null) {
                ArrayList arrayList2 = new ArrayList();
                for (Object obj : listListOrNull) {
                    if (Companion.keepPath((Path) obj)) {
                        arrayList2.add(obj);
                    }
                }
                ArrayList arrayList3 = new ArrayList(m.O(arrayList2));
                int size = arrayList2.size();
                int i10 = 0;
                while (i10 < size) {
                    Object obj2 = arrayList2.get(i10);
                    i10++;
                    arrayList3.add(Companion.removeBase((Path) obj2, path2));
                }
                arrayList = arrayList3;
            }
            if (arrayList != null) {
                p.P(arrayList, linkedHashSet);
                z10 = true;
            }
        }
        if (z10) {
            return s.x0(linkedHashSet);
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.applovin.shadow.okio.FileSystem
    public FileMetadata metadataOrNull(Path path) throws IOException {
        if (!Companion.keepPath(path)) {
            return null;
        }
        String relativePath = toRelativePath(path);
        for (j<FileSystem, Path> jVar : getRoots()) {
            FileMetadata fileMetadataMetadataOrNull = ((FileSystem) jVar.f5588a).metadataOrNull(((Path) jVar.f5589b).resolve(relativePath));
            if (fileMetadataMetadataOrNull != null) {
                return fileMetadataMetadataOrNull;
            }
        }
        return null;
    }

    /* JADX WARN: Multi-variable type inference failed */
    @Override // com.applovin.shadow.okio.FileSystem
    public FileHandle openReadOnly(Path path) throws FileNotFoundException {
        if (!Companion.keepPath(path)) {
            throw new FileNotFoundException(x.d(path, "file not found: "));
        }
        String relativePath = toRelativePath(path);
        for (j<FileSystem, Path> jVar : getRoots()) {
            try {
                return ((FileSystem) jVar.f5588a).openReadOnly(((Path) jVar.f5589b).resolve(relativePath));
            } catch (FileNotFoundException unused) {
            }
        }
        throw new FileNotFoundException(x.d(path, "file not found: "));
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public FileHandle openReadWrite(Path path, boolean z10, boolean z11) throws IOException {
        throw new IOException("resources are not writable");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public Sink sink(Path path, boolean z10) throws IOException {
        throw new IOException(this + " is read-only");
    }

    @Override // com.applovin.shadow.okio.FileSystem
    public Source source(Path path) throws FileNotFoundException {
        Source source;
        if (!Companion.keepPath(path)) {
            throw new FileNotFoundException(x.d(path, "file not found: "));
        }
        Path path2 = ROOT;
        InputStream resourceAsStream = this.classLoader.getResourceAsStream(Path.resolve$default(path2, path, false, 2, (Object) null).relativeTo(path2).toString());
        if (resourceAsStream == null || (source = Okio.source(resourceAsStream)) == null) {
            throw new FileNotFoundException(x.d(path, "file not found: "));
        }
        return source;
    }
}
