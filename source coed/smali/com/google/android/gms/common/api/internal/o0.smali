###### Class com.google.android.gms.common.api.internal.o0 (com.google.android.gms.common.api.internal.o0)
.class public final Lcom/google/android/gms/common/api/internal/o0;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/google/android/gms/common/api/internal/o0;->a:I

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/o0;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 4

    iget v0, p0, Lcom/google/android/gms/common/api/internal/o0;->a:I

    packed-switch v0, :pswitch_data_3a

    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/o0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/huawei/opendevice/open/PpsAdActivity;

    const-string v1, "InjectableBaseWebActivity"

    const-string v2, "inject portraitInfo."

    invoke-static {v1, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;)V

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "javascript:var __injectJs;if(window.ContentInjectJs){__injectJs = window.ContentInjectJs;} else {var iframe = document.getElementById(\"policyFrame\");if(iframe && iframe.contentWindow.ContentInjectJs){__injectJs = iframe.contentWindow.ContentInjectJs;}}if(__injectJs) {__injectJs.injectContent(JSON.stringify("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "));}"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v0, v0, Lcom/huawei/opendevice/open/BaseWebActivity;->Z:Landroid/webkit/WebView;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/webkit/WebView;->loadUrl(Ljava/lang/String;)V

    return-void

    :pswitch_2a
    iget-object v0, p0, Lcom/google/android/gms/common/api/internal/o0;->b:Ljava/lang/Object;

    check-cast v0, Lcom/google/android/gms/common/api/internal/q0;

    iget-object v0, v0, Lcom/google/android/gms/common/api/internal/q0;->g:Lcom/google/android/gms/common/api/internal/d0;

    new-instance v1, Lcom/google/android/gms/common/ConnectionResult;

    const/4 v2, 0x4

    invoke-direct {v1, v2}, Lcom/google/android/gms/common/ConnectionResult;-><init>(I)V

    invoke-virtual {v0, v1}, Lcom/google/android/gms/common/api/internal/d0;->b(Lcom/google/android/gms/common/ConnectionResult;)V

    return-void

    :pswitch_data_3a
    .packed-switch 0x0
        :pswitch_2a
    .end packed-switch
.end method
