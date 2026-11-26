package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesCompatParcelizer {
    public static AudioAttributesCompat read(f2.b bVar) {
        AudioAttributesCompat audioAttributesCompat = new AudioAttributesCompat();
        Object objM = audioAttributesCompat.f3021a;
        if (bVar.h(1)) {
            objM = bVar.m();
        }
        audioAttributesCompat.f3021a = (AudioAttributesImpl) objM;
        return audioAttributesCompat;
    }

    public static void write(AudioAttributesCompat audioAttributesCompat, f2.b bVar) {
        bVar.getClass();
        AudioAttributesImpl audioAttributesImpl = audioAttributesCompat.f3021a;
        bVar.n(1);
        bVar.v(audioAttributesImpl);
    }
}
