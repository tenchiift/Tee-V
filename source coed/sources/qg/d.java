package qg;

import cc.j;
import cc.o;
import com.huawei.hms.framework.common.ContainerUtils;

/* JADX INFO: loaded from: classes4.dex */
public final class d {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final int f31816a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f31817b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final String f31818c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f31819d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    public o<Integer, Integer, Float> f31820e;

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public j<Integer, Integer> f31821f;

    public /* synthetic */ d(int i10, String str, int i11, String str2) {
        this(str, i10, (i11 & 4) != 0 ? "" : str2, (String) null);
    }

    public d(String str, int i10, String str2, String str3) {
        this.f31816a = i10;
        this.f31817b = str;
        this.f31818c = str2;
        this.f31819d = str3;
    }

    public final String toString() {
        Object obj = this.f31820e;
        if (obj == null && (obj = this.f31821f) == null) {
            obj = "";
        }
        return this.f31816a + ContainerUtils.KEY_VALUE_DELIMITER + this.f31817b + " [" + this.f31818c + "," + this.f31819d + "] " + obj;
    }
}
