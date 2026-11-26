package com.huawei.openalliance.ad.ppskit.beans.metadata;

import android.text.TextUtils;
import com.huawei.openalliance.ad.ppskit.lw;
import com.huawei.openalliance.ad.ppskit.utils.de;
import java.util.UUID;
import org.json.JSONException;
import org.json.JSONObject;

/* JADX INFO: loaded from: classes3.dex */
public class LocalChannelInfo {
    public static final String KEY_AD_TYPE = "adType";
    public static final String KEY_CHANNEL = "channel";
    public static final String KEY_CHANNEL_INFO = "channelId";
    public static final String KEY_CLICK_TIMESTAMP = "clickTimestamp";
    public static final String KEY_CONTENT_ID = "contentId";
    public static final String KEY_DELETE_UNINSTALL = "deleteWhenUpdate";
    public static final String KEY_INSTALL_TIME = "installTime";
    public static final String KEY_INSTALL_TIMESTAMP = "installTimestamp";
    public static final String KEY_READ_COUNT = "readCount";
    public static final String KEY_REFERRER = "referrer";
    public static final String KEY_REPORT_COUNT = "reportCount";
    public static final String KEY_SLOT_ID = "slotId";
    private static final long MILLISECONDS_PER_MINIUTE = 60000;
    private static final long MILLISECONDS_PER_YEAR = 31536000000L;
    private static final int REPORT_NO = 0;
    private static final int REPORT_NO_LIMIT = -1;
    private static final String TAG = "LocalChannelInfo";
    private String callerVersionCode;
    private String channelInfo;
    private int channelInfoVersion;
    private long clickTime;
    private String clientAdRequestId;
    private int errorCode;
    private int readTimes;
    private int saveLimit;
    private long saveTime;

    public LocalChannelInfo() {
        this.saveTime = -1L;
        this.channelInfoVersion = 0;
        this.errorCode = 0;
    }

    public LocalChannelInfo(String str, int i10, String str2) {
        this.saveTime = -1L;
        this.channelInfoVersion = 0;
        this.errorCode = 0;
        this.channelInfo = str;
        this.saveTime = System.currentTimeMillis();
        this.readTimes = 0;
        this.saveLimit = i10 < -1 ? 0 : i10;
        this.clientAdRequestId = UUID.randomUUID().toString();
        this.channelInfoVersion = 101;
        this.callerVersionCode = str2;
    }

    public String a() {
        return de.e(this.channelInfo);
    }

    public void a(int i10) {
        this.readTimes = i10;
    }

    public void a(long j) {
        this.saveTime = j;
    }

    public void a(String str) {
        this.channelInfo = str;
    }

    public String b() {
        return this.channelInfo;
    }

    public void b(int i10) {
        if (i10 < -1) {
            i10 = 0;
        }
        this.saveLimit = i10;
    }

    public void b(long j) {
        this.clickTime = j;
    }

    public void b(String str) {
        this.clientAdRequestId = str;
    }

    public JSONObject c() {
        if (TextUtils.isEmpty(this.channelInfo)) {
            return null;
        }
        try {
            String strE = de.e(this.channelInfo);
            return TextUtils.isEmpty(strE) ? new JSONObject() : new JSONObject(strE);
        } catch (JSONException unused) {
            lw.c(TAG, "transfor channel info to json error");
            return null;
        }
    }

    public void c(int i10) {
        this.channelInfoVersion = i10;
    }

    public void c(String str) {
        this.callerVersionCode = str;
    }

    public int d() {
        return this.readTimes;
    }

    public void d(int i10) {
        this.errorCode = i10;
    }

    public int e() {
        return this.saveLimit;
    }

    public long f() {
        return this.saveTime;
    }

    public String g() {
        return this.clientAdRequestId;
    }

    public int h() {
        return this.channelInfoVersion;
    }

    public int i() {
        return this.errorCode;
    }

    public String j() {
        return this.callerVersionCode;
    }

    public void k() {
        this.readTimes++;
    }

    public boolean l() {
        int i10 = this.saveLimit;
        if (i10 >= -1 && (-1 != i10 || this.readTimes == 0)) {
            if (-1 == i10 && this.readTimes == 0) {
                return true;
            }
            long jCurrentTimeMillis = System.currentTimeMillis();
            int i11 = this.saveLimit;
            long j = jCurrentTimeMillis - this.saveTime;
            if (i11 == 0) {
                return j < MILLISECONDS_PER_YEAR;
            }
            if (j < ((long) i11) * MILLISECONDS_PER_MINIUTE) {
                return true;
            }
        }
        return false;
    }

    public long m() {
        return this.clickTime;
    }
}
