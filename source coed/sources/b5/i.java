package b5;

import android.app.UiModeManager;
import android.os.Parcel;
import androidx.mediarouter.media.x;
import com.google.android.gms.appset.zza;
import com.google.android.gms.tasks.TaskCompletionSource;
import com.unity3d.services.core.device.MimeTypes;
import zc.s;

/* JADX INFO: loaded from: classes.dex */
public final class i implements com.google.android.gms.common.api.internal.l {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static UiModeManager f4488b;

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f4489a = 3;

    public /* synthetic */ i(e8.l lVar) {
    }

    public static final void a(int i10, int i11) {
        if (i10 <= 0 || i11 <= 0) {
            throw new IllegalArgumentException((i10 != i11 ? x.c("Both size ", i10, " and step ", i11, " must be greater than zero.") : androidx.appcompat.widget.q.d(i10, "size ", " must be greater than zero.")).toString());
        }
    }

    public static StringBuilder b(byte[] bArr) {
        StringBuilder sb2 = new StringBuilder(bArr.length * 2);
        for (byte b10 : bArr) {
            sb2.append(String.format("%02X ", Byte.valueOf(b10)));
        }
        return sb2;
    }

    public static String c(String str) {
        if (str == null) {
            return "audio/x-unknown";
        }
        for (String str2 : str.split(",")) {
            String strTrim = str2.trim();
            if (strTrim.startsWith("mp4a")) {
                return "audio/mp4a-latm";
            }
            if (strTrim.startsWith("ac-3") || strTrim.startsWith("dac3")) {
                return "audio/ac3";
            }
            if (strTrim.startsWith("ec-3") || strTrim.startsWith("dec3")) {
                return "audio/eac3";
            }
            if (strTrim.startsWith("dtsc")) {
                return "audio/vnd.dts";
            }
            if (strTrim.startsWith("dtsh") || strTrim.startsWith("dtsl")) {
                return "audio/vnd.dts.hd";
            }
            if (strTrim.startsWith("dtse")) {
                return "audio/vnd.dts.hd;profile=lbr";
            }
            if (strTrim.startsWith("opus")) {
                return "audio/opus";
            }
            if (strTrim.startsWith("vorbis")) {
                return "audio/vorbis";
            }
        }
        return "audio/x-unknown";
    }

    public static String d(String str) {
        int iIndexOf = str.indexOf(47);
        if (iIndexOf != -1) {
            return str.substring(0, iIndexOf);
        }
        throw new IllegalArgumentException("Invalid mime type: ".concat(str));
    }

    public static String e(String str) {
        if (str == null) {
            return "video/x-unknown";
        }
        for (String str2 : str.split(",")) {
            String strTrim = str2.trim();
            if (strTrim.startsWith("avc1") || strTrim.startsWith("avc3")) {
                return MimeTypes.VIDEO_H264;
            }
            if (strTrim.startsWith("hev1") || strTrim.startsWith("hvc1")) {
                return MimeTypes.VIDEO_H265;
            }
            if (strTrim.startsWith("vp9")) {
                return "video/x-vnd.on2.vp9";
            }
            if (strTrim.startsWith("vp8")) {
                return "video/x-vnd.on2.vp8";
            }
        }
        return "video/x-unknown";
    }

    public static final Object f(Object obj) {
        return obj instanceof s ? new cc.k.a(((s) obj).f37558a) : obj;
    }

    @Override // com.google.android.gms.common.api.internal.l
    public void accept(Object obj, Object obj2) {
        e8.e eVar = (e8.e) ((e8.c) obj).v();
        zza zzaVar = new zza(null, null);
        e8.k kVar = new e8.k((TaskCompletionSource) obj2);
        Parcel parcelObtain = Parcel.obtain();
        parcelObtain.writeInterfaceToken("com.google.android.gms.appset.internal.IAppSetService");
        int i10 = e8.b.f22437a;
        parcelObtain.writeInt(1);
        zzaVar.writeToParcel(parcelObtain, 0);
        parcelObtain.writeStrongBinder(kVar);
        Parcel parcelObtain2 = Parcel.obtain();
        try {
            eVar.f22438a.transact(1, parcelObtain, parcelObtain2, 0);
            parcelObtain2.readException();
        } finally {
            parcelObtain.recycle();
            parcelObtain2.recycle();
        }
    }

    public String toString() {
        switch (this.f4489a) {
            case 1:
                return "SharingStarted.Lazily";
            default:
                return super.toString();
        }
    }
}
