###### Class oh.s1 (oh.s1)
.class public final synthetic Loh/s1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Loh/s1;->a:I

    iput-object p1, p0, Loh/s1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 33

    move-object/from16 v0, p0

    iget v1, v0, Loh/s1;->a:I

    iget-object v2, v0, Loh/s1;->b:Ljava/lang/Object;

    packed-switch v1, :pswitch_data_be

    check-cast v2, Lsh/b0;

    iget v1, v2, Lsh/b0;->b:I

    iget v3, v2, Lsh/b0;->c:I

    sub-int/2addr v1, v3

    iput v1, v2, Lsh/b0;->b:I

    invoke-virtual {v2}, Lsh/b0;->d()V

    return-void

    :pswitch_16
    check-cast v2, Lpc/a;

    sget v1, Lstudio/scillarium/ottnavigator/ui/views/StackedIconView;->e:I

    invoke-interface {v2}, Lpc/a;->invoke()Ljava/lang/Object;

    return-void

    :pswitch_1e
    check-cast v2, Loh/p1;

    new-instance v3, Lkg/z0;

    new-instance v5, Log/p;

    const/4 v1, 0x5

    invoke-direct {v5, v1}, Log/p;-><init>(I)V

    new-instance v6, Lkg/z0;

    new-instance v8, Log/y;

    const/4 v1, 0x1

    invoke-direct {v8, v1}, Log/y;-><init>(I)V

    new-instance v11, Loh/r1;

    const/4 v1, 0x0

    invoke-direct {v11, v1}, Loh/r1;-><init>(I)V

    sget-object v15, Lkg/f3;->r:Lcg/z;

    new-instance v1, Log/z;

    const/4 v4, 0x2

    invoke-direct {v1, v4}, Log/z;-><init>(I)V

    new-instance v4, Lah/k4;

    const/4 v7, 0x6

    invoke-direct {v4, v2, v7}, Lah/k4;-><init>(Ljava/lang/Object;I)V

    const/16 v28, 0x0

    const v29, 0x7fbced

    const/4 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v17, 0x0

    const/16 v18, 0x0

    const/16 v19, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    const/16 v26, 0x0

    const/16 v27, 0x0

    move-object/from16 v16, v1

    move-object/from16 v21, v4

    invoke-direct/range {v6 .. v29}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    new-instance v7, Lkg/z0;

    new-instance v9, Lkg/h2;

    const/16 v1, 0x1c

    invoke-direct {v9, v1}, Lkg/h2;-><init>(I)V

    new-instance v12, Log/t;

    const/4 v1, 0x1

    invoke-direct {v12, v1}, Log/t;-><init>(I)V

    new-instance v1, Lmg/c;

    const/4 v4, 0x2

    invoke-direct {v1, v2, v4}, Lmg/c;-><init>(Ljava/lang/Object;I)V

    const/16 v29, 0x0

    const v30, 0x7f7fed

    const/4 v8, 0x0

    const/4 v11, 0x0

    const/4 v15, 0x0

    const/16 v16, 0x0

    const/16 v21, 0x0

    const/16 v24, 0x0

    const/16 v25, 0x0

    move-object/from16 v23, v1

    invoke-direct/range {v7 .. v30}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    const/4 v1, 0x2

    new-array v1, v1, [Lkg/z0;

    const/4 v4, 0x0

    aput-object v6, v1, v4

    const/4 v4, 0x1

    aput-object v7, v1, v4

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v17

    const/16 v25, 0x0

    const v26, 0x7fdffd

    const/4 v4, 0x0

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v12, 0x0

    const/16 v20, 0x0

    const/16 v22, 0x0

    const/16 v23, 0x0

    invoke-direct/range {v3 .. v26}, Lkg/z0;-><init>(ZLpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Lkg/g3;Lcg/z;Lpc/l;Lpc/l;Lpc/l;Lpc/l;Ljava/util/List;Lpc/l;Lpc/l;ZLpc/l;ZZZZI)V

    invoke-virtual {v2}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v3, v1, v2}, Lkg/z0;->a(Landroid/app/Activity;Lkg/z0;)V

    return-void

    :pswitch_data_be
    .packed-switch 0x0
        :pswitch_1e
        :pswitch_16
    .end packed-switch
.end method
