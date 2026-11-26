package com.unity3d.ads.core.data.datasource;

import cc.k;
import cc.l;
import cc.r;
import com.huawei.hms.framework.common.NetworkUtil;
import com.huawei.openalliance.ad.ppskit.ne;
import com.unity3d.ads.core.data.model.CacheError;
import com.unity3d.ads.core.data.model.CacheResult;
import com.unity3d.ads.core.data.model.CacheSource;
import com.unity3d.ads.core.data.model.CachedFile;
import com.unity3d.ads.core.domain.CreateFile;
import com.unity3d.ads.core.domain.GetFileExtensionFromUrl;
import com.unity3d.ads.core.domain.HttpClientProvider;
import com.unity3d.services.core.network.core.HttpClient;
import com.unity3d.services.core.network.model.HttpRequest;
import com.unity3d.services.core.network.model.HttpResponse;
import com.unity3d.services.core.network.model.HttpResponseKt;
import dc.s;
import ec.c;
import gc.d;
import hc.a;
import ic.e;
import ic.i;
import java.io.File;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.util.Collections;
import java.util.List;
import java.util.logging.Logger;
import pc.p;
import vd.b0;
import vd.j0;
import vd.w;
import xc.n;
import zc.c0;
import zc.f;
import zc.y;

/* JADX INFO: loaded from: classes3.dex */
public final class AndroidRemoteCacheDataSource implements CacheDataSource {
    private final CreateFile createFile;
    private final GetFileExtensionFromUrl getFileExtensionFromUrl;
    private final HttpClientProvider httpClientProvider;
    private final y ioDispatcher;

    /* JADX INFO: renamed from: com.unity3d.ads.core.data.datasource.AndroidRemoteCacheDataSource$getFile$2, reason: invalid class name */
    @e(c = "com.unity3d.ads.core.data.datasource.AndroidRemoteCacheDataSource$getFile$2", f = "AndroidRemoteCacheDataSource.kt", l = {51, 52}, m = "invokeSuspend")
    public static final class AnonymousClass2 extends i implements p<c0, d<? super CacheResult>, Object> {
        final /* synthetic */ File $cachePath;
        final /* synthetic */ String $fileName;
        final /* synthetic */ Integer $priority;
        final /* synthetic */ String $url;
        long J$0;
        private /* synthetic */ Object L$0;
        Object L$1;
        Object L$2;
        Object L$3;
        int label;
        final /* synthetic */ AndroidRemoteCacheDataSource this$0;

        /* JADX WARN: 'super' call moved to the top of the method (can break code semantics) */
        public AnonymousClass2(String str, AndroidRemoteCacheDataSource androidRemoteCacheDataSource, File file, String str2, Integer num, d<? super AnonymousClass2> dVar) {
            super(2, dVar);
            this.$url = str;
            this.this$0 = androidRemoteCacheDataSource;
            this.$cachePath = file;
            this.$fileName = str2;
            this.$priority = num;
        }

        @Override // ic.a
        public final d<r> create(Object obj, d<?> dVar) {
            AnonymousClass2 anonymousClass2 = new AnonymousClass2(this.$url, this.this$0, this.$cachePath, this.$fileName, this.$priority, dVar);
            anonymousClass2.L$0 = obj;
            return anonymousClass2;
        }

        @Override // pc.p
        public final Object invoke(c0 c0Var, d<? super CacheResult> dVar) {
            return ((AnonymousClass2) create(c0Var, dVar)).invokeSuspend(r.f5602a);
        }

        /* JADX WARN: Code duplicated, block: B:112:0x0269  */
        /* JADX WARN: Code duplicated, block: B:114:0x0273  */
        /* JADX WARN: Code duplicated, block: B:116:0x027b  */
        /* JADX WARN: Code duplicated, block: B:119:0x0289  */
        /* JADX WARN: Code duplicated, block: B:187:0x022d A[EDGE_INSN: B:187:0x022d->B:80:0x022d BREAK  A[LOOP:0: B:168:0x021b->B:77:0x0222], SYNTHETIC] */
        /* JADX WARN: Code duplicated, block: B:45:0x017e  */
        /* JADX WARN: Code duplicated, block: B:47:0x019f  */
        /* JADX WARN: Code duplicated, block: B:53:0x01c2  */
        /* JADX WARN: Code duplicated, block: B:57:0x01ca  */
        /* JADX WARN: Code duplicated, block: B:59:0x01cd  */
        /* JADX WARN: Code duplicated, block: B:67:0x01ea  */
        /* JADX WARN: Code duplicated, block: B:69:0x01ef  */
        /* JADX WARN: Code duplicated, block: B:71:0x0200  */
        /* JADX WARN: Code duplicated, block: B:77:0x0222 A[Catch: all -> 0x022a, LOOP:0: B:168:0x021b->B:77:0x0222, LOOP_END, TryCatch #5 {all -> 0x022a, blocks: (B:75:0x021b, B:77:0x0222, B:80:0x022d), top: B:168:0x021b, outer: #0 }] */
        /* JADX WARN: Instruction removed from duplicated block: B:45:0x017e, please report this as an issue */
        @Override // ic.a
        public final Object invokeSuspend(Object obj) throws IOException {
            c0 c0Var;
            long length;
            File fileInvoke;
            Object objInvoke;
            File file;
            HttpRequest httpRequest;
            Object objExecute;
            long j;
            File file2;
            HttpResponse httpResponse;
            List<String> list;
            String strM0;
            InputStream inputStream;
            Throwable th2;
            int i10;
            Object aVar;
            Throwable thA;
            Object aVar2;
            byte[] bArr;
            vd.y yVar;
            Throwable th3;
            b0 b0Var;
            int i11;
            String str;
            int i12 = this.label;
            long j10 = 0;
            a aVar3 = a.f23978a;
            if (i12 == 0) {
                l.a(obj);
                c0Var = (c0) this.L$0;
                String str2 = this.$url;
                if (str2 == null || str2.length() == 0) {
                    return new CacheResult.Failure(CacheError.MALFORMED_URL, CacheSource.REMOTE, null, 4, null);
                }
                File fileInvoke2 = this.this$0.createFile.invoke(this.$cachePath, this.$fileName + ".part");
                if (!fileInvoke2.exists()) {
                    fileInvoke2.createNewFile();
                }
                length = fileInvoke2.length();
                fileInvoke = this.this$0.createFile.invoke(this.$cachePath, this.$fileName + ".etag");
                File file3 = fileInvoke.exists() ? fileInvoke : null;
                String strA = file3 != null ? nc.d.A(file3) : null;
                c cVar = new c();
                if (length > 0) {
                    cVar.put(ne.f17051e, Collections.singletonList("bytes=" + length + '-'));
                }
                if (strA != null) {
                    cVar.put("If-Range", Collections.singletonList("\"" + strA + '\"'));
                }
                c cVarK = cVar.k();
                Integer num = this.$priority;
                HttpRequest httpRequest2 = new HttpRequest(this.$url, null, null, null, cVarK, null, null, null, null, 0, 0, 0, 0, false, null, null, num != null ? num.intValue() : NetworkUtil.UNAVAILABLE, 65518, null);
                HttpClientProvider httpClientProvider = this.this$0.httpClientProvider;
                this.L$0 = c0Var;
                this.L$1 = fileInvoke2;
                this.L$2 = fileInvoke;
                this.L$3 = httpRequest2;
                this.J$0 = length;
                this.label = 1;
                objInvoke = httpClientProvider.invoke(this);
                if (objInvoke != aVar3) {
                    file = fileInvoke2;
                    httpRequest = httpRequest2;
                }
                return aVar3;
            }
            if (i12 == 1) {
                length = this.J$0;
                httpRequest = (HttpRequest) this.L$3;
                File file4 = (File) this.L$2;
                file = (File) this.L$1;
                c0Var = (c0) this.L$0;
                l.a(obj);
                j10 = 0;
                fileInvoke = file4;
                objInvoke = obj;
            } else {
                if (i12 != 2) {
                    throw new IllegalStateException("call to 'resume' before 'invoke' with coroutine");
                }
                j = this.J$0;
                File file5 = (File) this.L$2;
                file2 = (File) this.L$1;
                l.a(obj);
                fileInvoke = file5;
                j10 = 0;
                objExecute = obj;
            }
            httpResponse = (HttpResponse) objExecute;
            if (!HttpResponseKt.isSuccessful(httpResponse)) {
                return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, new Exception("Request failed with status code " + httpResponse.getStatusCode()));
            }
            list = httpResponse.getHeaders().get("ETag");
            int i13 = 0;
            if (list != null || (str = (String) s.c0(list)) == null || (strM0 = n.m0(str, '\"')) == null) {
                strM0 = "";
            }
            if (strM0.length() <= 0) {
                strM0 = null;
            }
            if (strM0 != null) {
                nc.d.D(fileInvoke, strM0);
            }
            if (j > j10 && httpResponse.getStatusCode() == 200) {
                file2.delete();
                file2.createNewFile();
            }
            Object body = httpResponse.getBody();
            inputStream = body instanceof InputStream ? (InputStream) body : null;
            if (inputStream == null) {
                return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, new Exception("Response body is not an InputStream"));
            }
            try {
                bArr = new byte[8192];
                Logger logger = w.f35454a;
                yVar = new vd.y(new FileOutputStream(file2, true), new j0());
                try {
                    b0Var = new b0(yVar);
                    i10 = 0;
                    while (true) {
                        try {
                            try {
                                i11 = inputStream.read(bArr);
                                if (i11 != -1) {
                                    break;
                                }
                                b0Var.o(0, bArr, i11);
                                b0Var.flush();
                                i10 += i11;
                            } catch (Throwable th4) {
                                th3 = th4;
                                i13 = i10;
                                try {
                                    throw th3;
                                } catch (Throwable th5) {
                                    jd.a.c(yVar, th3);
                                    throw th5;
                                }
                            }
                        } catch (Throwable th6) {
                            try {
                                throw th6;
                            } catch (Throwable th7) {
                                jd.a.c(b0Var, th6);
                                throw th7;
                            }
                        }
                    }
                    r rVar = r.f5602a;
                    b0Var.close();
                    try {
                        yVar.close();
                        try {
                            inputStream.close();
                            aVar = r.f5602a;
                        } catch (Throwable th8) {
                            th = th8;
                            aVar = new k.a(th);
                        }
                        thA = k.a(aVar);
                        if (thA != null) {
                            return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, thA);
                        }
                        if (httpResponse.getStatusCode() == 206 ? !(httpResponse.getContentSize() == -1 ? file2.length() <= j10 : file2.length() != httpResponse.getContentSize()) : file2.length() == httpResponse.getContentSize() + j) {
                            File file6 = new File(this.$cachePath, this.$fileName);
                            try {
                                if (file6.exists() && !file6.delete()) {
                                    throw new IllegalStateException("Final file exists and could not be deleted before overwriting");
                                }
                                if (!file2.renameTo(file6)) {
                                    throw new IllegalStateException("Could not rename temporary file to final file");
                                }
                                if (fileInvoke.exists() && !fileInvoke.delete()) {
                                    throw new IllegalStateException("Could not delete Etag file after successful download");
                                }
                                aVar2 = r.f5602a;
                                Throwable thA2 = k.a(aVar2);
                                if (thA2 != null) {
                                    return new CacheResult.Failure(CacheError.FILE_STATE_WRONG, CacheSource.REMOTE, thA2);
                                }
                                String str3 = this.$url;
                                String str4 = this.$fileName;
                                String strInvoke = this.this$0.getFileExtensionFromUrl.invoke(this.$url);
                                String str5 = strInvoke == null ? "" : strInvoke;
                                long j11 = i10;
                                String protocol = httpResponse.getProtocol();
                                Integer num2 = this.$priority;
                                return new CacheResult.Success(new CachedFile(str3, str4, file6, str5, j11, protocol, num2 != null ? num2.intValue() : NetworkUtil.UNAVAILABLE), CacheSource.REMOTE);
                            } catch (Throwable th9) {
                                aVar2 = new k.a(th9);
                            }
                        }
                    } catch (Throwable th10) {
                        th2 = th10;
                        i13 = i10;
                        try {
                            throw th2;
                        } catch (Throwable th11) {
                            try {
                                jd.a.c(inputStream, th2);
                                throw th11;
                            } catch (Throwable th12) {
                                th = th12;
                                i10 = i13;
                                aVar = new k.a(th);
                                thA = k.a(aVar);
                                if (thA != null) {
                                    return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, thA);
                                }
                                return httpResponse.getStatusCode() == 206 ? new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, null, 4, null) : new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, null, 4, null);
                            }
                        }
                    }
                } catch (Throwable th13) {
                    th3 = th13;
                }
            } catch (Throwable th14) {
                th2 = th14;
            }
            this.L$0 = c0Var;
            this.L$1 = file;
            this.L$2 = fileInvoke;
            this.L$3 = null;
            this.J$0 = length;
            this.label = 2;
            objExecute = ((HttpClient) objInvoke).execute(httpRequest, true, this);
            if (objExecute != aVar3) {
                j = length;
                file2 = file;
                httpResponse = (HttpResponse) objExecute;
                if (!HttpResponseKt.isSuccessful(httpResponse)) {
                    return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, new Exception("Request failed with status code " + httpResponse.getStatusCode()));
                }
                list = httpResponse.getHeaders().get("ETag");
                int i14 = 0;
                if (list != null) {
                    strM0 = "";
                } else {
                    strM0 = "";
                }
                if (strM0.length() <= 0) {
                    strM0 = null;
                }
                if (strM0 != null) {
                    nc.d.D(fileInvoke, strM0);
                }
                if (j > j10) {
                    file2.delete();
                    file2.createNewFile();
                }
                Object body2 = httpResponse.getBody();
                if (body2 instanceof InputStream) {
                }
                if (inputStream == null) {
                    return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, new Exception("Response body is not an InputStream"));
                }
                bArr = new byte[8192];
                Logger logger2 = w.f35454a;
                yVar = new vd.y(new FileOutputStream(file2, true), new j0());
                b0Var = new b0(yVar);
                i10 = 0;
                while (true) {
                    i11 = inputStream.read(bArr);
                    if (i11 != -1) {
                        break;
                        break;
                    }
                    b0Var.o(0, bArr, i11);
                    b0Var.flush();
                    i10 += i11;
                    throw th2;
                }
                r rVar2 = r.f5602a;
                b0Var.close();
                yVar.close();
                inputStream.close();
                aVar = r.f5602a;
                thA = k.a(aVar);
                if (thA != null) {
                    return new CacheResult.Failure(CacheError.NETWORK_ERROR, CacheSource.REMOTE, thA);
                }
                if (httpResponse.getStatusCode() == 206) {
                }
            }
            return aVar3;
        }
    }

    public AndroidRemoteCacheDataSource(y yVar, CreateFile createFile, GetFileExtensionFromUrl getFileExtensionFromUrl, HttpClientProvider httpClientProvider) {
        this.ioDispatcher = yVar;
        this.createFile = createFile;
        this.getFileExtensionFromUrl = getFileExtensionFromUrl;
        this.httpClientProvider = httpClientProvider;
    }

    @Override // com.unity3d.ads.core.data.datasource.CacheDataSource
    public Object getFile(File file, String str, String str2, Integer num, d<? super CacheResult> dVar) {
        return f.d(this.ioDispatcher, new AnonymousClass2(str2, this, file, str, num, null), dVar);
    }
}
