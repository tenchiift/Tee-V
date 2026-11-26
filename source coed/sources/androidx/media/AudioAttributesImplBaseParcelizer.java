package androidx.media;

/* JADX INFO: loaded from: classes.dex */
public class AudioAttributesImplBaseParcelizer {
    public static AudioAttributesImplBase read(f2.b bVar) {
        AudioAttributesImplBase audioAttributesImplBase = new AudioAttributesImplBase();
        audioAttributesImplBase.f3024a = bVar.j(audioAttributesImplBase.f3024a, 1);
        audioAttributesImplBase.f3025b = bVar.j(audioAttributesImplBase.f3025b, 2);
        audioAttributesImplBase.f3026c = bVar.j(audioAttributesImplBase.f3026c, 3);
        audioAttributesImplBase.f3027d = bVar.j(audioAttributesImplBase.f3027d, 4);
        return audioAttributesImplBase;
    }

    public static void write(AudioAttributesImplBase audioAttributesImplBase, f2.b bVar) {
        bVar.getClass();
        bVar.s(audioAttributesImplBase.f3024a, 1);
        bVar.s(audioAttributesImplBase.f3025b, 2);
        bVar.s(audioAttributesImplBase.f3026c, 3);
        bVar.s(audioAttributesImplBase.f3027d, 4);
    }
}
