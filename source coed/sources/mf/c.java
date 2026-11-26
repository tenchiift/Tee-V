package mf;

import androidx.appcompat.widget.x;

/* JADX INFO: loaded from: classes.dex */
public final class c {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final long f28286a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final int f28287b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f28288c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f28289d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public final String f28290e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public final String f28291f;

    /* JADX INFO: renamed from: g, reason: collision with root package name */
    public final String f28292g;

    /* JADX INFO: renamed from: h, reason: collision with root package name */
    public final String f28293h;

    public c(long j, int i10, String str, String str2, String str3, String str4, String str5, String str6) {
        this.f28286a = j;
        this.f28287b = i10;
        this.f28288c = str;
        this.f28289d = str2;
        this.f28290e = str3;
        this.f28291f = str4;
        this.f28292g = str5;
        this.f28293h = str6;
    }

    public final boolean equals(Object obj) {
        if (this == obj) {
            return true;
        }
        if (!(obj instanceof c)) {
            return false;
        }
        c cVar = (c) obj;
        return this.f28286a == cVar.f28286a && this.f28287b == cVar.f28287b && this.f28288c.equals(cVar.f28288c) && this.f28289d.equals(cVar.f28289d) && this.f28290e.equals(cVar.f28290e) && this.f28291f.equals(cVar.f28291f) && this.f28292g.equals(cVar.f28292g) && this.f28293h.equals(cVar.f28293h);
    }

    public final int hashCode() {
        long j = this.f28286a;
        return this.f28293h.hashCode() + a0.a.a(a0.a.a(a0.a.a(a0.a.a(a0.a.a((t1.d.a(this.f28287b) + (((int) (j ^ (j >>> 32))) * 31)) * 31, 31, this.f28288c), 31, this.f28289d), 31, this.f28290e), 31, this.f28291f), 31, this.f28292g);
    }

    public final String toString() {
        String str;
        StringBuilder sb2 = new StringBuilder("CrashDescription(timestamp=");
        sb2.append(this.f28286a);
        sb2.append(", type=");
        switch (this.f28287b) {
            case 1:
                str = "CRASH";
                break;
            case 2:
                str = "NON_FATAL";
                break;
            case 3:
                str = "FATAL";
                break;
            case 4:
                str = "ERROR";
                break;
            case 5:
                str = "WARNING";
                break;
            case 6:
                str = "NOTICE";
                break;
            case 7:
                str = "INFO";
                break;
            case 8:
                str = "DEBUG";
                break;
            case 9:
                str = "MINIDUMP";
                break;
            case 10:
                str = "ANR";
                break;
            default:
                str = "null";
                break;
        }
        sb2.append(str);
        sb2.append(", crashFilesDir=");
        sb2.append(this.f28288c);
        sb2.append(", systemStatePath=");
        sb2.append(this.f28289d);
        sb2.append(", tagsPath=");
        sb2.append(this.f28290e);
        sb2.append(", stacktracePath=");
        sb2.append(this.f28291f);
        sb2.append(", allStacktracesPath=");
        sb2.append(this.f28292g);
        sb2.append(", logsPath=");
        return x.e(sb2, this.f28293h, ')');
    }
}
