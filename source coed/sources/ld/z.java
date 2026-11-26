package ld;

import java.util.ArrayList;
import java.util.List;

/* JADX INFO: loaded from: classes3.dex */
public final class z implements kd.r {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final boolean f27781a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public final String f27782b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public final List<String> f27783c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    public final String f27784d;

    public static final class a {

        /* JADX INFO: renamed from: b, reason: collision with root package name */
        public String f27786b;

        /* JADX INFO: renamed from: c, reason: collision with root package name */
        public String f27787c;

        /* JADX INFO: renamed from: e, reason: collision with root package name */
        public String f27789e;

        /* JADX INFO: renamed from: a, reason: collision with root package name */
        public boolean f27785a = true;

        /* JADX INFO: renamed from: d, reason: collision with root package name */
        public final ArrayList f27788d = new ArrayList();
    }

    public z(List list, boolean z10, String str, String str2) {
        this.f27781a = z10;
        this.f27782b = str;
        this.f27783c = list;
        this.f27784d = str2;
    }

    @Override // kd.r
    public final boolean a() {
        return this.f27781a;
    }

    @Override // kd.r
    public final String getDefaultValue() {
        return this.f27784d;
    }

    @Override // kd.r
    public final String getName() {
        return this.f27782b;
    }
}
