package d4;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class a {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final a f21384c = new a(2, new int[]{2});

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f21385a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f21386b;

    public a(int i10, int[] iArr) {
        if (iArr != null) {
            int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length);
            this.f21385a = iArrCopyOf;
            Arrays.sort(iArrCopyOf);
        } else {
            this.f21385a = new int[0];
        }
        this.f21386b = i10;
    }

    public static a a(Context context) {
        Intent intentRegisterReceiver = context.registerReceiver(null, new IntentFilter("android.media.action.HDMI_AUDIO_PLUG"));
        if (intentRegisterReceiver == null || intentRegisterReceiver.getIntExtra("android.media.extra.AUDIO_PLUG_STATE", 0) == 0) {
            return f21384c;
        }
        return new a(intentRegisterReceiver.getIntExtra("android.media.extra.MAX_CHANNEL_COUNT", 0), intentRegisterReceiver.getIntArrayExtra("android.media.extra.ENCODINGS"));
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof a)) {
            return false;
        }
        a aVar = (a) obj;
        return Arrays.equals(this.f21385a, aVar.f21385a) && this.f21386b == aVar.f21386b;
    }

    public final int hashCode() {
        return (Arrays.hashCode(this.f21385a) * 31) + this.f21386b;
    }

    public final String toString() {
        return "AudioCapabilities[maxChannelCount=" + this.f21386b + ", supportedEncodings=" + Arrays.toString(this.f21385a) + "]";
    }
}
