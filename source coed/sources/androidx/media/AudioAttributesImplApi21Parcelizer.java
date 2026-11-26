package androidx.media;

import android.media.AudioAttributes;
import android.os.Parcelable;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplApi21Parcelizer {
    public static AudioAttributesImplApi21 read(f2.b bVar) {
        AudioAttributesImplApi21 audioAttributesImplApi21 = new AudioAttributesImplApi21();
        Parcelable parcelableK = audioAttributesImplApi21.f3022a;
        if (bVar.h(1)) {
            parcelableK = bVar.k();
        }
        audioAttributesImplApi21.f3022a = (AudioAttributes) parcelableK;
        audioAttributesImplApi21.f3023b = bVar.j(audioAttributesImplApi21.f3023b, 2);
        return audioAttributesImplApi21;
    }

    public static void write(AudioAttributesImplApi21 audioAttributesImplApi21, f2.b bVar) {
        bVar.getClass();
        AudioAttributes audioAttributes = audioAttributesImplApi21.f3022a;
        bVar.n(1);
        bVar.t(audioAttributes);
        bVar.s(audioAttributesImplApi21.f3023b, 2);
    }
}
