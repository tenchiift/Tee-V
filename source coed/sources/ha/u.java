package ha;

import android.content.Context;
import com.huawei.hms.account.sdk.AccountKitInnerApi;
import com.huawei.hms.account.sdk.callback.CloudAccountInnerCallback;
import com.huawei.hms.account.sdk.entity.SignInBackendReq;
import com.huawei.hms.account.sdk.entity.SignInOptions;
import com.huawei.hms.account.sdk.entity.SignInResult;
import com.huawei.hms.account.sdk.internal.AccountKitInnerApiHelper;
import com.huawei.hms.core.common.CoreApiClient;
import com.huawei.openalliance.ad.ppskit.beans.server.OaidPortraitReq;
import com.huawei.openalliance.ad.ppskit.kd;
import com.huawei.openalliance.ad.ppskit.lw;
import java.util.Set;
import studio.scillarium.ottnavigator.R;

/* JADX INFO: loaded from: classes3.dex */
public final class u {

    /* JADX INFO: renamed from: a, reason: collision with root package name */
    public Context f23916a;

    /* JADX INFO: renamed from: b, reason: collision with root package name */
    public OaidPortraitReq f23917b;

    /* JADX INFO: renamed from: c, reason: collision with root package name */
    public kd f23918c;

    public class a implements CloudAccountInnerCallback<SignInResult> {
    }

    public final void a() {
        Context context = this.f23916a;
        try {
            AccountKitInnerApi api = AccountKitInnerApiHelper.getApi(CoreApiClient.getInstance().getContext(), "PPS");
            SignInOptions signInOptionsBuild = new SignInOptions.Builder().requestAccessToken().requestCountryCode().requestUid().build();
            Set scopes = signInOptionsBuild.getScopes();
            scopes.add(context.getString(R.string.hiad_account_list_scope));
            scopes.add(context.getString(R.string.hiad_device_list_scope));
            api.signInBackend(new SignInBackendReq(CoreApiClient.getInstance().getAppID(), CoreApiClient.getInstance().getPackageName(), signInOptionsBuild), new a());
        } catch (Throwable unused) {
            lw.c("OaidPortraitRequester", "load access token error.");
        }
    }
}
