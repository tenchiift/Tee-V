package com.unity3d.services.core.cache;

import a0.g;
import android.os.Bundle;
import android.os.Handler;
import android.os.Message;
import android.os.SystemClock;
import com.unity3d.services.core.api.Request;
import com.unity3d.services.core.device.Device;
import com.unity3d.services.core.log.DeviceLog;
import com.unity3d.services.core.request.IWebRequestProgressListener;
import com.unity3d.services.core.request.NetworkIOException;
import com.unity3d.services.core.request.WebRequest;
import java.io.File;
import java.io.FileNotFoundException;
import java.io.FileOutputStream;
import java.io.IOException;
import java.net.MalformedURLException;
import java.util.Arrays;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes3.dex */
class CacheThreadHandler extends Handler {
    private WebRequest _currentRequest = null;
    private boolean _canceled = false;
    private boolean _active = false;

    /* JADX WARN: Code duplicated, block: B:139:0x0313 A[EXC_TOP_SPLITTER, SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:152:? A[SYNTHETIC] */
    /* JADX WARN: Multi-variable type inference failed */
    /* JADX WARN: Type inference failed for: r15v0 */
    /* JADX WARN: Type inference failed for: r15v1 */
    /* JADX WARN: Type inference failed for: r15v10, types: [com.unity3d.services.core.request.WebRequest] */
    /* JADX WARN: Type inference failed for: r15v16 */
    /* JADX WARN: Type inference failed for: r15v35 */
    /* JADX WARN: Type inference failed for: r15v36 */
    /* JADX WARN: Type inference failed for: r15v37 */
    /* JADX WARN: Type inference failed for: r15v38 */
    /* JADX WARN: Type inference failed for: r15v39 */
    /* JADX WARN: Type inference failed for: r15v40 */
    /* JADX WARN: Type inference failed for: r15v41 */
    /* JADX WARN: Type inference failed for: r15v42 */
    /* JADX WARN: Type inference failed for: r15v43 */
    /* JADX WARN: Type inference failed for: r15v44 */
    /* JADX WARN: Type inference failed for: r15v45 */
    /* JADX WARN: Type inference failed for: r15v46 */
    /* JADX WARN: Type inference failed for: r15v47 */
    /* JADX WARN: Type inference failed for: r15v48 */
    /* JADX WARN: Type inference failed for: r15v49 */
    /* JADX WARN: Type inference failed for: r15v50 */
    /* JADX WARN: Type inference failed for: r15v51 */
    /* JADX WARN: Type inference failed for: r15v52 */
    /* JADX WARN: Type inference failed for: r15v64 */
    /* JADX WARN: Type inference failed for: r15v65 */
    /* JADX WARN: Type inference failed for: r15v8 */
    /* JADX WARN: Type inference failed for: r15v9 */
    /* JADX WARN: Type inference failed for: r20v0, types: [com.unity3d.services.core.cache.CacheThreadHandler] */
    /* JADX WARN: Type inference failed for: r22v0, types: [java.lang.String] */
    /* JADX WARN: Type inference failed for: r22v1 */
    /* JADX WARN: Type inference failed for: r22v10 */
    /* JADX WARN: Type inference failed for: r22v16 */
    /* JADX WARN: Type inference failed for: r22v41 */
    /* JADX WARN: Type inference failed for: r22v42 */
    /* JADX WARN: Type inference failed for: r22v43 */
    /* JADX WARN: Type inference failed for: r22v44 */
    /* JADX WARN: Type inference failed for: r22v45 */
    /* JADX WARN: Type inference failed for: r22v46 */
    /* JADX WARN: Type inference failed for: r22v47 */
    /* JADX WARN: Type inference failed for: r22v48 */
    /* JADX WARN: Type inference failed for: r22v49 */
    /* JADX WARN: Type inference failed for: r22v50 */
    /* JADX WARN: Type inference failed for: r22v51 */
    /* JADX WARN: Type inference failed for: r22v52 */
    /* JADX WARN: Type inference failed for: r22v53 */
    /* JADX WARN: Type inference failed for: r22v54 */
    /* JADX WARN: Type inference failed for: r22v55 */
    /* JADX WARN: Type inference failed for: r22v56 */
    /* JADX WARN: Type inference failed for: r22v57 */
    /* JADX WARN: Type inference failed for: r22v58 */
    /* JADX WARN: Type inference failed for: r22v64 */
    /* JADX WARN: Type inference failed for: r22v65 */
    /* JADX WARN: Type inference failed for: r22v8 */
    /* JADX WARN: Type inference failed for: r22v9 */
    /* JADX WARN: Type inference failed for: r3v10 */
    /* JADX WARN: Type inference failed for: r3v11 */
    /* JADX WARN: Type inference failed for: r3v12, types: [int] */
    /* JADX WARN: Type inference failed for: r3v2 */
    /* JADX WARN: Type inference failed for: r3v24 */
    /* JADX WARN: Type inference failed for: r3v3 */
    /* JADX WARN: Type inference failed for: r3v51 */
    /* JADX WARN: Type inference failed for: r3v52 */
    /* JADX WARN: Type inference failed for: r3v53 */
    /* JADX WARN: Type inference failed for: r3v54 */
    /* JADX WARN: Type inference failed for: r3v55 */
    /* JADX WARN: Type inference failed for: r3v56 */
    /* JADX WARN: Type inference failed for: r3v57 */
    /* JADX WARN: Type inference failed for: r3v58 */
    /* JADX WARN: Type inference failed for: r3v59 */
    /* JADX WARN: Type inference failed for: r3v60 */
    /* JADX WARN: Type inference failed for: r3v61 */
    /* JADX WARN: Type inference failed for: r3v62 */
    /* JADX WARN: Type inference failed for: r3v63 */
    /* JADX WARN: Type inference failed for: r3v64 */
    /* JADX WARN: Type inference failed for: r3v65 */
    /* JADX WARN: Type inference failed for: r3v66 */
    /* JADX WARN: Type inference failed for: r3v67 */
    /* JADX WARN: Type inference failed for: r3v68 */
    /* JADX WARN: Type inference failed for: r3v74 */
    /* JADX WARN: Type inference failed for: r3v75 */
    /* JADX WARN: Type inference failed for: r5v0, types: [java.io.File] */
    /* JADX WARN: Type inference failed for: r5v1 */
    /* JADX WARN: Type inference failed for: r5v10 */
    /* JADX WARN: Type inference failed for: r5v11, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v12, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v13, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v14, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v15, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v16 */
    /* JADX WARN: Type inference failed for: r5v17, types: [boolean] */
    /* JADX WARN: Type inference failed for: r5v2 */
    /* JADX WARN: Type inference failed for: r5v3 */
    /* JADX WARN: Type inference failed for: r5v4 */
    /* JADX WARN: Type inference failed for: r5v41 */
    /* JADX WARN: Type inference failed for: r5v42 */
    /* JADX WARN: Type inference failed for: r5v43 */
    /* JADX WARN: Type inference failed for: r5v44 */
    /* JADX WARN: Type inference failed for: r5v45 */
    /* JADX WARN: Type inference failed for: r5v46 */
    /* JADX WARN: Type inference failed for: r5v47 */
    /* JADX WARN: Type inference failed for: r5v48 */
    /* JADX WARN: Type inference failed for: r5v49 */
    /* JADX WARN: Type inference failed for: r5v5 */
    /* JADX WARN: Type inference failed for: r5v50 */
    /* JADX WARN: Type inference failed for: r5v51 */
    /* JADX WARN: Type inference failed for: r5v52 */
    /* JADX WARN: Type inference failed for: r5v53 */
    /* JADX WARN: Type inference failed for: r5v54 */
    /* JADX WARN: Type inference failed for: r5v55 */
    /* JADX WARN: Type inference failed for: r5v56 */
    /* JADX WARN: Type inference failed for: r5v57 */
    /* JADX WARN: Type inference failed for: r5v58 */
    /* JADX WARN: Type inference failed for: r5v59 */
    /* JADX WARN: Type inference failed for: r5v6 */
    /* JADX WARN: Type inference failed for: r5v60 */
    /* JADX WARN: Type inference failed for: r5v61 */
    /* JADX WARN: Type inference failed for: r5v62 */
    /* JADX WARN: Type inference failed for: r5v63 */
    /* JADX WARN: Type inference failed for: r5v64 */
    /* JADX WARN: Type inference failed for: r5v65 */
    /* JADX WARN: Type inference failed for: r5v66 */
    /* JADX WARN: Type inference failed for: r5v7 */
    /* JADX WARN: Type inference failed for: r5v8 */
    /* JADX WARN: Type inference failed for: r5v9 */
    private void downloadFile(String str, String str2, int i10, int i11, final int i12, HashMap<String, List<String>> map, boolean z10, final CacheEventSender cacheEventSender) throws Throwable {
        char c10;
        WebRequest webRequest;
        char c11;
        int i13;
        ?? r10;
        WebRequest webRequest2;
        char c12;
        int i14;
        ?? r11;
        WebRequest webRequest3;
        char c13;
        int i15;
        ?? r12;
        WebRequest webRequest4;
        char c14;
        int i16;
        ?? r13;
        WebRequest webRequest5;
        char c15;
        int i17;
        ?? r14;
        WebRequest webRequest6;
        char c16;
        int i18;
        ?? r15;
        Throwable th2;
        ?? r22;
        ?? r16;
        ?? r17;
        int i19;
        WebRequest webRequest7;
        FileOutputStream fileOutputStream;
        char c17;
        char c18;
        boolean z11;
        WebRequest webRequest8;
        char c19;
        int i20;
        boolean z12;
        WebRequest webRequest9;
        char c20;
        int i21;
        boolean z13;
        WebRequest webRequest10;
        char c21;
        int i22;
        boolean z14;
        WebRequest webRequest11;
        char c22;
        int i23;
        boolean z15;
        WebRequest webRequest12;
        char c23;
        int i24;
        boolean z16;
        WebRequest webRequest13;
        char c24;
        int i25;
        boolean z17;
        if (this._canceled || str == null || str2 == 0) {
            return;
        }
        final ?? file = new File((String) str2);
        if (z10) {
            StringBuilder sbF = g.f("Unity Ads cache: resuming download ", str, " to ", str2, " at ");
            sbF.append(file.length());
            sbF.append(" bytes");
            DeviceLog.debug(sbF.toString());
        } else {
            DeviceLog.debug("Unity Ads cache: start downloading " + str + " to " + ((String) str2));
        }
        ?? r18 = 2;
        ?? r19 = 1;
        if (!Device.isActiveNetworkConnected()) {
            DeviceLog.debug("Unity Ads cache: download cancelled, no internet connection available");
            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_ERROR, CacheError.NO_INTERNET, str);
            return;
        }
        this._active = true;
        long jElapsedRealtime = SystemClock.elapsedRealtime();
        FileOutputStream fileOutputStream2 = null;
        try {
            try {
                FileOutputStream fileOutputStream3 = new FileOutputStream((File) file, z10);
                try {
                    WebRequest webRequest14 = getWebRequest(str, i10, i11, map);
                    this._currentRequest = webRequest14;
                    webRequest14.setProgressListener(new IWebRequestProgressListener() { // from class: com.unity3d.services.core.cache.CacheThreadHandler.1
                        private long lastProgressEventTime = System.currentTimeMillis();

                        @Override // com.unity3d.services.core.request.IWebRequestProgressListener
                        public void onRequestProgress(String str3, long j, long j10) {
                            if (i12 <= 0 || System.currentTimeMillis() - this.lastProgressEventTime <= i12) {
                                return;
                            }
                            this.lastProgressEventTime = System.currentTimeMillis();
                            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_PROGRESS, str3, Long.valueOf(j), Long.valueOf(j10));
                        }

                        @Override // com.unity3d.services.core.request.IWebRequestProgressListener
                        public void onRequestStart(String str3, long j, int i26, Map<String, List<String>> map2) {
                            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_STARTED, str3, Long.valueOf(file.length()), Long.valueOf(file.length() + j), Integer.valueOf(i26), Request.getResponseHeadersMap(map2));
                        }
                    });
                    long jMakeStreamRequest = this._currentRequest.makeStreamRequest(fileOutputStream3);
                    this._active = false;
                    fileOutputStream = fileOutputStream3;
                    WebRequest webRequest15 = null;
                    c17 = 2;
                    c24 = 2;
                    c23 = 2;
                    c21 = 2;
                    c20 = 2;
                    c22 = 2;
                    c19 = 2;
                    c10 = 1;
                    try {
                        postProcessDownload(jElapsedRealtime, str, file, jMakeStreamRequest, this._currentRequest.getContentLength(), this._currentRequest.isCanceled(), this._currentRequest.getResponseCode(), this._currentRequest.getResponseHeaders(), cacheEventSender);
                        this._currentRequest = null;
                        try {
                            fileOutputStream.close();
                        } catch (Exception e10) {
                            DeviceLog.exception("Error closing stream", e10);
                            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_ERROR, CacheError.FILE_IO_ERROR, str, e10.getMessage());
                        }
                    } catch (NetworkIOException e11) {
                        e = e11;
                        i25 = 3;
                        z17 = false;
                        webRequest13 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i18 = i25;
                        r15 = z17;
                        webRequest6 = webRequest13;
                        c16 = c24;
                        DeviceLog.exception("Network error", e);
                        this._active = r15;
                        CacheEvent cacheEvent = CacheEvent.DOWNLOAD_ERROR;
                        String message = e.getMessage();
                        Object[] objArr = new Object[i18];
                        objArr[r15] = CacheError.NETWORK_ERROR;
                        objArr[c10] = str;
                        objArr[c16] = message;
                        cacheEventSender.sendEvent(cacheEvent, objArr);
                        this._currentRequest = webRequest6;
                        r19 = i18;
                        file = r15;
                        r18 = webRequest6;
                        str2 = c16;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i18;
                                file = r15;
                                r18 = webRequest6;
                                str2 = c16;
                            } catch (Exception e12) {
                                DeviceLog.exception("Error closing stream", e12);
                                CacheEvent cacheEvent2 = CacheEvent.DOWNLOAD_ERROR;
                                String message2 = e12.getMessage();
                                Object[] objArr2 = new Object[i18];
                                objArr2[r15] = CacheError.FILE_IO_ERROR;
                                objArr2[c10] = str;
                                objArr2[c16] = message2;
                                cacheEventSender.sendEvent(cacheEvent2, objArr2);
                                r19 = objArr2;
                                file = r15;
                                r18 = webRequest6;
                                str2 = c16;
                            }
                        }
                    } catch (FileNotFoundException e13) {
                        e = e13;
                        i24 = 3;
                        z16 = false;
                        webRequest12 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i17 = i24;
                        r14 = z16;
                        webRequest5 = webRequest12;
                        c15 = c23;
                        DeviceLog.exception("Couldn't create target file", e);
                        this._active = r14;
                        CacheEvent cacheEvent3 = CacheEvent.DOWNLOAD_ERROR;
                        String message3 = e.getMessage();
                        Object[] objArr3 = new Object[i17];
                        objArr3[r14] = CacheError.FILE_IO_ERROR;
                        objArr3[c10] = str;
                        objArr3[c15] = message3;
                        cacheEventSender.sendEvent(cacheEvent3, objArr3);
                        this._currentRequest = webRequest5;
                        r19 = i17;
                        file = r14;
                        r18 = webRequest5;
                        str2 = c15;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i17;
                                file = r14;
                                r18 = webRequest5;
                                str2 = c15;
                            } catch (Exception e14) {
                                DeviceLog.exception("Error closing stream", e14);
                                CacheEvent cacheEvent4 = CacheEvent.DOWNLOAD_ERROR;
                                String message4 = e14.getMessage();
                                Object[] objArr4 = new Object[i17];
                                objArr4[r14] = CacheError.FILE_IO_ERROR;
                                objArr4[c10] = str;
                                objArr4[c15] = message4;
                                cacheEventSender.sendEvent(cacheEvent4, objArr4);
                                r19 = objArr4;
                                file = r14;
                                r18 = webRequest5;
                                str2 = c15;
                            }
                        }
                    } catch (IllegalStateException e15) {
                        e = e15;
                        i22 = 3;
                        z14 = false;
                        webRequest10 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i14 = i22;
                        r11 = z14;
                        webRequest2 = webRequest10;
                        c12 = c21;
                        DeviceLog.exception("Illegal state", e);
                        this._active = r11;
                        CacheEvent cacheEvent5 = CacheEvent.DOWNLOAD_ERROR;
                        String message5 = e.getMessage();
                        Object[] objArr5 = new Object[i14];
                        objArr5[r11] = CacheError.ILLEGAL_STATE;
                        objArr5[c10] = str;
                        objArr5[c12] = message5;
                        cacheEventSender.sendEvent(cacheEvent5, objArr5);
                        this._currentRequest = webRequest2;
                        r19 = i14;
                        file = r11;
                        r18 = webRequest2;
                        str2 = c12;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i14;
                                file = r11;
                                r18 = webRequest2;
                                str2 = c12;
                            } catch (Exception e16) {
                                DeviceLog.exception("Error closing stream", e16);
                                CacheEvent cacheEvent6 = CacheEvent.DOWNLOAD_ERROR;
                                String message6 = e16.getMessage();
                                Object[] objArr6 = new Object[i14];
                                objArr6[r11] = CacheError.FILE_IO_ERROR;
                                objArr6[c10] = str;
                                objArr6[c12] = message6;
                                cacheEventSender.sendEvent(cacheEvent6, objArr6);
                                r19 = objArr6;
                                file = r11;
                                r18 = webRequest2;
                                str2 = c12;
                            }
                        }
                    } catch (MalformedURLException e17) {
                        e = e17;
                        i21 = 3;
                        z13 = false;
                        webRequest9 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i16 = i21;
                        r13 = z13;
                        webRequest4 = webRequest9;
                        c14 = c20;
                        DeviceLog.exception("Malformed URL", e);
                        this._active = r13;
                        CacheEvent cacheEvent7 = CacheEvent.DOWNLOAD_ERROR;
                        String message7 = e.getMessage();
                        Object[] objArr7 = new Object[i16];
                        objArr7[r13] = CacheError.MALFORMED_URL;
                        objArr7[c10] = str;
                        objArr7[c14] = message7;
                        cacheEventSender.sendEvent(cacheEvent7, objArr7);
                        this._currentRequest = webRequest4;
                        r19 = i16;
                        file = r13;
                        r18 = webRequest4;
                        str2 = c14;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i16;
                                file = r13;
                                r18 = webRequest4;
                                str2 = c14;
                            } catch (Exception e18) {
                                DeviceLog.exception("Error closing stream", e18);
                                CacheEvent cacheEvent8 = CacheEvent.DOWNLOAD_ERROR;
                                String message8 = e18.getMessage();
                                Object[] objArr8 = new Object[i16];
                                objArr8[r13] = CacheError.FILE_IO_ERROR;
                                objArr8[c10] = str;
                                objArr8[c14] = message8;
                                cacheEventSender.sendEvent(cacheEvent8, objArr8);
                                r19 = objArr8;
                                file = r13;
                                r18 = webRequest4;
                                str2 = c14;
                            }
                        }
                    } catch (IOException e19) {
                        e = e19;
                        i23 = 3;
                        z15 = false;
                        webRequest11 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i15 = i23;
                        r12 = z15;
                        webRequest3 = webRequest11;
                        c13 = c22;
                        DeviceLog.exception("Couldn't request stream", e);
                        this._active = r12;
                        CacheEvent cacheEvent9 = CacheEvent.DOWNLOAD_ERROR;
                        String message9 = e.getMessage();
                        Object[] objArr9 = new Object[i15];
                        objArr9[r12] = CacheError.FILE_IO_ERROR;
                        objArr9[c10] = str;
                        objArr9[c13] = message9;
                        cacheEventSender.sendEvent(cacheEvent9, objArr9);
                        this._currentRequest = webRequest3;
                        r19 = i15;
                        file = r12;
                        r18 = webRequest3;
                        str2 = c13;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i15;
                                file = r12;
                                r18 = webRequest3;
                                str2 = c13;
                            } catch (Exception e20) {
                                DeviceLog.exception("Error closing stream", e20);
                                CacheEvent cacheEvent10 = CacheEvent.DOWNLOAD_ERROR;
                                String message10 = e20.getMessage();
                                Object[] objArr10 = new Object[i15];
                                objArr10[r12] = CacheError.FILE_IO_ERROR;
                                objArr10[c10] = str;
                                objArr10[c13] = message10;
                                cacheEventSender.sendEvent(cacheEvent10, objArr10);
                                r19 = objArr10;
                                file = r12;
                                r18 = webRequest3;
                                str2 = c13;
                            }
                        }
                    } catch (Exception e21) {
                        e = e21;
                        i20 = 3;
                        z12 = false;
                        webRequest8 = webRequest15;
                        fileOutputStream2 = fileOutputStream;
                        i13 = i20;
                        r10 = z12;
                        webRequest = webRequest8;
                        c11 = c19;
                        DeviceLog.exception("Unknown error", e);
                        this._active = r10;
                        CacheEvent cacheEvent11 = CacheEvent.DOWNLOAD_ERROR;
                        String message11 = e.getMessage();
                        Object[] objArr11 = new Object[i13];
                        objArr11[r10] = CacheError.UNKNOWN_ERROR;
                        objArr11[c10] = str;
                        objArr11[c11] = message11;
                        cacheEventSender.sendEvent(cacheEvent11, objArr11);
                        this._currentRequest = webRequest;
                        r19 = i13;
                        file = r10;
                        r18 = webRequest;
                        str2 = c11;
                        if (fileOutputStream2 != null) {
                            try {
                                fileOutputStream2.close();
                                r19 = i13;
                                file = r10;
                                r18 = webRequest;
                                str2 = c11;
                            } catch (Exception e22) {
                                DeviceLog.exception("Error closing stream", e22);
                                CacheEvent cacheEvent12 = CacheEvent.DOWNLOAD_ERROR;
                                String message12 = e22.getMessage();
                                Object[] objArr12 = new Object[i13];
                                objArr12[r10] = CacheError.FILE_IO_ERROR;
                                objArr12[c10] = str;
                                objArr12[c11] = message12;
                                cacheEventSender.sendEvent(cacheEvent12, objArr12);
                                r19 = objArr12;
                                file = r10;
                                r18 = webRequest;
                                str2 = c11;
                            }
                        }
                    } catch (Throwable th3) {
                        th = th3;
                        c18 = 3;
                        z11 = false;
                        webRequest7 = webRequest15;
                        th2 = th;
                        fileOutputStream2 = fileOutputStream;
                        i19 = c18;
                        r17 = z11;
                        r16 = webRequest7;
                        r22 = c17;
                        this._currentRequest = r16;
                        if (fileOutputStream2 == null) {
                            throw th2;
                        }
                        try {
                            fileOutputStream2.close();
                            throw th2;
                        } catch (Exception e23) {
                            DeviceLog.exception("Error closing stream", e23);
                            CacheEvent cacheEvent13 = CacheEvent.DOWNLOAD_ERROR;
                            String message13 = e23.getMessage();
                            Object[] objArr13 = new Object[i19];
                            objArr13[r17] = CacheError.FILE_IO_ERROR;
                            objArr13[c10] = str;
                            objArr13[r22] = message13;
                            cacheEventSender.sendEvent(cacheEvent13, objArr13);
                            throw th2;
                        }
                    }
                } catch (NetworkIOException e24) {
                    e = e24;
                    webRequest13 = null;
                    fileOutputStream = fileOutputStream3;
                    c24 = 2;
                    i25 = 3;
                    z17 = false;
                    c10 = 1;
                } catch (FileNotFoundException e25) {
                    e = e25;
                    webRequest12 = null;
                    fileOutputStream = fileOutputStream3;
                    c23 = 2;
                    i24 = 3;
                    z16 = false;
                    c10 = 1;
                } catch (IOException e26) {
                    e = e26;
                    webRequest11 = null;
                    fileOutputStream = fileOutputStream3;
                    c22 = 2;
                    i23 = 3;
                    z15 = false;
                    c10 = 1;
                } catch (IllegalStateException e27) {
                    e = e27;
                    webRequest10 = null;
                    fileOutputStream = fileOutputStream3;
                    c21 = 2;
                    i22 = 3;
                    z14 = false;
                    c10 = 1;
                } catch (MalformedURLException e28) {
                    e = e28;
                    webRequest9 = null;
                    fileOutputStream = fileOutputStream3;
                    c20 = 2;
                    i21 = 3;
                    z13 = false;
                    c10 = 1;
                } catch (Exception e29) {
                    e = e29;
                    webRequest8 = null;
                    fileOutputStream = fileOutputStream3;
                    c19 = 2;
                    i20 = 3;
                    z12 = false;
                    c10 = 1;
                } catch (Throwable th4) {
                    th = th4;
                    webRequest7 = null;
                    fileOutputStream = fileOutputStream3;
                    c17 = 2;
                    c18 = 3;
                    z11 = false;
                    c10 = 1;
                }
            } catch (Throwable th5) {
                th = th5;
                th2 = th;
                i19 = r19;
                r17 = file;
                r16 = r18;
                r22 = str2;
                this._currentRequest = r16;
                if (fileOutputStream2 == null) {
                    throw th2;
                }
                fileOutputStream2.close();
                throw th2;
            }
        } catch (NetworkIOException e30) {
            e = e30;
            webRequest6 = null;
            c16 = 2;
            i18 = 3;
            r15 = 0;
            c10 = 1;
        } catch (FileNotFoundException e31) {
            e = e31;
            webRequest5 = null;
            c15 = 2;
            i17 = 3;
            r14 = 0;
            c10 = 1;
        } catch (MalformedURLException e32) {
            e = e32;
            webRequest4 = null;
            c14 = 2;
            i16 = 3;
            r13 = 0;
            c10 = 1;
        } catch (IOException e33) {
            e = e33;
            webRequest3 = null;
            c13 = 2;
            i15 = 3;
            r12 = 0;
            c10 = 1;
        } catch (IllegalStateException e34) {
            e = e34;
            webRequest2 = null;
            c12 = 2;
            i14 = 3;
            r11 = 0;
            c10 = 1;
        } catch (Exception e35) {
            e = e35;
            webRequest = null;
            c11 = 2;
            i13 = 3;
            r10 = 0;
            c10 = 1;
        } catch (Throwable th6) {
            th = th6;
            r18 = 0;
            str2 = 2;
            r19 = 3;
            file = 0;
            c10 = 1;
            th2 = th;
            i19 = r19;
            r17 = file;
            r16 = r18;
            r22 = str2;
            this._currentRequest = r16;
            if (fileOutputStream2 == null) {
                throw th2;
            }
            fileOutputStream2.close();
            throw th2;
        }
    }

    private WebRequest getWebRequest(String str, int i10, int i11, HashMap<String, List<String>> map) throws MalformedURLException {
        HashMap map2 = new HashMap();
        if (map != null) {
            map2.putAll(map);
        }
        return new WebRequest(str, "GET", map2, i10, i11);
    }

    private void postProcessDownload(long j, String str, File file, long j10, long j11, boolean z10, int i10, Map<String, List<String>> map, CacheEventSender cacheEventSender) {
        long jElapsedRealtime = SystemClock.elapsedRealtime() - j;
        if (!file.setReadable(true, false)) {
            DeviceLog.debug("Unity Ads cache: could not set file readable!");
        }
        if (z10) {
            DeviceLog.debug("Unity Ads cache: downloading of " + str + " stopped");
            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_STOPPED, str, Long.valueOf(j10), Long.valueOf(j11), Long.valueOf(jElapsedRealtime), Integer.valueOf(i10), Request.getResponseHeadersMap(map));
            return;
        }
        DeviceLog.debug("Unity Ads cache: File " + file.getName() + " of " + j10 + " bytes downloaded in " + jElapsedRealtime + "ms");
        cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_END, str, Long.valueOf(j10), Long.valueOf(j11), Long.valueOf(jElapsedRealtime), Integer.valueOf(i10), Request.getResponseHeadersMap(map));
    }

    @Override // android.os.Handler
    public void handleMessage(Message message) throws Throwable {
        HashMap<String, List<String>> map;
        Bundle data = message.getData();
        String string = data.getString("source");
        data.remove("source");
        String string2 = data.getString("target");
        data.remove("target");
        int i10 = data.getInt("connectTimeout");
        data.remove("connectTimeout");
        int i11 = data.getInt("readTimeout");
        data.remove("readTimeout");
        int i12 = data.getInt("progressInterval");
        data.remove("progressInterval");
        boolean z10 = data.getBoolean("append", false);
        data.remove("append");
        CacheEventSender cacheEventSender = (CacheEventSender) data.getSerializable("cacheEventSender");
        data.remove("cacheEventSender");
        if (data.size() > 0) {
            DeviceLog.debug("There are headers left in data, reading them");
            map = new HashMap<>();
            for (String str : data.keySet()) {
                map.put(str, Arrays.asList(data.getStringArray(str)));
            }
        } else {
            map = null;
        }
        HashMap<String, List<String>> map2 = map;
        File file = new File(string2);
        if ((z10 && !file.exists()) || (!z10 && file.exists())) {
            this._active = false;
            cacheEventSender.sendEvent(CacheEvent.DOWNLOAD_ERROR, CacheError.FILE_STATE_WRONG, string, string2, Boolean.valueOf(z10), Boolean.valueOf(file.exists()));
        } else {
            if (message.what != 1) {
                return;
            }
            downloadFile(string, string2, i10, i11, i12, map2, z10, cacheEventSender);
        }
    }

    public boolean isActive() {
        return this._active;
    }

    public void setCancelStatus(boolean z10) {
        WebRequest webRequest;
        this._canceled = z10;
        if (!z10 || (webRequest = this._currentRequest) == null) {
            return;
        }
        this._active = false;
        webRequest.cancel();
    }
}
