package com.applovin.impl;

import j$.util.DesugarCollections;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Map;

/* JADX INFO: loaded from: classes.dex */
public class q8 {

    /* JADX INFO: renamed from: f, reason: collision with root package name */
    public static final q8 f7951f = new q8();

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private final q8 f7952a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private final String f7953b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private final Map f7954c;

    /* JADX INFO: renamed from: d, reason: collision with root package name */
    protected String f7955d;

    /* JADX INFO: renamed from: e, reason: collision with root package name */
    protected final List f7956e;

    private q8() {
        this.f7952a = null;
        this.f7953b = "";
        this.f7954c = Collections.EMPTY_MAP;
        this.f7955d = "";
        this.f7956e = Collections.EMPTY_LIST;
    }

    public q8(String str, Map map, q8 q8Var) {
        this.f7952a = q8Var;
        this.f7953b = str;
        this.f7954c = DesugarCollections.unmodifiableMap(map);
        this.f7956e = new ArrayList();
    }

    public List a(String str) {
        if (str == null) {
            throw new IllegalArgumentException("No name specified.");
        }
        ArrayList arrayList = new ArrayList(this.f7956e.size());
        for (q8 q8Var : this.f7956e) {
            if (str.equalsIgnoreCase(q8Var.c())) {
                arrayList.add(q8Var);
            }
        }
        return arrayList;
    }

    public Map a() {
        return this.f7954c;
    }

    public q8 b(String str) {
        if (str == null) {
            throw new IllegalArgumentException("No name specified.");
        }
        if (this.f7956e.size() <= 0) {
            return null;
        }
        ArrayList arrayList = new ArrayList();
        arrayList.add(this);
        while (!arrayList.isEmpty()) {
            q8 q8Var = (q8) arrayList.get(0);
            arrayList.remove(0);
            if (str.equalsIgnoreCase(q8Var.c())) {
                return q8Var;
            }
            arrayList.addAll(q8Var.b());
        }
        return null;
    }

    public List b() {
        return DesugarCollections.unmodifiableList(this.f7956e);
    }

    public q8 c(String str) {
        if (str == null) {
            throw new IllegalArgumentException("No name specified.");
        }
        for (q8 q8Var : this.f7956e) {
            if (str.equalsIgnoreCase(q8Var.c())) {
                return q8Var;
            }
        }
        return null;
    }

    public String c() {
        return this.f7953b;
    }

    public String d() {
        return this.f7955d;
    }

    public String toString() {
        return "XmlNode{elementName='" + this.f7953b + "', text='" + this.f7955d + "', attributes=" + this.f7954c + '}';
    }
}
