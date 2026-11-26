package com.applovin.impl;

import android.content.ContentResolver;
import android.provider.Settings;
import org.xml.sax.Attributes;

/* JADX INFO: loaded from: classes.dex */
public final /* synthetic */ class v8 implements q.a, com.applovin.impl.sdk.m.d, d7.o.a {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public final /* synthetic */ int f8777a;

    public /* synthetic */ v8(int i10) {
        this.f8777a = i10;
    }

    public /* synthetic */ v8(d5.b.a aVar) {
        this.f8777a = 4;
    }

    public /* synthetic */ v8(d5.b.a aVar, String str) {
        this.f8777a = 3;
    }

    public static int b(Attributes attributes, int i10) {
        return o3.j.f.a(attributes.getLocalName(i10)).ordinal();
    }

    public static String c(int i10, String str) {
        return i10 + str;
    }

    public static String d(String str, String str2, String str3, String str4) {
        return str + str2 + str3 + str4;
    }

    @Override // com.applovin.impl.sdk.m.d
    public String a(ContentResolver contentResolver, String str) {
        return Settings.System.getString(contentResolver, str);
    }

    @Override // q.a
    public Object apply(Object obj) {
        return a3.f((j5) obj);
    }

    @Override // d7.o.a
    public void invoke(Object obj) {
        d5.b bVar = (d5.b) obj;
        switch (this.f8777a) {
            case 3:
                bVar.h0();
                break;
            case 4:
                bVar.J();
                break;
            default:
                bVar.S();
                break;
        }
    }
}
