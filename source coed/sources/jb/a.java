package jb;

import androidx.appcompat.widget.y;

/* JADX INFO: loaded from: classes3.dex */
public final class a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f25637a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f25638b;

    public a(String str, int i10) {
        this.f25637a = i10;
        switch (i10) {
            case 1:
                this.f25638b = str;
                break;
            default:
                this.f25638b = y.e("UnityScar", str);
                break;
        }
    }

    public String toString() {
        switch (this.f25637a) {
            case 1:
                return "TracerFeature::" + this.f25638b;
            default:
                return super.toString();
        }
    }
}
