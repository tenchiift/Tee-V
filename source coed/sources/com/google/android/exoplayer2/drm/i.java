package com.google.android.exoplayer2.drm;

import android.media.DeniedByServerException;
import android.media.MediaCryptoException;
import android.media.MediaDrm;
import android.media.MediaDrmException;
import android.media.NotProvisionedException;
import android.media.UnsupportedSchemeException;
import android.text.TextUtils;
import d7.j0;
import d7.p;
import d7.x;
import java.nio.ByteBuffer;
import java.nio.ByteOrder;
import java.nio.charset.Charset;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.UUID;
import org.json.JSONArray;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes.dex */
public final class i implements h {

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final a0.a f9539d = new a0.a(6);

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final UUID f9540a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final MediaDrm f9541b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public int f9542c;

    public i(UUID uuid) throws UnsupportedSchemeException {
        uuid.getClass();
        UUID uuid2 = c5.f.f4986b;
        d7.a.a("Use C.CLEARKEY_UUID instead", !uuid2.equals(uuid));
        this.f9540a = uuid;
        MediaDrm mediaDrm = new MediaDrm((j0.f21513a >= 27 || !c5.f.f4987c.equals(uuid)) ? uuid : uuid2);
        this.f9541b = mediaDrm;
        this.f9542c = 1;
        if (c5.f.f4988d.equals(uuid) && "ASUS_Z00AD".equals(j0.f21516d)) {
            mediaDrm.setPropertyString("securityLevel", "L3");
        }
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final Class<h5.j> a() {
        return h5.j.class;
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final Map<String, String> b(byte[] bArr) {
        return this.f9541b.queryKeyStatus(bArr);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final h5.i c(byte[] bArr) throws MediaCryptoException {
        int i10 = j0.f21513a;
        UUID uuid = this.f9540a;
        boolean z10 = i10 < 21 && c5.f.f4988d.equals(uuid) && "L3".equals(this.f9541b.getPropertyString("securityLevel"));
        if (i10 < 27 && c5.f.f4987c.equals(uuid)) {
            uuid = c5.f.f4986b;
        }
        return new h5.j(uuid, bArr, z10);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final h.b d() {
        MediaDrm.ProvisionRequest provisionRequest = this.f9541b.getProvisionRequest();
        return new h.b(provisionRequest.getDefaultUrl(), provisionRequest.getData());
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final byte[] e() throws MediaDrmException {
        return this.f9541b.openSession();
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void f(byte[] bArr, byte[] bArr2) {
        this.f9541b.restoreKeys(bArr, bArr2);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void g(byte[] bArr) throws DeniedByServerException {
        this.f9541b.provideProvisionResponse(bArr);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void h(final b.a aVar) {
        this.f9541b.setOnEventListener(new MediaDrm.OnEventListener(this) { // from class: h5.k
            @Override // android.media.MediaDrm.OnEventListener
            public final void onEvent(MediaDrm mediaDrm, byte[] bArr, int i10, int i11, byte[] bArr2) {
                com.google.android.exoplayer2.drm.b.HandlerC0083b handlerC0083b = com.google.android.exoplayer2.drm.b.this.f9517v;
                handlerC0083b.getClass();
                handlerC0083b.obtainMessage(i10, bArr).sendToTarget();
            }
        });
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final void i(byte[] bArr) {
        this.f9541b.closeSession(bArr);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final byte[] j(byte[] bArr, byte[] bArr2) throws DeniedByServerException, NotProvisionedException {
        if (c5.f.f4987c.equals(this.f9540a) && j0.f21513a < 27) {
            try {
                JSONObject jSONObject = new JSONObject(j0.o(bArr2));
                StringBuilder sb2 = new StringBuilder("{\"keys\":[");
                JSONArray jSONArray = jSONObject.getJSONArray("keys");
                for (int i10 = 0; i10 < jSONArray.length(); i10++) {
                    if (i10 != 0) {
                        sb2.append(",");
                    }
                    JSONObject jSONObject2 = jSONArray.getJSONObject(i10);
                    sb2.append("{\"k\":\"");
                    sb2.append(jSONObject2.getString("k").replace('-', '+').replace('_', '/'));
                    sb2.append("\",\"kid\":\"");
                    sb2.append(jSONObject2.getString("kid").replace('-', '+').replace('_', '/'));
                    sb2.append("\",\"kty\":\"");
                    sb2.append(jSONObject2.getString("kty"));
                    sb2.append("\"}");
                }
                sb2.append("]}");
                bArr2 = sb2.toString().getBytes(p9.c.f30913c);
            } catch (JSONException e10) {
                p.c("ClearKeyUtil", "Failed to adjust response data: ".concat(j0.o(bArr2)), e10);
            }
        }
        return this.f9541b.provideKeyResponse(bArr, bArr2);
    }

    /* JADX WARN: Code duplicated, block: B:127:0x00b9 A[SYNTHETIC] */
    /* JADX WARN: Code duplicated, block: B:29:0x0094  */
    /* JADX WARN: Code duplicated, block: B:31:0x00a5  */
    /* JADX WARN: Code duplicated, block: B:32:0x00a7  */
    /* JADX WARN: Code duplicated, block: B:77:0x019b  */
    @Override // com.google.android.exoplayer2.drm.h
    public final h.a k(byte[] bArr, List<DrmInitData.SchemeData> list, int i10, HashMap<String, String> map) throws NotProvisionedException {
        byte[] bArr2;
        String str;
        int i11;
        DrmInitData.SchemeData schemeData;
        s5.g.a aVarB;
        int i12;
        int i13;
        byte[] bArrC;
        UUID uuid = this.f9540a;
        DrmInitData.SchemeData schemeData2 = null;
        if (list != null) {
            if (!c5.f.f4988d.equals(uuid)) {
                schemeData = list.get(0);
            } else if (j0.f21513a < 28 || list.size() <= 1) {
                i11 = 0;
                while (true) {
                    if (i11 < list.size()) {
                        schemeData = list.get(0);
                        break;
                    }
                    DrmInitData.SchemeData schemeData3 = list.get(i11);
                    byte[] bArr3 = schemeData3.f9471e;
                    bArr3.getClass();
                    aVarB = s5.g.b(bArr3);
                    if (aVarB == null) {
                        i12 = -1;
                    } else {
                        i12 = aVarB.f32500b;
                    }
                    i13 = j0.f21513a;
                    if ((i13 >= 23 && i12 == 0) || (i13 >= 23 && i12 == 1)) {
                        schemeData = schemeData3;
                        break;
                    }
                }
            } else {
                DrmInitData.SchemeData schemeData4 = list.get(0);
                int i14 = 0;
                int length = 0;
                while (true) {
                    if (i14 < list.size()) {
                        DrmInitData.SchemeData schemeData5 = list.get(i14);
                        byte[] bArr4 = schemeData5.f9471e;
                        bArr4.getClass();
                        if (!j0.a(schemeData5.f9470d, schemeData4.f9470d) || !j0.a(schemeData5.f9469c, schemeData4.f9469c) || s5.g.b(bArr4) == null) {
                            i11 = 0;
                            while (true) {
                                if (i11 < list.size()) {
                                    schemeData = list.get(0);
                                    break;
                                }
                                DrmInitData.SchemeData schemeData6 = list.get(i11);
                                byte[] bArr5 = schemeData6.f9471e;
                                bArr5.getClass();
                                aVarB = s5.g.b(bArr5);
                                if (aVarB == null) {
                                    i12 = -1;
                                } else {
                                    i12 = aVarB.f32500b;
                                }
                                i13 = j0.f21513a;
                                i11 = i13 >= 23 ? i11 + 1 : i11 + 1;
                                schemeData = schemeData6;
                                break;
                            }
                        }
                        length += bArr4.length;
                        i14++;
                    } else {
                        byte[] bArr6 = new byte[length];
                        int i15 = 0;
                        for (int i16 = 0; i16 < list.size(); i16++) {
                            byte[] bArr7 = list.get(i16).f9471e;
                            bArr7.getClass();
                            int length2 = bArr7.length;
                            System.arraycopy(bArr7, 0, bArr6, i15, length2);
                            i15 += length2;
                        }
                        schemeData = new DrmInitData.SchemeData(schemeData4.f9468b, schemeData4.f9469c, schemeData4.f9470d, bArr6);
                    }
                }
            }
            byte[] bArrA = schemeData.f9471e;
            bArrA.getClass();
            UUID uuid2 = c5.f.f4989e;
            if (uuid2.equals(uuid)) {
                byte[] bArrC2 = s5.g.c(uuid, bArrA);
                if (bArrC2 != null) {
                    bArrA = bArrC2;
                }
                x xVar = new x(bArrA);
                int iF = xVar.f();
                short sG = xVar.g();
                short sG2 = xVar.g();
                if (sG == 1 && sG2 == 1) {
                    short sG3 = xVar.g();
                    Charset charset = p9.c.f30914d;
                    String strO = xVar.o(sG3, charset);
                    if (!strO.contains("<LA_URL>")) {
                        int iIndexOf = strO.indexOf("</DATA>");
                        if (iIndexOf == -1) {
                            p.f("FrameworkMediaDrm", "Could not find the </DATA> tag. Skipping LA_URL workaround.");
                        }
                        String str2 = strO.substring(0, iIndexOf) + "<LA_URL>https://x</LA_URL>" + strO.substring(iIndexOf);
                        int i17 = iF + 52;
                        ByteBuffer byteBufferAllocate = ByteBuffer.allocate(i17);
                        byteBufferAllocate.order(ByteOrder.LITTLE_ENDIAN);
                        byteBufferAllocate.putInt(i17);
                        byteBufferAllocate.putShort(sG);
                        byteBufferAllocate.putShort(sG2);
                        byteBufferAllocate.putShort((short) (str2.length() * 2));
                        byteBufferAllocate.put(str2.getBytes(charset));
                        bArrA = byteBufferAllocate.array();
                    }
                } else {
                    p.d("FrameworkMediaDrm", "Unexpected record count or type. Skipping LA_URL workaround.");
                }
                bArrA = s5.g.a(uuid2, null, bArrA);
            }
            int i18 = j0.f21513a;
            if (i18 >= 23 || !c5.f.f4988d.equals(uuid)) {
                if (uuid2.equals(uuid) && "Amazon".equals(j0.f21515c)) {
                    String str3 = j0.f21516d;
                    if ("AFTB".equals(str3) || "AFTS".equals(str3) || "AFTM".equals(str3) || "AFTT".equals(str3)) {
                        bArrC = s5.g.c(uuid, bArrA);
                        if (bArrC == null) {
                        }
                    }
                }
                bArrC = bArrA;
            } else {
                bArrC = s5.g.c(uuid, bArrA);
                if (bArrC == null) {
                    bArrC = bArrA;
                }
            }
            String str4 = schemeData.f9470d;
            str = (i18 < 26 && c5.f.f4987c.equals(uuid) && ("video/mp4".equals(str4) || "audio/mp4".equals(str4))) ? "cenc" : str4;
            bArr2 = bArrC;
            schemeData2 = schemeData;
        } else {
            bArr2 = null;
            str = null;
        }
        MediaDrm.KeyRequest keyRequest = this.f9541b.getKeyRequest(bArr, bArr2, str, i10, map);
        byte[] data = keyRequest.getData();
        if (c5.f.f4987c.equals(uuid) && j0.f21513a < 27) {
            data = j0.o(data).replace('+', '-').replace('/', '_').getBytes(p9.c.f30913c);
        }
        String defaultUrl = keyRequest.getDefaultUrl();
        if ("https://x".equals(defaultUrl) || "<LA_URL>https://x</LA_URL>".equals(defaultUrl) || (j0.f21513a >= 33 && "https://default.url".equals(defaultUrl))) {
            defaultUrl = "";
        }
        if (TextUtils.isEmpty(defaultUrl) && schemeData2 != null) {
            String str5 = schemeData2.f9469c;
            if (!TextUtils.isEmpty(str5)) {
                defaultUrl = str5;
            }
        }
        if (j0.f21513a >= 23) {
            keyRequest.getRequestType();
        }
        return new h.a(defaultUrl, data);
    }

    @Override // com.google.android.exoplayer2.drm.h
    public final synchronized void release() {
        int i10 = this.f9542c - 1;
        this.f9542c = i10;
        if (i10 == 0) {
            this.f9541b.release();
        }
    }
}
