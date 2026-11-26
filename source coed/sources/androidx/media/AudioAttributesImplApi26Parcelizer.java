package androidx.media;

import android.media.AudioAttributes;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplApi26Parcelizer {
    public static AudioAttributesImplApi26 read(f2.b bVar) {
        AudioAttributesImplApi26 audioAttributesImplApi26 = new AudioAttributesImplApi26();
        Parcelable parcelableK = audioAttributesImplApi26.f3022a;
        if (bVar.h(1)) {
            parcelableK = bVar.k();
        }
        audioAttributesImplApi26.f3022a = (AudioAttributes) parcelableK;
        audioAttributesImplApi26.f3023b = bVar.j(audioAttributesImplApi26.f3023b, 2);
        return audioAttributesImplApi26;
    }

    public static void write(AudioAttributesImplApi26 audioAttributesImplApi26, f2.b bVar) {
        bVar.getClass();
        AudioAttributes audioAttributes = audioAttributesImplApi26.f3022a;
        bVar.n(1);
        bVar.t(audioAttributes);
        bVar.s(audioAttributesImplApi26.f3023b, 2);
    }
}
