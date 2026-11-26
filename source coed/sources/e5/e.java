package e5;

import android.content.Context;
import android.content.Intent;
import android.content.IntentFilter;
import android.media.AudioAttributes;
import android.media.AudioFormat;
import android.media.AudioTrack;
import android.provider.Settings;
import d7.j0;
import java.util.Arrays;

/* JADX INFO: loaded from: classes.dex */
public final class e {

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public static final e f22191c = new e(8, new int[]{2});

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public static final e f22192d = new e(8, new int[]{2, 5, 6});

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public static final int[] f22193e = {5, 6, 18, 17, 14, 7, 8};

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int[] f22194a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f22195b;

    public static final class a {
        public static int[] a() {
            q9.r.b bVar = q9.r.f31581b;
            q9.r.a aVar = new q9.r.a();
            for (int i10 : e.f22193e) {
                if (AudioTrack.isDirectPlaybackSupported(new AudioFormat.Builder().setChannelMask(12).setEncoding(i10).setSampleRate(48000).build(), new AudioAttributes.Builder().setUsage(1).setContentType(3).setFlags(0).build())) {
                    aVar.b(Integer.valueOf(i10));
                }
            }
            aVar.b(2);
            return s9.a.b(aVar.c());
        }
    }

    public e(int i10, int[] iArr) {
        if (iArr != null) {
            int[] iArrCopyOf = Arrays.copyOf(iArr, iArr.length);
            this.f22194a = iArrCopyOf;
            Arrays.sort(iArrCopyOf);
        } else {
            this.f22194a = new int[0];
        }
        this.f22195b = i10;
    }

    public static e a(Context context) {
        Intent intentRegisterReceiver = context.registerReceiver(null, new IntentFilter("android.media.action.HDMI_AUDIO_PLUG"));
        int i10 = j0.f21513a;
        if (i10 >= 17) {
            String str = j0.f21515c;
            if (("Amazon".equals(str) || "Xiaomi".equals(str)) && Settings.Global.getInt(context.getContentResolver(), "external_surround_sound_enabled", 0) == 1) {
                return f22192d;
            }
        }
        if (i10 >= 29 && j0.E(context)) {
            return new e(8, a.a());
        }
        if (intentRegisterReceiver == null || intentRegisterReceiver.getIntExtra("android.media.extra.AUDIO_PLUG_STATE", 0) == 0) {
            return f22191c;
        }
        return new e(intentRegisterReceiver.getIntExtra("android.media.extra.MAX_CHANNEL_COUNT", 8), intentRegisterReceiver.getIntArrayExtra("android.media.extra.ENCODINGS"));
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof e)) {
            return false;
        }
        e eVar = (e) obj;
        return Arrays.equals(this.f22194a, eVar.f22194a) && this.f22195b == eVar.f22195b;
    }

    public final int hashCode() {
        return (Arrays.hashCode(this.f22194a) * 31) + this.f22195b;
    }

    public final String toString() {
        return "AudioCapabilities[maxChannelCount=" + this.f22195b + ", supportedEncodings=" + Arrays.toString(this.f22194a) + "]";
    }
}
