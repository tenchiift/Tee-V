###### Class com.applovin.impl.adview.r (com.applovin.impl.adview.r)
.class public final synthetic Lcom/applovin/impl/adview/r;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lcom/applovin/impl/adview/r;->a:I

    iput-object p1, p0, Lcom/applovin/impl/adview/r;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 14

    iget v0, p0, Lcom/applovin/impl/adview/r;->a:I

    const/4 v1, 0x0

    iget-object v2, p0, Lcom/applovin/impl/adview/r;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_fa

    check-cast v2, Landroidx/fragment/app/c;

    iget-object v0, v2, Landroidx/fragment/app/c;->P:Lj1/t;

    iget-object v3, v2, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    iget-object v0, v0, Lj1/t;->e:Ly1/d;

    invoke-virtual {v0, v3}, Ly1/d;->b(Landroid/os/Bundle;)V

    iput-object v1, v2, Landroidx/fragment/app/c;->d:Landroid/os/Bundle;

    return-void

    :pswitch_16
    check-cast v2, Landroid/app/Activity;

    invoke-virtual {v2}, Landroid/app/Activity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_b7

    sget-object v0, Lh0/e;->g:Landroid/os/Handler;

    sget-object v3, Lh0/e;->f:Ljava/lang/reflect/Method;

    sget v4, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v5, 0x1c

    if-lt v4, v5, :cond_2d

    invoke-virtual {v2}, Landroid/app/Activity;->recreate()V

    goto/16 :goto_b7

    :cond_2d
    const/16 v5, 0x1b

    const/16 v6, 0x1a

    if-eq v4, v6, :cond_35

    if-ne v4, v5, :cond_39

    :cond_35
    if-nez v3, :cond_39

    goto/16 :goto_b4

    :cond_39
    sget-object v7, Lh0/e;->e:Ljava/lang/reflect/Method;

    if-nez v7, :cond_43

    sget-object v7, Lh0/e;->d:Ljava/lang/reflect/Method;

    if-nez v7, :cond_43

    goto/16 :goto_b4

    :cond_43
    :try_start_43
    sget-object v7, Lh0/e;->c:Ljava/lang/reflect/Field;

    invoke-virtual {v7, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    if-nez v7, :cond_4c

    goto :goto_b4

    :cond_4c
    sget-object v8, Lh0/e;->b:Ljava/lang/reflect/Field;

    invoke-virtual {v8, v2}, Ljava/lang/reflect/Field;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    if-nez v8, :cond_55

    goto :goto_b4

    :cond_55
    invoke-virtual {v2}, Landroid/app/Activity;->getApplication()Landroid/app/Application;

    move-result-object v9

    new-instance v10, Lh0/e$a;

    invoke-direct {v10, v2}, Lh0/e$a;-><init>(Landroid/app/Activity;)V

    invoke-virtual {v9, v10}, Landroid/app/Application;->registerActivityLifecycleCallbacks(Landroid/app/Application$ActivityLifecycleCallbacks;)V

    new-instance v11, Lh0/b;

    invoke-direct {v11, v10, v7}, Lh0/b;-><init>(Lh0/e$a;Ljava/lang/Object;)V

    invoke-virtual {v0, v11}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z
    :try_end_69
    .catchall {:try_start_43 .. :try_end_69} :catchall_b4

    const/4 v11, 0x1

    const/4 v12, 0x0

    if-eq v4, v6, :cond_72

    if-ne v4, v5, :cond_70

    goto :goto_72

    :cond_70
    const/4 v4, 0x0

    goto :goto_73

    :cond_72
    :goto_72
    const/4 v4, 0x1

    :goto_73
    if-eqz v4, :cond_9f

    :try_start_75
    invoke-static {v12}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    const/16 v5, 0x9

    new-array v5, v5, [Ljava/lang/Object;

    aput-object v7, v5, v12

    aput-object v1, v5, v11

    const/4 v6, 0x2

    aput-object v1, v5, v6

    const/4 v6, 0x3

    aput-object v4, v5, v6

    sget-object v4, Ljava/lang/Boolean;->FALSE:Ljava/lang/Boolean;

    const/4 v6, 0x4

    aput-object v4, v5, v6

    const/4 v6, 0x5

    aput-object v1, v5, v6

    const/4 v6, 0x6

    aput-object v1, v5, v6

    const/4 v1, 0x7

    aput-object v4, v5, v1

    const/16 v1, 0x8

    aput-object v4, v5, v1

    invoke-virtual {v3, v8, v5}, Ljava/lang/reflect/Method;->invoke(Ljava/lang/Object;[Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_a2

    :catchall_9d
    move-exception v1

    goto :goto_ab

    :cond_9f
    invoke-virtual {v2}, Landroid/app/Activity;->recreate()V
    :try_end_a2
    .catchall {:try_start_75 .. :try_end_a2} :catchall_9d

    :goto_a2
    :try_start_a2
    new-instance v1, Lh0/c;

    invoke-direct {v1, v9, v10}, Lh0/c;-><init>(Landroid/app/Application;Lh0/e$a;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_b7

    :goto_ab
    new-instance v3, Lh0/c;

    invoke-direct {v3, v9, v10}, Lh0/c;-><init>(Landroid/app/Application;Lh0/e$a;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    throw v1
    :try_end_b4
    .catchall {:try_start_a2 .. :try_end_b4} :catchall_b4

    :catchall_b4
    :goto_b4
    invoke-virtual {v2}, Landroid/app/Activity;->recreate()V

    :cond_b7
    :goto_b7
    return-void

    :pswitch_b8
    check-cast v2, Lg6/w;

    iget-boolean v0, v2, Lg6/w;->K:Z

    if-nez v0, :cond_c6

    iget-object v0, v2, Lg6/w;->p:Lg6/o$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-interface {v0, v2}, Lg6/b0$a;->a(Lg6/b0;)V

    :cond_c6
    return-void

    :pswitch_c7
    check-cast v2, Lcom/google/android/material/textfield/TextInputLayout;

    iget-object v0, v2, Lcom/google/android/material/textfield/TextInputLayout;->e:Landroid/widget/EditText;

    invoke-virtual {v0}, Landroid/view/View;->requestLayout()V

    return-void

    :pswitch_cf
    check-cast v2, Lcom/applovin/impl/z1;

    invoke-static {v2}, Lcom/applovin/impl/z1;->F(Lcom/applovin/impl/z1;)V

    return-void

    :pswitch_d5
    check-cast v2, Lcom/applovin/impl/sdk/l;

    invoke-static {v2}, Lcom/applovin/impl/sdk/l;->l(Lcom/applovin/impl/sdk/l;)V

    return-void

    :pswitch_db
    check-cast v2, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;

    invoke-static {v2}, Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;->k(Lcom/applovin/impl/mediation/ads/MaxAdViewImpl;)V

    return-void

    :pswitch_e1
    check-cast v2, Lcom/applovin/impl/h4;

    invoke-static {v2}, Lcom/applovin/impl/h4;->b(Lcom/applovin/impl/h4;)V

    return-void

    :pswitch_e7
    check-cast v2, Lcom/applovin/impl/f1;

    invoke-static {v2}, Lcom/applovin/impl/f1;->d(Lcom/applovin/impl/f1;)V

    return-void

    :pswitch_ed
    check-cast v2, Lcom/applovin/impl/c2;

    invoke-static {v2}, Lcom/applovin/impl/c2;->J(Lcom/applovin/impl/c2;)V

    return-void

    :pswitch_f3
    check-cast v2, Lcom/applovin/impl/adview/a;

    invoke-static {v2}, Lcom/applovin/impl/adview/a;->t(Lcom/applovin/impl/adview/a;)V

    return-void

    nop

    :pswitch_data_fa
    .packed-switch 0x0
        :pswitch_f3
        :pswitch_ed
        :pswitch_e7
        :pswitch_e1
        :pswitch_db
        :pswitch_d5
        :pswitch_cf
        :pswitch_c7
        :pswitch_b8
        :pswitch_16
    .end packed-switch
.end method
