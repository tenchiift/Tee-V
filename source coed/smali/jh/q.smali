###### Class jh.q (jh.q)
.class public final synthetic Ljh/q;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Comparable;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 6

    iput p5, p0, Ljh/q;->a:I

    iput-object p1, p0, Ljh/q;->b:Ljava/lang/Comparable;

    iput-object p2, p0, Ljh/q;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/q;->d:Ljava/lang/Object;

    iput-object p4, p0, Ljh/q;->e:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Ljh/q;->a:I

    const/4 v1, 0x2

    const/4 v2, 0x0

    iget-object v3, p0, Ljh/q;->e:Ljava/lang/Object;

    iget-object v4, p0, Ljh/q;->d:Ljava/lang/Object;

    iget-object v5, p0, Ljh/q;->c:Ljava/lang/Object;

    iget-object v6, p0, Ljh/q;->b:Ljava/lang/Comparable;

    packed-switch v0, :pswitch_data_8c

    check-cast v6, Ljava/lang/String;

    check-cast v5, Lvh/r0;

    check-cast v4, Ljava/util/List;

    check-cast v3, Ljava/util/LinkedHashMap;

    new-instance v0, Lsh/a3;

    const/4 v7, 0x0

    const/16 v8, 0xe

    invoke-direct {v0, v6, v7, v2, v8}, Lsh/a3;-><init>(Ljava/lang/String;ZLhh/p;I)V

    iget-object v2, v5, Lvh/r0;->a:Landroid/app/Activity;

    new-instance v7, Lah/z4;

    const/4 v8, 0x6

    invoke-direct {v7, v8, v5, v4}, Lah/z4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    new-instance v4, Lah/e1;

    invoke-direct {v4, v3, v6, v5, v1}, Lah/e1;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-virtual {v0, v2, v7, v4}, Lsh/a3;->q(Landroid/app/Activity;Lpc/a;Lpc/l;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_32
    check-cast v6, Ljh/j;

    check-cast v5, Landroid/util/JsonReader;

    check-cast v4, Lkotlin/jvm/internal/a0;

    check-cast v3, Ljava/util/ArrayList;

    new-instance v0, Ljh/j;

    sget-object v7, Lng/j;->d:Lng/j;

    invoke-direct {v0, v6, v7}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v6, Lag/k;->a:Lcc/n;

    new-instance v6, Lah/h4;

    invoke-direct {v6, v1, v0, v5}, Lah/h4;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    invoke-static {v5, v6}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iget-object v1, v0, Ljh/j;->j:Ljava/lang/String;

    if-nez v1, :cond_69

    iget-object v1, v0, Ljh/j;->l:Ljava/lang/String;

    if-nez v1, :cond_69

    iget-object v1, v0, Ljh/j;->b:Lng/j;

    sget-object v5, Lng/j;->f:Lng/j;

    if-eq v1, v5, :cond_69

    iget-object v1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    if-nez v1, :cond_69

    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    :cond_69
    iget-object v1, v0, Ljh/j;->c:Lfg/c;

    invoke-virtual {v1}, Lfg/c;->i()Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_7e

    iget-object v4, v4, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    move-object v5, v4

    check-cast v5, Ljava/lang/String;

    if-nez v5, :cond_7e

    const-string v5, ""

    :cond_7e
    invoke-static {}, Lvh/z;->c()Z

    move-result v4

    invoke-static {v1, v5, v2, v4}, Ljh/f0$a;->a(Lfg/c;Ljava/lang/String;Ljh/j;Z)V

    invoke-virtual {v3, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_8c
    .packed-switch 0x0
        :pswitch_32
    .end packed-switch
.end method
