###### Class jg.f1 (jg.f1)
.class public final synthetic Ljg/f1;
.super Ljava/lang/Object;

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Ljg/f1;->a:I

    iput-object p1, p0, Ljg/f1;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .registers 16

    iget v0, p0, Ljg/f1;->a:I

    packed-switch v0, :pswitch_data_7a

    iget-object p1, p0, Ljg/f1;->b:Ljava/lang/Object;

    check-cast p1, Lsh/b0;

    iget v0, p1, Lsh/b0;->b:I

    iget v1, p1, Lsh/b0;->c:I

    add-int/2addr v0, v1

    iput v0, p1, Lsh/b0;->b:I

    invoke-virtual {p1}, Lsh/b0;->d()V

    return-void

    :pswitch_14
    iget-object p1, p0, Ljg/f1;->b:Ljava/lang/Object;

    check-cast p1, Loh/d4;

    new-instance v0, Lsh/x;

    invoke-virtual {p1}, Landroidx/fragment/app/c;->K()Landroidx/fragment/app/FragmentActivity;

    move-result-object v1

    invoke-direct {v0, v1}, Lsh/x;-><init>(Landroid/app/Activity;)V

    new-instance v1, Lah/w4;

    const/4 v2, 0x3

    invoke-direct {v1, v2, p1, v0}, Lah/w4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v1}, Lag/g0;->d(Lpc/a;)V

    return-void

    :pswitch_2b
    iget-object v0, p0, Ljg/f1;->b:Ljava/lang/Object;

    check-cast v0, Lah/m3;

    invoke-virtual {v0, p1}, Lah/m3;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    return-void

    :pswitch_33
    iget-object p1, p0, Ljg/f1;->b:Ljava/lang/Object;

    check-cast p1, Ljg/j1;

    iget-object v0, p1, Ljg/j1;->b0:Lcc/j;

    if-nez v0, :cond_3c

    goto :goto_79

    :cond_3c
    iget-object v1, v0, Lcc/j;->a:Ljava/lang/Object;

    check-cast v1, Lng/c;

    iget-object v0, v0, Lcc/j;->b:Ljava/lang/Object;

    move-object v4, v0

    check-cast v4, Lng/e;

    iget-object v0, p1, Ljg/j1;->a0:Ltg/h;

    if-eqz v0, :cond_4c

    invoke-virtual {v0}, Ltg/h;->j()V

    :cond_4c
    iget-object v0, p1, Ljg/j1;->Z:Landroid/view/SurfaceView;

    if-eqz v0, :cond_54

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Landroid/view/SurfaceView;->setAlpha(F)V

    :cond_54
    invoke-virtual {p1}, Landroidx/fragment/app/c;->h()Landroidx/fragment/app/FragmentActivity;

    move-result-object v2

    new-instance v6, Lstudio/scillarium/ottnavigator/ui/Bread;

    if-eqz v1, :cond_5f

    iget-object p1, v1, Lng/c;->c:Ljava/lang/String;

    goto :goto_67

    :cond_5f
    iget-object p1, v4, Lng/e;->f:Lng/c;

    if-eqz p1, :cond_66

    iget-object p1, p1, Lng/c;->c:Ljava/lang/String;

    goto :goto_67

    :cond_66
    const/4 p1, 0x0

    :goto_67
    iget-object v0, v4, Lng/e;->a:Ljava/lang/String;

    invoke-direct {v6, p1, v0}, Lstudio/scillarium/ottnavigator/ui/Bread;-><init>(Ljava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x0

    const/16 v13, 0x3e0

    const/4 v3, 0x0

    const/4 v5, 0x0

    const-wide/16 v7, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    invoke-static/range {v2 .. v13}, Lnh/u$a;->a(Landroid/app/Activity;ILng/e;Lng/h;Lstudio/scillarium/ottnavigator/ui/Bread;JLjava/util/Map;ZZII)V

    :goto_79
    return-void

    :pswitch_data_7a
    .packed-switch 0x0
        :pswitch_33
        :pswitch_2b
        :pswitch_14
    .end packed-switch
.end method
