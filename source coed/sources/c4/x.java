package c4;

import android.media.MediaCodecInfo;
import android.media.MediaCodecList;
import android.text.TextUtils;
import android.util.Log;
import com.unity3d.services.core.device.MimeTypes;
import j$.util.DesugarCollections;
import java.io.IOException;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;

/* JADX INFO: loaded from: classes.dex */
public final class x {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public static final c4.e f4881a = new c4.e("OMX.google.raw.decoder", null);

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final HashMap f4882b = new HashMap();

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static int f4883c = -1;

    public static final class a {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final String f4884a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public final boolean f4885b;

        public a(String str, boolean z10) {
            this.f4884a = str;
            this.f4885b = z10;
        }

        public final boolean equals(Object obj) {
            if (this == obj) {
                return true;
            }
            if (obj != null && obj.getClass() == a.class) {
                a aVar = (a) obj;
                if (TextUtils.equals(this.f4884a, aVar.f4884a) && this.f4885b == aVar.f4885b) {
                    return true;
                }
            }
            return false;
        }

        public final int hashCode() {
            String str = this.f4884a;
            return (((str == null ? 0 : str.hashCode()) + 31) * 31) + (this.f4885b ? 1231 : 1237);
        }
    }

    public static class b extends IOException {
    }

    public interface c {
        MediaCodecInfo a(int i10);

        int b();

        boolean c();

        boolean d(String str, MediaCodecInfo.CodecCapabilities codecCapabilities);
    }

    public static final class d implements c {
        @Override // c4.x.c
        public final MediaCodecInfo a(int i10) {
            return MediaCodecList.getCodecInfoAt(i10);
        }

        @Override // c4.x.c
        public final int b() {
            return MediaCodecList.getCodecCount();
        }

        @Override // c4.x.c
        public final boolean c() {
            return false;
        }

        @Override // c4.x.c
        public final boolean d(String str, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return MimeTypes.VIDEO_H264.equals(str);
        }
    }

    public static final class e implements c {

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public final int f4886a;

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public MediaCodecInfo[] f4887b;

        public e(boolean z10) {
            this.f4886a = z10 ? 1 : 0;
        }

        @Override // c4.x.c
        public final MediaCodecInfo a(int i10) {
            if (this.f4887b == null) {
                this.f4887b = new MediaCodecList(this.f4886a).getCodecInfos();
            }
            return this.f4887b[i10];
        }

        @Override // c4.x.c
        public final int b() {
            if (this.f4887b == null) {
                this.f4887b = new MediaCodecList(this.f4886a).getCodecInfos();
            }
            return this.f4887b.length;
        }

        @Override // c4.x.c
        public final boolean c() {
            return true;
        }

        @Override // c4.x.c
        public final boolean d(String str, MediaCodecInfo.CodecCapabilities codecCapabilities) {
            return codecCapabilities.isFeatureSupported("secure-playback");
        }
    }

    public static c4.e a(String str, boolean z10) throws b {
        List listUnmodifiableList;
        synchronized (x.class) {
            try {
                a aVar = new a(str, z10);
                HashMap map = f4882b;
                listUnmodifiableList = (List) map.get(aVar);
                if (listUnmodifiableList == null) {
                    int i10 = b5.r.f4539a;
                    ArrayList arrayListB = b(aVar, i10 >= 21 ? new e(z10) : new d());
                    if (z10 && arrayListB.isEmpty() && 21 <= i10 && i10 <= 23) {
                        arrayListB = b(aVar, new d());
                        if (!arrayListB.isEmpty()) {
                            Log.w("MediaCodecUtil", "MediaCodecList API didn't list secure decoder for: " + str + ". Assuming: " + ((c4.e) arrayListB.get(0)).f4759a);
                        }
                    }
                    listUnmodifiableList = DesugarCollections.unmodifiableList(arrayListB);
                    map.put(aVar, listUnmodifiableList);
                }
            } catch (Throwable th2) {
                throw th2;
            }
        }
        if (listUnmodifiableList.isEmpty()) {
            return null;
        }
        return (c4.e) listUnmodifiableList.get(0);
    }

    public static ArrayList b(a aVar, c cVar) throws b {
        c cVar2 = cVar;
        boolean z10 = aVar.f4885b;
        try {
            ArrayList arrayList = new ArrayList();
            String str = aVar.f4884a;
            int iB = cVar2.b();
            boolean zC = cVar2.c();
            int i10 = 0;
            loop0: while (i10 < iB) {
                MediaCodecInfo mediaCodecInfoA = cVar2.a(i10);
                String name = mediaCodecInfoA.getName();
                if (c(mediaCodecInfoA, name, zC)) {
                    String[] supportedTypes = mediaCodecInfoA.getSupportedTypes();
                    int length = supportedTypes.length;
                    int i11 = 0;
                    while (i11 < length) {
                        String str2 = supportedTypes[i11];
                        if (str2.equalsIgnoreCase(str)) {
                            try {
                                MediaCodecInfo.CodecCapabilities capabilitiesForType = mediaCodecInfoA.getCapabilitiesForType(str2);
                                boolean zD = cVar2.d(str, capabilitiesForType);
                                if ((zC && z10 == zD) || (!zC && !z10)) {
                                    arrayList.add(new c4.e(name, capabilitiesForType));
                                } else if (!zC && zD) {
                                    arrayList.add(new c4.e(name + ".secure", capabilitiesForType));
                                    break loop0;
                                }
                            } catch (Exception e10) {
                                if (b5.r.f4539a > 23 || arrayList.isEmpty()) {
                                    Log.e("MediaCodecUtil", "Failed to query codec " + name + " (" + str2 + ")");
                                    throw e10;
                                }
                                Log.e("MediaCodecUtil", "Skipping codec " + name + " (failed to query capabilities)");
                            }
                        }
                        i11++;
                        cVar2 = cVar;
                    }
                }
                i10++;
                cVar2 = cVar;
            }
            return arrayList;
        } catch (Exception e11) {
            throw new b("Failed to query underlying media codecs", e11);
        }
    }

    public static boolean c(MediaCodecInfo mediaCodecInfo, String str, boolean z10) {
        String str2;
        String str3;
        String str4;
        if (mediaCodecInfo.isEncoder()) {
            return false;
        }
        if (!z10 && str.endsWith(".secure")) {
            return false;
        }
        int i10 = b5.r.f4539a;
        if (i10 < 21 && ("CIPAACDecoder".equals(str) || "CIPMP3Decoder".equals(str) || "CIPVorbisDecoder".equals(str) || "CIPAMRNBDecoder".equals(str) || "AACDecoder".equals(str) || "MP3Decoder".equals(str))) {
            return false;
        }
        if (i10 < 18 && "OMX.SEC.MP3.Decoder".equals(str)) {
            return false;
        }
        if (i10 < 18 && "OMX.MTK.AUDIO.DECODER.AAC".equals(str) && "a70".equals(b5.r.f4540b)) {
            return false;
        }
        if (i10 == 16 && (str4 = b5.r.f4540b) != null && "OMX.qcom.audio.decoder.mp3".equals(str) && ("dlxu".equals(str4) || "protou".equals(str4) || "ville".equals(str4) || "villeplus".equals(str4) || "villec2".equals(str4) || str4.startsWith("gee") || "C6602".equals(str4) || "C6603".equals(str4) || "C6606".equals(str4) || "C6616".equals(str4) || "L36h".equals(str4) || "SO-02E".equals(str4))) {
            return false;
        }
        if (i10 == 16 && "OMX.qcom.audio.decoder.aac".equals(str)) {
            String str5 = b5.r.f4540b;
            if ("C1504".equals(str5) || "C1505".equals(str5) || "C1604".equals(str5) || "C1605".equals(str5)) {
                return false;
            }
        }
        if (i10 > 19 || (str3 = b5.r.f4540b) == null || !((str3.startsWith("d2") || str3.startsWith("serrano") || str3.startsWith("jflte") || str3.startsWith("santos")) && "samsung".equals(b5.r.f4541c) && str.equals("OMX.SEC.vp8.dec"))) {
            return i10 > 19 || (str2 = b5.r.f4540b) == null || !str2.startsWith("jflte") || !"OMX.qcom.video.decoder.vp8".equals(str);
        }
        return false;
    }
}
