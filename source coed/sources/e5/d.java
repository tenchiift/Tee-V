package e5;

import android.media.AudioAttributes;
import d7.j0;

/* JADX INFO: loaded from: classes.dex */
public final class d {

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public static final d f22189b = new d();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public AudioAttributes f22190a;

    public final AudioAttributes a() {
        if (this.f22190a == null) {
            AudioAttributes.Builder usage = new AudioAttributes.Builder().setContentType(0).setFlags(0).setUsage(1);
            if (j0.f21513a >= 29) {
                usage.setAllowedCapturePolicy(1);
            }
            this.f22190a = usage.build();
        }
        return this.f22190a;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (obj == null || d.class != obj.getClass()) {
            return false;
        }
        return true;
    }

    public final int hashCode() {
        return 15699889;
    }
}
