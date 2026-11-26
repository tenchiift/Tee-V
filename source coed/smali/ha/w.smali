###### Class ha.w (ha.w)
.class public final Lha/w;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lha/w;->a:I

    iput-object p1, p0, Lha/w;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 5

    iget v0, p0, Lha/w;->a:I

    iget-object v1, p0, Lha/w;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_58

    check-cast v1, Lua/a;

    iget-object v0, v1, Lua/a;->f:Lua/c;

    iget-object v1, v0, Lua/c;->b:Lt3/h;

    new-instance v2, Lva/c;

    invoke-direct {v2, v0}, Lva/b;-><init>(Lva/b$a;)V

    iput-object v1, v2, Lva/b;->a:Lt3/h;

    iget-object v0, v1, Lt3/h;->b:Ljava/lang/Object;

    check-cast v0, Ljava/util/ArrayDeque;

    invoke-virtual {v0, v2}, Ljava/util/ArrayDeque;->add(Ljava/lang/Object;)Z

    iget-object v0, v1, Lt3/h;->c:Ljava/lang/Object;

    check-cast v0, Lva/b;

    if-nez v0, :cond_24

    invoke-virtual {v1}, Lt3/h;->a()V

    :cond_24
    return-void

    :pswitch_25
    check-cast v1, Ln7/g;

    iget-object v0, v1, Ln7/g;->b:Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;

    iget-object v1, v1, Ln7/g;->a:Lk7/d;

    sget v2, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->V:I

    invoke-virtual {v0, v1}, Lcom/google/android/gms/cast/framework/media/widget/ExpandedControllerActivity;->m(Lk7/d;)V

    return-void

    :pswitch_31
    const-string v0, "OaidSettingsUtil"

    :try_start_33
    const-string v2, "write NIL_UUID"

    invoke-static {v0, v2}, Lcom/huawei/openalliance/ad/ppskit/lw;->a(Ljava/lang/String;Ljava/lang/String;)V

    check-cast v1, Landroid/content/Context;

    if-nez v1, :cond_3d

    goto :goto_56

    :cond_3d
    invoke-virtual {v1}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v1

    if-nez v1, :cond_44

    goto :goto_56

    :cond_44
    const-string v2, "00000000-0000-0000-0000-000000000000"

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    invoke-virtual {v3}, Ljava/lang/Boolean;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v1, v2, v3}, Lha/v;->e(Landroid/content/ContentResolver;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_4f
    .catchall {:try_start_33 .. :try_end_4f} :catchall_50

    goto :goto_56

    :catchall_50
    move-exception v1

    const-string v2, "exception happen "

    invoke-static {v2, v0, v1}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    :goto_56
    return-void

    nop

    :pswitch_data_58
    .packed-switch 0x0
        :pswitch_31
        :pswitch_25
    .end packed-switch
.end method
