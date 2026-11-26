###### Class ta.b (ta.b)
.class public final Lta/b;
.super Landroid/content/BroadcastReceiver;


# virtual methods
.method public final onReceive(Landroid/content/Context;Landroid/content/Intent;)V
    .registers 4

    invoke-virtual {p2}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object p1

    const-string v0, "android.media.action.HDMI_AUDIO_PLUG"

    if-ne p1, v0, :cond_1c

    const-string p1, "android.media.extra.AUDIO_PLUG_STATE"

    const/4 v0, -0x1

    invoke-virtual {p2, p1, v0}, Landroid/content/Intent;->getIntExtra(Ljava/lang/String;I)I

    move-result p1

    if-nez p1, :cond_16

    sget-object p1, Loa/h;->a:Loa/h;

    :goto_13
    sput-object p1, Lta/c;->a:Loa/h;

    return-void

    :cond_16
    const/4 p2, 0x1

    if-ne p1, p2, :cond_1c

    sget-object p1, Loa/h;->b:Loa/h;

    goto :goto_13

    :cond_1c
    return-void
.end method
