package com.unity3d.ads.core.data.repository;

import android.content.Context;
import cc.l;
import cc.r;
import cd.a0;
import cd.g0;
import cd.s0;
import cd.t0;
import com.unity3d.ads.core.data.datasource.CacheDataSource;
import com.unity3d.ads.core.data.model.CacheResult;
import com.unity3d.ads.core.data.model.CachedFile;
import com.unity3d.ads.core.domain.CreateFile;
import com.unity3d.ads.core.domain.GetCacheDirectory;
import com.unity3d.ads.core.domain.work.DownloadPriorityQueue;
import com.unity3d.ads.core.extensions.StringExtensionsKt;
import com.unity3d.services.UnityAdsConstants;
import com.unity3d.services.core.network.domain.CleanupDirectory;
import gatewayprotocol.v1.NativeConfigurationOuterClass;
import gc.d;
import ic.c;
import ic.e;
import ic.i;
import java.io.File;
import kotlin.jvm.internal.k;
import nc.b;
import org.json.JSONArray;
import pc.p;
import wc.f;
import wc.q;
import xc.n;
import zc.b0;
import zc.c0;
import zc.d0;
import zc.t1;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidCacheRepository implements CacheRepository {
    private final CleanupDirectory cleanupDirectory;
    private final Context context;
    private final CreateFile createFile;
    private final DownloadPriorityQueue downloadPriorityQueue;
    private final GetCacheDirectory getCacheDirectory;
    private final CacheDataSource localCacheDataSource;
    private final CacheDataSource remoteCacheDataSource;
    private final c0 scope;
    private final SessionRepository sessionRepository;
    private final File cacheDir = initCacheDir(UnityAdsConstants.DefaultUrls.CACHE_DIR_NAME);
    private final File webviewCacheDir = initCacheDir(UnityAdsConstants.DefaultUrls.CACHE_WEBVIEW_DIR_NAME);

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$clearCache$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidCacheRepository$clearCache$2", f = "AndroidCacheRepository.kt", l = {}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super r>, Object> {
        int label;

        public AnonymousClass2(d<? super AnonymousClass2> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidCacheRepository.this.new AnonymousClass2(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super r> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            boolean cleanCache = AndroidCacheRepository.this.sessionRepository.getNativeConfiguration().getDebugSettings().getCleanCache();
            if (cleanCache || !AndroidCacheRepository.this.sessionRepository.getNativeConfiguration().hasCachedAssetsConfiguration()) {
                File[] fileArrListFiles = AndroidCacheRepository.this.cacheDir.listFiles();
                if (fileArrListFiles != null) {
                    for (File file : fileArrListFiles) {
                        file.delete();
                    }
                }
            } else {
                NativeConfigurationOuterClass.CachedAssetsConfiguration cachedAssetsConfiguration = AndroidCacheRepository.this.sessionRepository.getNativeConfiguration().getCachedAssetsConfiguration();
                AndroidCacheRepository.this.cleanupDirectory.invoke(AndroidCacheRepository.this.cacheDir, cachedAssetsConfiguration.getMaxCachedAssetSizeMb(), cachedAssetsConfiguration.getMaxCachedAssetAgeMs());
            }
            if (!cleanCache && AndroidCacheRepository.this.sessionRepository.getNativeConfiguration().hasCachedWebviewFilesConfiguration()) {
                NativeConfigurationOuterClass.CachedAssetsConfiguration cachedWebviewFilesConfiguration = AndroidCacheRepository.this.sessionRepository.getNativeConfiguration().getCachedWebviewFilesConfiguration();
                AndroidCacheRepository.this.cleanupDirectory.invoke(AndroidCacheRepository.this.webviewCacheDir, cachedWebviewFilesConfiguration.getMaxCachedAssetSizeMb(), cachedWebviewFilesConfiguration.getMaxCachedAssetAgeMs());
                return r.f5602a;
            }
            File[] fileArrListFiles2 = AndroidCacheRepository.this.webviewCacheDir.listFiles();
            if (fileArrListFiles2 == null) {
                return null;
            }
            for (File file2 : fileArrListFiles2) {
                file2.delete();
            }
            return r.f5602a;
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$doesFileExist$1, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidCacheRepository", f = "AndroidCacheRepository.kt", l = {100}, m = "doesFileExist")
    public static final class AnonymousClass1 extends c {
        int label;
        /* synthetic */ Object result;

        public AnonymousClass1(d<? super AnonymousClass1> dVar) {
            super(dVar);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            this.result = obj;
            this.label |= Integer.MIN_VALUE;
            return AndroidCacheRepository.this.doesFileExist(null, this);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$getCacheSize$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidCacheRepository$getCacheSize$2", f = "AndroidCacheRepository.kt", l = {}, m = "invokeSuspend")
    public static final class C04602 extends i implements p<c0, d<? super Long>, Object> {
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$getCacheSize$2$1, reason: invalid class name */
        public /* synthetic */ class AnonymousClass1 extends k implements pc.l<File, Boolean> {
            public static final AnonymousClass1 INSTANCE = new AnonymousClass1();

            public AnonymousClass1() {
                super(1, File.class, "isFile", "isFile()Z", 0);
            }

            @Override // pc.l
            public final Boolean invoke(File file) {
                return Boolean.valueOf(file.isFile());
            }
        }

        public C04602(d<? super C04602> dVar) {
            super(2, dVar);
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidCacheRepository.this.new C04602(dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super Long> dVar) {
            return ((C04602) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            if (this.label != 0) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(obj);
            f.a aVar = new f.a(q.B(new b(AndroidCacheRepository.this.cacheDir, nc.c.f28972a), AnonymousClass1.INSTANCE));
            long length = 0;
            while (aVar.hasNext()) {
                length += ((File) aVar.next()).length();
            }
            return new Long(length);
        }
    }

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$getFileInternal$2, reason: invalid class name and case insensitive filesystem */
    @e(c = "com.unity3d.ads.core.data.repository.AndroidCacheRepository$getFileInternal$2", f = "AndroidCacheRepository.kt", l = {70, 77, 89}, m = "invokeSuspend")
    public static final class C04612 extends i implements p<c0, d<? super CacheResult>, Object> {
        final /* synthetic */ File $cacheDirectory;
        final /* synthetic */ int $priority;
        final /* synthetic */ String $url;
        Object L$0;
        int label;

        /* JADX INFO: renamed from: com.unity3d.ads.core.data.repository.AndroidCacheRepository$getFileInternal$2$1, reason: invalid class name */
        @e(c = "com.unity3d.ads.core.data.repository.AndroidCacheRepository$getFileInternal$2$1", f = "AndroidCacheRepository.kt", l = {79, 85}, m = "invokeSuspend")
        public static final class AnonymousClass1 extends i implements pc.l<d<? super r>, Object> {
            final /* synthetic */ File $cacheDirectory;
            final /* synthetic */ g0<CacheResult> $fileResult;
            final /* synthetic */ String $filename;
            final /* synthetic */ int $priority;
            final /* synthetic */ String $url;
            int label;
            final /* synthetic */ AndroidCacheRepository this$0;

            /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
            public AnonymousClass1(AndroidCacheRepository androidCacheRepository, File file, String str, String str2, int i10, g0<CacheResult> g0Var, d<? super AnonymousClass1> dVar) {
                super(1, dVar);
                this.this$0 = androidCacheRepository;
                this.$cacheDirectory = file;
                this.$filename = str;
                this.$url = str2;
                this.$priority = i10;
                this.$fileResult = g0Var;
            }

            @Override // ic.a
            public final d<r> create(d<?> dVar) {
                return new AnonymousClass1(this.this$0, this.$cacheDirectory, this.$filename, this.$url, this.$priority, this.$fileResult, dVar);
            }

            @Override // pc.l
            public final Object invoke(d<? super r> dVar) {
                return ((AnonymousClass1) create(dVar)).invokeSuspend(r.f5602a);
            }

            /* JADX WARN: Code restructure failed: missing block: B:21:0x006f, code lost:
            
                if (r11 == r3) goto L22;
             */
            @Override // ic.a
            /*
                Code decompiled incorrectly, please refer to instructions dump.
                To view partially-correct code enable 'Show inconsistent code' option in preferences
            */
            public final java.lang.Object invokeSuspend(java.lang.Object r11) {
                /*
                    r10 = this;
                    int r0 = r10.label
                    r1 = 2
                    r2 = 1
                    hc.a r3 = hc.a.f23978a
                    if (r0 == 0) goto L1e
                    if (r0 == r2) goto L19
                    if (r0 != r1) goto L11
                    cc.l.a(r11)
                    r9 = r10
                    goto L72
                L11:
                    java.lang.IllegalStateException r11 = new java.lang.IllegalStateException
                    java.lang.String r0 = "call to 'resume' before 'invoke' with coroutine"
                    r11.<init>(r0)
                    throw r11
                L19:
                    cc.l.a(r11)
                    r9 = r10
                    goto L3e
                L1e:
                    cc.l.a(r11)
                    com.unity3d.ads.core.data.repository.AndroidCacheRepository r11 = r10.this$0
                    com.unity3d.ads.core.data.datasource.CacheDataSource r4 = com.unity3d.ads.core.data.repository.AndroidCacheRepository.access$getLocalCacheDataSource$p(r11)
                    java.io.File r5 = r10.$cacheDirectory
                    java.lang.String r6 = r10.$filename
                    java.lang.String r7 = r10.$url
                    int r11 = r10.$priority
                    java.lang.Integer r8 = new java.lang.Integer
                    r8.<init>(r11)
                    r10.label = r2
                    r9 = r10
                    java.lang.Object r11 = r4.getFile(r5, r6, r7, r8, r9)
                    if (r11 != r3) goto L3e
                    goto L71
                L3e:
                    com.unity3d.ads.core.data.model.CacheResult r11 = (com.unity3d.ads.core.data.model.CacheResult) r11
                    boolean r0 = r11 instanceof com.unity3d.ads.core.data.model.CacheResult.Success
                    if (r0 == 0) goto L56
                    cd.g0<com.unity3d.ads.core.data.model.CacheResult> r0 = r9.$fileResult
                L46:
                    java.lang.Object r1 = r0.getValue()
                    r2 = r1
                    com.unity3d.ads.core.data.model.CacheResult r2 = (com.unity3d.ads.core.data.model.CacheResult) r2
                    boolean r1 = r0.f(r1, r11)
                    if (r1 == 0) goto L46
                    cc.r r11 = cc.r.f5602a
                    return r11
                L56:
                    com.unity3d.ads.core.data.repository.AndroidCacheRepository r11 = r9.this$0
                    com.unity3d.ads.core.data.datasource.CacheDataSource r4 = com.unity3d.ads.core.data.repository.AndroidCacheRepository.access$getRemoteCacheDataSource$p(r11)
                    java.io.File r5 = r9.$cacheDirectory
                    java.lang.String r6 = r9.$filename
                    java.lang.String r7 = r9.$url
                    int r11 = r9.$priority
                    java.lang.Integer r8 = new java.lang.Integer
                    r8.<init>(r11)
                    r9.label = r1
                    java.lang.Object r11 = r4.getFile(r5, r6, r7, r8, r9)
                    if (r11 != r3) goto L72
                L71:
                    return r3
                L72:
                    com.unity3d.ads.core.data.model.CacheResult r11 = (com.unity3d.ads.core.data.model.CacheResult) r11
                    cd.g0<com.unity3d.ads.core.data.model.CacheResult> r0 = r9.$fileResult
                L76:
                    java.lang.Object r1 = r0.getValue()
                    r2 = r1
                    com.unity3d.ads.core.data.model.CacheResult r2 = (com.unity3d.ads.core.data.model.CacheResult) r2
                    boolean r1 = r0.f(r1, r11)
                    if (r1 == 0) goto L76
                    cc.r r11 = cc.r.f5602a
                    return r11
                */
                throw new UnsupportedOperationException("Method not decompiled: com.unity3d.ads.core.data.repository.AndroidCacheRepository.C04612.AnonymousClass1.invokeSuspend(java.lang.Object):java.lang.Object");
            }
        }

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public C04612(String str, File file, int i10, d<? super C04612> dVar) {
            super(2, dVar);
            this.$url = str;
            this.$cacheDirectory = file;
            this.$priority = i10;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            return AndroidCacheRepository.this.new C04612(this.$url, this.$cacheDirectory, this.$priority, dVar);
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super CacheResult> dVar) {
            return ((C04612) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:27:0x009a A[RETURN] */
        @Override // ic.a
        public final Object invokeSuspend(Object obj) {
            Object file;
            String str;
            g0 g0Var;
            Object objK;
            int i10 = this.label;
            hc.a aVar = hc.a.f23978a;
            if (i10 == 0) {
                l.a(obj);
                String filename = AndroidCacheRepository.this.getFilename(this.$url);
                CacheDataSource cacheDataSource = AndroidCacheRepository.this.localCacheDataSource;
                File file2 = this.$cacheDirectory;
                String str2 = this.$url;
                Integer num = new Integer(this.$priority);
                this.L$0 = filename;
                this.label = 1;
                file = cacheDataSource.getFile(file2, filename, str2, num, this);
                if (file != aVar) {
                    str = filename;
                }
                return aVar;
            }
            if (i10 == 1) {
                String str3 = (String) this.L$0;
                l.a(obj);
                str = str3;
                file = obj;
            } else {
                if (i10 != 2) {
                    if (i10 != 3) {
                        throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                    }
                    l.a(obj);
                    return obj;
                }
                g0Var = (g0) this.L$0;
                l.a(obj);
            }
            a0 a0Var = new a0(g0Var);
            this.L$0 = null;
            this.label = 3;
            objK = cd.f.k(a0Var, this);
            if (objK != aVar) {
                return aVar;
            }
            return objK;
            CacheResult cacheResult = (CacheResult) file;
            if (cacheResult instanceof CacheResult.Success) {
                return cacheResult;
            }
            s0 s0VarA = t0.a(null);
            DownloadPriorityQueue downloadPriorityQueue = AndroidCacheRepository.this.downloadPriorityQueue;
            int i11 = this.$priority;
            AnonymousClass1 anonymousClass1 = new AnonymousClass1(AndroidCacheRepository.this, this.$cacheDirectory, str, this.$url, i11, s0VarA, null);
            this.L$0 = s0VarA;
            this.label = 2;
            if (downloadPriorityQueue.invoke(i11, anonymousClass1, this) != aVar) {
                g0Var = s0VarA;
                a0 a0Var2 = new a0(g0Var);
                this.L$0 = null;
                this.label = 3;
                objK = cd.f.k(a0Var2, this);
                if (objK != aVar) {
                    return objK;
                }
            }
            return aVar;
        }
    }

    public AndroidCacheRepository(y yVar, GetCacheDirectory getCacheDirectory, CacheDataSource cacheDataSource, CacheDataSource cacheDataSource2, Context context, SessionRepository sessionRepository, CleanupDirectory cleanupDirectory, DownloadPriorityQueue downloadPriorityQueue, CreateFile createFile) {
        this.getCacheDirectory = getCacheDirectory;
        this.localCacheDataSource = cacheDataSource;
        this.remoteCacheDataSource = cacheDataSource2;
        this.context = context;
        this.sessionRepository = sessionRepository;
        this.cleanupDirectory = cleanupDirectory;
        this.downloadPriorityQueue = downloadPriorityQueue;
        this.createFile = createFile;
        this.scope = d0.f(d0.f(d0.a(yVar), new b0("CacheRepository")), t1.f37560a);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public final Object getFileInternal(File file, String str, JSONArray jSONArray, int i10, d<? super CacheResult> dVar) {
        return zc.f.d(this.scope.getCoroutineContext(), new C04612(str, file, i10, null), dVar);
    }

    private final File initCacheDir(String str) {
        File fileInvoke = this.getCacheDirectory.invoke(this.context.getCacheDir(), str);
        fileInvoke.mkdirs();
        return fileInvoke;
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object clearCache(d<? super r> dVar) {
        return zc.f.d(this.scope.getCoroutineContext(), new AnonymousClass2(null), dVar);
    }

    /* JADX WARN: Code duplicated, block: B:7:0x0013  */
    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object doesFileExist(String str, d<? super Boolean> dVar) {
        AnonymousClass1 anonymousClass1;
        if (dVar instanceof AnonymousClass1) {
            anonymousClass1 = (AnonymousClass1) dVar;
            int i10 = anonymousClass1.label;
            if ((i10 & Integer.MIN_VALUE) != 0) {
                anonymousClass1.label = i10 - Integer.MIN_VALUE;
            } else {
                anonymousClass1 = new AnonymousClass1(dVar);
            }
        } else {
            anonymousClass1 = new AnonymousClass1(dVar);
        }
        Object objRetrieveFile = anonymousClass1.result;
        int i11 = anonymousClass1.label;
        if (i11 == 0) {
            l.a(objRetrieveFile);
            anonymousClass1.label = 1;
            objRetrieveFile = retrieveFile(str, anonymousClass1);
            Object obj = hc.a.f23978a;
            if (objRetrieveFile == obj) {
                return obj;
            }
        } else {
            if (i11 != 1) {
                throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
            }
            l.a(objRetrieveFile);
        }
        return Boolean.valueOf(objRetrieveFile instanceof CacheResult.Success);
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object getCacheSize(d<? super Long> dVar) {
        return zc.f.d(this.scope.getCoroutineContext(), new C04602(null), dVar);
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object getFile(String str, JSONArray jSONArray, int i10, d<? super CacheResult> dVar) {
        return getFileInternal(this.cacheDir, str, jSONArray, i10, dVar);
    }

    public final String getFilename(String str) {
        String strH0 = n.h0(str, '?');
        String strE0 = n.e0('.', n.e0('/', strH0, strH0), "");
        if (n.J(strE0)) {
            return StringExtensionsKt.getSHA256Hash(str);
        }
        return StringExtensionsKt.getSHA256Hash(str) + '.' + strE0;
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object getWebviewFile(String str, String str2, d<? super CacheResult> dVar) {
        File fileInvoke = this.createFile.invoke(this.webviewCacheDir, str2);
        fileInvoke.mkdirs();
        return getFileInternal(fileInvoke, str, null, 0, dVar);
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public boolean removeFile(CachedFile cachedFile) {
        File file = cachedFile.getFile();
        if (file == null) {
            return false;
        }
        if (!file.exists()) {
            file = null;
        }
        if (file != null) {
            return file.delete();
        }
        return false;
    }

    @Override // com.unity3d.ads.core.data.repository.CacheRepository
    public Object retrieveFile(String str, d<? super CacheResult> dVar) {
        return CacheDataSource.DefaultImpls.getFile$default(this.localCacheDataSource, this.cacheDir, str, null, null, dVar, 12, null);
    }
}
