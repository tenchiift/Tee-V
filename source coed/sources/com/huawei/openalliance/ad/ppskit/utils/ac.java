package com.huawei.openalliance.ad.ppskit.utils;

import android.content.Context;
import com.huawei.hms.account.sdk.AccountKitInnerApi;
import com.huawei.hms.account.sdk.callback.CloudAccountInnerCallback;
import com.huawei.hms.account.sdk.entity.GetUserInnerInfoReq;
import com.huawei.hms.account.sdk.entity.GetUserInnerInfoResult;
import com.huawei.hms.account.sdk.entity.UserInnerInfo;
import com.huawei.hms.account.sdk.internal.AccountKitInnerApiHelper;
import com.huawei.hms.core.common.CoreApiClient;
import com.huawei.openalliance.ad.ppskit.handlers.ConfigSpHandler;
import com.huawei.openalliance.ad.ppskit.lw;

/* JADX INFO: loaded from: classes3.dex */
public class ac {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    private static final String f18140a = "CoreAccountUtil";

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    private static final String f18141b = "retry_msg";

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    private static final int f18142c = 10000;

    public static void a(Context context) {
        try {
            b(context);
            b(context, 0);
        } catch (Throwable th2) {
            lw.c(f18140a, "readIsChildAccount exception. %s", th2.getClass().getSimpleName());
        }
    }

    public static void a(Context context, boolean z10) {
        if (context == null) {
            return;
        }
        if (lw.a()) {
            lw.a(f18140a, "save is child account: %s", Boolean.valueOf(z10));
        }
        ConfigSpHandler.a(context).c(z10);
    }

    private static void b(final Context context) {
        by.a(new Runnable() { // from class: com.huawei.openalliance.ad.ppskit.utils.ac.1
            @Override // java.lang.Runnable
            public void run() {
                lw.b(ac.f18140a, "Can't get accountInfo in ten seconds , retry");
                ac.b(context, 1);
            }
        }, f18141b, 10000L);
    }

    /* JADX INFO: Access modifiers changed from: private */
    public static void b(final Context context, final int i10) {
        if (dh.o(context)) {
            lw.b(f18140a, "oobe, skip");
        } else if (ay.b(context)) {
            AccountKitInnerApi api = AccountKitInnerApiHelper.getApi(CoreApiClient.getInstance().getContext(), "PPS");
            GetUserInnerInfoReq getUserInnerInfoReq = new GetUserInnerInfoReq();
            getUserInnerInfoReq.setFromNoCached(false);
            api.getUserInfo(getUserInnerInfoReq, new CloudAccountInnerCallback<GetUserInnerInfoResult>() { // from class: com.huawei.openalliance.ad.ppskit.utils.ac.2
                /* JADX INFO: renamed from: a, reason: merged with bridge method [inline-methods] */
                public void onResult(int i11, GetUserInnerInfoResult getUserInnerInfoResult) {
                    lw.b(ac.f18140a, "onResult callback retCode is %s", Integer.valueOf(i11));
                    if (i11 != 2905 && i10 == 0) {
                        by.a(ac.f18141b);
                    }
                    if (getUserInnerInfoResult != null && getUserInnerInfoResult.getStatus().isSuccess() && i11 == 0) {
                        UserInnerInfo info = getUserInnerInfoResult.getInfo();
                        if (info != null) {
                            boolean z10 = info.isChildAccountByAgeGroupFlag() || info.isUnderageAccountByAgeGroupFlag();
                            if (!z10 && ConfigSpHandler.a(context).N()) {
                                lw.b(ac.f18140a, "child account is grow up, set limit track enable!");
                                ha.q.d(context, true);
                            }
                            ac.a(context, z10);
                        }
                    } else if (i11 != 2902) {
                        lw.c(ac.f18140a, "getAccountInfo error, retcode: %s, status: %s.", Integer.valueOf(i11), getUserInnerInfoResult == null ? -1 : getUserInnerInfoResult.getStatus());
                    }
                    if (i11 == 2902) {
                        lw.a(ac.f18140a, "getAccountInfo error, account is not logged in");
                        ac.a(context, false);
                    }
                }
            });
        }
    }
}
