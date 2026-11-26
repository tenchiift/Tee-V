###### Class cg.a (cg.a)
.class public final synthetic Lcg/a;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(ILjava/lang/Object;Ljava/lang/Object;)V
    .registers 4

    iput p1, p0, Lcg/a;->a:I

    iput-object p2, p0, Lcg/a;->b:Ljava/lang/Object;

    iput-object p3, p0, Lcg/a;->c:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lcg/a;->a:I

    packed-switch v0, :pswitch_data_8c

    iget-object v0, p0, Lcg/a;->b:Ljava/lang/Object;

    check-cast v0, Loh/s2$a;

    iget-object v1, p0, Lcg/a;->c:Ljava/lang/Object;

    check-cast v1, Loh/s2;

    check-cast p1, Ljava/lang/String;

    const-wide v2, 0x7b3900000000L    # 6.69383572259995E-310

    sget-object v4, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v4}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v2, v0, Loh/s2$a;->d:Landroid/widget/TextView;

    invoke-virtual {v2, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    invoke-virtual {v0, v2}, Loh/s2$a;->a(Landroid/view/View;)V

    const/4 p1, 0x1

    invoke-virtual {v1, p1}, Loh/s2;->Y(Z)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_28
    iget-object v0, p0, Lcg/a;->b:Ljava/lang/Object;

    check-cast v0, Loh/p1;

    iget-object v1, p0, Lcg/a;->c:Ljava/lang/Object;

    check-cast v1, Loh/p1$c;

    check-cast p1, Ljh/j;

    iget-object v0, v0, Loh/p1;->V:Loh/p1$c;

    const/4 v2, 0x0

    if-nez v0, :cond_38

    move-object v0, v2

    :cond_38
    iget-object v0, v0, Loh/p1$c;->j:Lmh/p;

    invoke-virtual {v0, p1, v2}, Lmh/p;->f(Ljava/lang/Object;Loh/d4$h;)Ljava/lang/Object;

    iget-object p1, v1, Loh/p1$c;->i:Landroidx/recyclerview/widget/RecyclerView;

    invoke-virtual {p1}, Landroid/view/View;->requestFocus()Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_45
    iget-object v0, p0, Lcg/a;->b:Ljava/lang/Object;

    check-cast v0, Lorg/json/JSONObject;

    iget-object v1, p0, Lcg/a;->c:Ljava/lang/Object;

    check-cast v1, Lcg/z;

    check-cast p1, Ljava/lang/String;

    const-string v2, "PS"

    :try_start_51
    const-string v3, "<none>"

    invoke-static {p1, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_5e

    iget-object v2, v1, Lcg/z;->a:Ljava/lang/String;

    goto :goto_74

    :catch_5c
    move-exception p1

    goto :goto_85

    :cond_5e
    iget-object v3, v1, Lcg/z;->a:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "/"

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_74
    invoke-virtual {v0, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {v0}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_81

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_8b

    :cond_81
    invoke-static {v1, v0, p1}, Lcg/k;->k(Lcg/z;Ljava/lang/String;Ljava/lang/String;)V
    :try_end_84
    .catch Ljava/lang/Exception; {:try_start_51 .. :try_end_84} :catch_5c

    goto :goto_89

    :goto_85
    const/4 v0, 0x0

    invoke-static {p1, v0}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    :goto_89
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_8b
    return-object p1

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_45
        :pswitch_28
    .end packed-switch
.end method
