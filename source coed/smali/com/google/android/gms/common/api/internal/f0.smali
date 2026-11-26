###### Class com.google.android.gms.common.api.internal.f0 (com.google.android.gms.common.api.internal.f0)
.class public final Lcom/google/android/gms/common/api/internal/f0;
.super Landroid/content/BroadcastReceiver;


# instance fields
.field public a:Landroid/content/Context;

.field public final b:Lcd/b0;


# direct methods
.method public constructor <init>(Lcd/b0;)V
    .registers 2

    invoke-direct {p0}, Landroid/content/BroadcastReceiver;-><init>()V

    iput-object p1, p0, Lcom/google/android/gms/common/api/internal/f0;->b:Lcd/b0;

    return-void
.end method


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 3

    invoke-virtual {p2}, Landroid/content/Intent;->getData()Landroid/net/Uri;

    move-result-object p1

    if-eqz p1, :cond_b

    invoke-virtual {p1}, Landroid/net/Uri;->getSchemeSpecificPart()Ljava/lang/String;

    move-result-object p1

    goto :goto_c

    :cond_b
    const/4 p1, 0x0

    :goto_c
    const-string p2, "com.google.android.gms"

    invoke-virtual {p2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_15

    return-void

    :cond_15
    iget-object p1, p0, Lcom/google/android/gms/common/api/internal/f0;->b:Lcd/b0;

    iget-object p1, p1, Lcd/b0;->b:Ljava/lang/Object;

    const/4 p1, 0x0

    throw p1
.end method
