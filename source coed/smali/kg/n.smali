###### Class kg.n (kg.n)
.class public final synthetic Lkg/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Landroid/app/Activity;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Activity;I)V
    .registers 3

    iput p2, p0, Lkg/n;->a:I

    iput-object p1, p0, Lkg/n;->b:Landroid/app/Activity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 29

    move-object/from16 v0, p0

    iget v1, v0, Lkg/n;->a:I

    const/4 v2, 0x1

    iget-object v3, v0, Lkg/n;->b:Landroid/app/Activity;

    packed-switch v1, :pswitch_data_c4

    sget-boolean v1, Lvh/m1;->a:Z

    const-string v1, "Help with payment or premium"

    invoke-static {v3, v1}, Lvh/m1;->k(Landroid/app/Activity;Ljava/lang/String;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_14
    new-instance v4, Lkg/z0;

    new-instance v6, Lfh/d;

    const/16 v1, 0xe

    invoke-direct {v6, v1}, Lfh/d;-><init>(I)V

    const/4 v1, 0x7

    new-array v1, v1, [Lkg/z0;

    new-instance v5, Lkg/y2;

    invoke-direct {v5}, Lkg/y2;-><init>()V

    const/4 v7, 0x0

    aput-object v5, v1, v7

    new-instance v5, Lkg/k2;

    invoke-direct {v5}, Lkg/k2;-><init>()V

    aput-object v5, v1, v2

    new-instance v2, Lkg/d2;

    invoke-direct {v2}, Lkg/d2;-><init>()V

    const/4 v5, 0x2

    aput-object v2, v1, v5

    new-instance v2, Lkg/q;

    invoke-direct {v2}, Lkg/q;-><init>()V

    const/4 v5, 0x3

    aput-object v2, v1, v5

    new-instance v2, Lkg/h1;

    invoke-direct {v2}, Lkg/h1;-><init>()V

    const/4 v5, 0x4

    aput-object v2, v1, v5

    sget-object v2, Lkg/v0;->c:Lpc/a;

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    move-result-object v2

    const/4 v5, 0x5

    aput-object v2, v1, v5

    new-instance v2, Lkg/a1;

    invoke-direct {v2}, Lkg/a1;-><init>()V

    const/4 v5, 0x6

    aput-object v2, v1, v5

    invoke-static {v1}, Ldc/k;->v([Ljava/lang/Object;)Ljava/util/ArrayList;

    move-result-object v18

    const/16 v26, 0x0

    const v27, 0x7fdffd

    const/4 v5, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v17, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v21, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    invoke-direct/range {v4 .. v27}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    invoke-virtual {v4, v3, v4}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_86
    sget-object v1, Lah/e2;->a:Lah/e2;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v1, Lah/e2;->f:Lah/v0;

    invoke-virtual {v1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {v2}, Lah/v0;->n(Z)Lhh/o;

    move-result-object v1

    sget-object v2, Lag/g0;->c:Lcc/n;

    const/4 v2, -0x1

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    invoke-virtual {v2}, Ljava/lang/Number;->longValue()J

    move-result-wide v4

    new-instance v2, Lkg/o;

    invoke-direct {v2, v3, v1}, Lkg/o;-><init>(Landroid/app/Activity;Lhh/o;)V

    const-wide/16 v6, 0x0

    cmp-long v1, v4, v6

    if-gtz v1, :cond_b6

    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    goto :goto_c1

    :cond_b6
    sget-object v1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v1}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/os/Handler;

    invoke-virtual {v1, v2, v4, v5}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :goto_c1
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1

    :pswitch_data_c4
    .packed-switch 0x0
        :pswitch_86
        :pswitch_14
    .end packed-switch
.end method
