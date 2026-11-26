package okhttp3.internal.http;

import androidx.appcompat.app.q;
import com.huawei.hms.framework.common.ContainerUtils;
import dc.v;
import java.io.EOFException;
import java.util.ArrayList;
import java.util.Collections;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import okhttp3.Challenge;
import okhttp3.Cookie;
import okhttp3.CookieJar;
import okhttp3.Headers;
import okhttp3.HttpUrl;
import okhttp3.Response;
import okhttp3.internal.Util;
import okhttp3.internal.platform.Platform;
import vd.e;
import vd.h;
import xc.a;
import xc.l;

/* JADX INFO: loaded from: classes3.dex */
public final class HttpHeaders {
    private static final h QUOTED_STRING_DELIMITERS;
    private static final h TOKEN_DELIMITERS;

    static {
        h hVar = new h("\"\\".getBytes(a.f36811b));
        hVar.f35417c = "\"\\";
        QUOTED_STRING_DELIMITERS = hVar;
        h hVar2 = new h("\t ,=".getBytes(a.f36811b));
        hVar2.f35417c = "\t ,=";
        TOKEN_DELIMITERS = hVar2;
    }

    public static final boolean hasBody(Response response) {
        return promisesBody(response);
    }

    public static final List<Challenge> parseChallenges(Headers headers, String str) {
        ArrayList arrayList = new ArrayList();
        int size = headers.size();
        for (int i10 = 0; i10 < size; i10++) {
            if (l.r(str, headers.name(i10))) {
                e eVar = new e();
                eVar.F(headers.value(i10));
                try {
                    readChallengeHeader(eVar, arrayList);
                } catch (EOFException e10) {
                    Platform.Companion.get().log("Unable to parse challenge", 5, e10);
                }
            }
        }
        return arrayList;
    }

    public static final boolean promisesBody(Response response) {
        if (kotlin.jvm.internal.l.a(response.request().method(), "HEAD")) {
            return false;
        }
        int iCode = response.code();
        return (((iCode >= 100 && iCode < 200) || iCode == 204 || iCode == 304) && Util.headersContentLength(response) == -1 && !"chunked".equalsIgnoreCase(Response.header$default(response, "Transfer-Encoding", null, 2, null))) ? false : true;
    }

    /* JADX WARN: Code duplicated, block: B:27:0x007b  */
    /* JADX WARN: Code duplicated, block: B:35:0x008e  */
    /* JADX WARN: Code duplicated, block: B:36:0x0093  */
    /* JADX WARN: Code duplicated, block: B:59:0x00b2 A[EDGE_INSN: B:59:0x00b2->B:48:0x00b2 BREAK  A[LOOP:2: B:22:0x0068->B:47:0x00b0], SYNTHETIC] */
    private static final void readChallengeHeader(e eVar, List<Challenge> list) throws EOFException {
        String token;
        while (true) {
            String token2 = null;
            while (true) {
                if (token2 == null) {
                    skipCommasAndWhitespace(eVar);
                    token2 = readToken(eVar);
                    if (token2 == null) {
                        return;
                    }
                }
                boolean zSkipCommasAndWhitespace = skipCommasAndWhitespace(eVar);
                String token3 = readToken(eVar);
                if (token3 == null) {
                    if (eVar.exhausted()) {
                        list.add(new Challenge(token2, v.f21756a));
                        return;
                    }
                    return;
                }
                int iSkipAll = Util.skipAll(eVar, (byte) 61);
                boolean zSkipCommasAndWhitespace2 = skipCommasAndWhitespace(eVar);
                if (zSkipCommasAndWhitespace || !(zSkipCommasAndWhitespace2 || eVar.exhausted())) {
                    LinkedHashMap linkedHashMap = new LinkedHashMap();
                    int iSkipAll2 = Util.skipAll(eVar, (byte) 61) + iSkipAll;
                    while (true) {
                        if (token3 != null) {
                            if (iSkipAll2 != 0) {
                                break;
                                break;
                            }
                            if (iSkipAll2 <= 1) {
                                return;
                            }
                            if (startsWith(eVar, (byte) 34)) {
                                token = readQuotedString(eVar);
                            } else {
                                token = readToken(eVar);
                            }
                            if (token != null) {
                                return;
                            }
                            if (skipCommasAndWhitespace(eVar)) {
                            }
                            token3 = null;
                        } else {
                            token3 = readToken(eVar);
                            if (!skipCommasAndWhitespace(eVar)) {
                                iSkipAll2 = Util.skipAll(eVar, (byte) 61);
                                if (iSkipAll2 != 0) {
                                    break;
                                }
                                if (iSkipAll2 <= 1 || skipCommasAndWhitespace(eVar)) {
                                    return;
                                }
                                if (startsWith(eVar, (byte) 34)) {
                                    token = readQuotedString(eVar);
                                } else {
                                    token = readToken(eVar);
                                }
                                if (token != null || ((String) linkedHashMap.put(token3, token)) != null) {
                                    return;
                                }
                                if (skipCommasAndWhitespace(eVar) && !eVar.exhausted()) {
                                    return;
                                } else {
                                    token3 = null;
                                }
                            } else {
                                break;
                            }
                        }
                    }
                    list.add(new Challenge(token2, linkedHashMap));
                    token2 = token3;
                } else {
                    StringBuilder sbD = q.d(token3);
                    sbD.append(l.s(iSkipAll, ContainerUtils.KEY_VALUE_DELIMITER));
                    list.add(new Challenge(token2, (Map<String, String>) Collections.singletonMap(null, sbD.toString())));
                }
            }
        }
    }

    private static final String readQuotedString(e eVar) throws EOFException {
        if (eVar.readByte() != 34) {
            throw new IllegalArgumentException("Failed requirement.");
        }
        e eVar2 = new e();
        while (true) {
            long jK = eVar.k(QUOTED_STRING_DELIMITERS);
            if (jK == -1) {
                return null;
            }
            if (eVar.i(jK) == 34) {
                eVar2.write(eVar, jK);
                eVar.readByte();
                return eVar2.readUtf8();
            }
            if (eVar.f35400b == jK + 1) {
                return null;
            }
            eVar2.write(eVar, jK);
            eVar.readByte();
            eVar2.write(eVar, 1L);
        }
    }

    private static final String readToken(e eVar) {
        long jK = eVar.k(TOKEN_DELIMITERS);
        if (jK == -1) {
            jK = eVar.f35400b;
        }
        if (jK != 0) {
            return eVar.readString(jK, a.f36811b);
        }
        return null;
    }

    public static final void receiveHeaders(CookieJar cookieJar, HttpUrl httpUrl, Headers headers) {
        if (cookieJar == CookieJar.NO_COOKIES) {
            return;
        }
        List<Cookie> all = Cookie.Companion.parseAll(httpUrl, headers);
        if (all.isEmpty()) {
            return;
        }
        cookieJar.saveFromResponse(httpUrl, all);
    }

    private static final boolean skipCommasAndWhitespace(e eVar) throws EOFException {
        boolean z10 = false;
        while (!eVar.exhausted()) {
            byte bI = eVar.i(0L);
            if (bI == 44) {
                eVar.readByte();
                z10 = true;
            } else {
                if (bI != 32 && bI != 9) {
                    break;
                }
                eVar.readByte();
            }
        }
        return z10;
    }

    private static final boolean startsWith(e eVar, byte b10) {
        return !eVar.exhausted() && eVar.i(0L) == b10;
    }
}
