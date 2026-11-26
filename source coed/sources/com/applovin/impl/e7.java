package com.applovin.impl;

import android.content.Intent;
import android.os.Bundle;
import android.view.Menu;
import android.view.MenuItem;
import android.widget.TextView;
import com.applovin.sdk.R;

/* JADX INFO: loaded from: classes.dex */
public abstract class e7 extends p3 {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private com.applovin.impl.sdk.l f6524a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private String f6525b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private String f6526c;

    private void a() {
        Intent intent = new Intent("android.intent.action.SEND");
        intent.setType(com.huawei.openalliance.ad.ppskit.net.http.c.f17101l);
        intent.putExtra("android.intent.extra.TEXT", this.f6526c);
        intent.putExtra("android.intent.extra.TITLE", this.f6525b);
        intent.putExtra("android.intent.extra.SUBJECT", this.f6525b);
        startActivity(Intent.createChooser(intent, null));
    }

    @Override // com.applovin.impl.p3
    public com.applovin.impl.sdk.l getSdk() {
        return this.f6524a;
    }

    public void initialize(String str, String str2, com.applovin.impl.sdk.l lVar) {
        this.f6524a = lVar;
        this.f6525b = str;
        this.f6526c = str2;
    }

    @Override // com.applovin.impl.p3, android.app.Activity
    public void onCreate(Bundle bundle) {
        super.onCreate(bundle);
        setContentView(R.layout.mediation_debugger_text_view_activity);
        setTitle(this.f6525b);
        ((TextView) findViewById(R.id.textView)).setText(this.f6526c);
    }

    @Override // android.app.Activity
    public boolean onCreateOptionsMenu(Menu menu) {
        getMenuInflater().inflate(R.menu.mediation_debugger_activity_menu, menu);
        return true;
    }

    @Override // android.app.Activity
    public boolean onOptionsItemSelected(MenuItem menuItem) {
        if (R.id.action_share != menuItem.getItemId()) {
            return super.onOptionsItemSelected(menuItem);
        }
        a();
        return true;
    }
}
