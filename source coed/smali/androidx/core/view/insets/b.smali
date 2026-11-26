###### Class androidx.core.view.insets.b (androidx.core.view.insets.b)
.class public final synthetic Landroidx/core/view/insets/b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Landroidx/core/view/insets/b;->a:I

    iput-object p1, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 7

    iget v0, p0, Landroidx/core/view/insets/b;->a:I

    packed-switch v0, :pswitch_data_c0

    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lqf/c;

    sget-object v1, Lqf/c$b;->b:Lqf/c$b;

    invoke-virtual {v0, v1}, Lqf/c;->a(Lqf/c$b;)V

    :try_start_e
    iget-object v1, v0, Lqf/c;->a:Landroid/content/Context;

    invoke-static {}, Ljf/a;->a()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1}, Landroid/content/Context;->getPackageName()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_21

    const-string v2, "tracer"

    goto :goto_3b

    :cond_21
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "tracer-"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/16 v4, 0x3a

    const/16 v5, 0x2d

    invoke-virtual {v2, v4, v5}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Landroid/net/Uri;->encode(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_3b
    new-instance v3, Ljava/io/File;

    invoke-virtual {v1}, Landroid/content/Context;->getCacheDir()Ljava/io/File;

    move-result-object v1

    invoke-direct {v3, v1, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v3}, Lgf/a;->b(Ljava/io/File;)V

    const-string v1, "tags"

    invoke-static {v3, v1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v0}, Lqf/c;->c()Ljava/util/List;

    move-result-object v0

    invoke-static {v1, v0}, La4/c;->b(Ljava/io/File;Ljava/util/List;)V
    :try_end_54
    .catch Ljava/lang/Exception; {:try_start_e .. :try_end_54} :catch_54

    :catch_54
    return-void

    :pswitch_55
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/activity/ComponentActivity;

    :try_start_59
    invoke-static {v0}, Landroidx/activity/ComponentActivity;->access$onBackPressed$s1027565324(Landroidx/activity/ComponentActivity;)V
    :try_end_5c
    .catch Ljava/lang/IllegalStateException; {:try_start_59 .. :try_end_5c} :catch_6c
    .catch Ljava/lang/NullPointerException; {:try_start_59 .. :try_end_5c} :catch_5d

    goto :goto_79

    :catch_5d
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Attempt to invoke virtual method \'android.os.Handler android.app.FragmentHostCallback.getHandler()\' on a null object reference"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_6b

    goto :goto_79

    :cond_6b
    throw v0

    :catch_6c
    move-exception v0

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v1

    const-string v2, "Can not perform this action after onSaveInstanceState"

    invoke-static {v1, v2}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_7a

    :goto_79
    return-void

    :cond_7a
    throw v0

    :pswitch_7b
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/n4;

    invoke-static {v0}, Lcom/applovin/impl/n4;->t(Lcom/applovin/impl/n4;)V

    return-void

    :pswitch_83
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;

    invoke-static {v0}, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;->n(Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;)V

    return-void

    :pswitch_8b
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/h4;

    invoke-static {v0}, Lcom/applovin/impl/h4;->f(Lcom/applovin/impl/h4;)V

    return-void

    :pswitch_93
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/c2;

    invoke-static {v0}, Lcom/applovin/impl/c2;->E(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_9b
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/impl/adview/a;

    invoke-static {v0}, Lcom/applovin/impl/adview/a;->l(Lcom/applovin/impl/adview/a;)V

    return-void

    :pswitch_a3
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Lcom/applovin/adview/AppLovinFullscreenActivity;

    invoke-static {v0}, Lcom/applovin/adview/AppLovinFullscreenActivity;->d(Lcom/applovin/adview/AppLovinFullscreenActivity;)V

    return-void

    :pswitch_ab
    iget-object v0, p0, Landroidx/core/view/insets/b;->b:Ljava/lang/Object;

    check-cast v0, Landroidx/core/view/insets/SystemBarStateMonitor;

    iget-object v0, v0, Landroidx/core/view/insets/SystemBarStateMonitor;->a:Landroid/view/View;

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v1

    instance-of v2, v1, Landroid/view/ViewGroup;

    if-eqz v2, :cond_be

    check-cast v1, Landroid/view/ViewGroup;

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->removeView(Landroid/view/View;)V

    :cond_be
    return-void

    nop

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_ab
        :pswitch_a3
        :pswitch_9b
        :pswitch_93
        :pswitch_8b
        :pswitch_83
        :pswitch_7b
        :pswitch_55
    .end packed-switch
.end method
