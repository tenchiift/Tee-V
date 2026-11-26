package com.huawei.openalliance.ad.ppskit.beans;

import com.huawei.openalliance.ad.ppskit.annotations.d;

/* JADX INFO: loaded from: classes3.dex */
public class AgendaBean {

    @d(a = "allday")
    private int allDay;
    private String description;

    @d(a = "dtend")
    private long dtEnd;

    @d(a = "dtstart")
    private long dtStart;
    private String location;
    private Integer minutes;

    @d(a = "timezone")
    private String timeZone;
    private String title;

    public String a() {
        return this.title;
    }

    public void a(int i10) {
        this.allDay = i10;
    }

    public void a(long j) {
        this.dtStart = j;
    }

    public void a(Integer num) {
        this.minutes = num;
    }

    public void a(String str) {
        this.title = str;
    }

    public String b() {
        return this.location;
    }

    public void b(long j) {
        this.dtEnd = j;
    }

    public void b(String str) {
        this.location = str;
    }

    public long c() {
        return this.dtStart;
    }

    public void c(String str) {
        this.timeZone = str;
    }

    public long d() {
        return this.dtEnd;
    }

    public void d(String str) {
        this.description = str;
    }

    public int e() {
        return this.allDay;
    }

    public String f() {
        return this.timeZone;
    }

    public Integer g() {
        return this.minutes;
    }

    public String h() {
        return this.description;
    }
}
