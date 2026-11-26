###### Class kg.m1 (kg.m1)
.class public final synthetic Lkg/m1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Object;

.field public final synthetic d:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V
    .registers 5

    iput p4, p0, Lkg/m1;->a:I

    iput-object p1, p0, Lkg/m1;->b:Ljava/lang/Object;

    iput-object p2, p0, Lkg/m1;->c:Ljava/lang/Object;

    iput-object p3, p0, Lkg/m1;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 13

    iget v0, p0, Lkg/m1;->a:I

    iget-object v1, p0, Lkg/m1;->d:Ljava/lang/Object;

    iget-object v2, p0, Lkg/m1;->c:Ljava/lang/Object;

    iget-object v3, p0, Lkg/m1;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_ae

    check-cast v3, Lwh/e;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x8a600000000L

    sget-object v0, Lxa/j;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v3, v2, p1, v1}, Lwh/e;->a(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_27
    check-cast v3, Landroid/util/JsonReader;

    check-cast v2, Lvg/c1;

    check-cast v1, Lng/e;

    check-cast p1, Ljava/lang/String;

    const-wide v4, 0x3e8800000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v4, 0x3e8f00000000L

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-static {p1, v0}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_69

    new-instance v4, Ljava/util/ArrayList;

    const/16 p1, 0x3e8

    invoke-direct {v4, p1}, Ljava/util/ArrayList;-><init>(I)V

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v0, Lkg/r0;

    const/4 v5, 0x3

    move-object v10, v2

    move-object v2, v1

    move-object v1, v10

    invoke-direct/range {v0 .. v5}, Lkg/r0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v3, v0}, Lag/k;->g(Landroid/util/JsonReader;Lpc/a;)V

    invoke-virtual {v4}, Ljava/util/ArrayList;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_76

    iget-object p1, v1, Lvg/c1;->c:Lhh/n;

    invoke-virtual {p1, v4, v2}, Lhh/n;->a(Ljava/util/List;Lng/e;)V

    goto :goto_76

    :cond_69
    sget-object p1, Lag/g0;->c:Lcc/n;

    const-wide v0, 0x3e9c00000000L

    invoke-static {v0, v1}, Lxa/k;->a(J)Ljava/lang/String;

    invoke-virtual {v3}, Landroid/util/JsonReader;->skipValue()V

    :cond_76
    :goto_76
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_79
    check-cast v3, Lkg/c3;

    move-object v4, v2

    check-cast v4, Ljava/util/ArrayList;

    check-cast v1, Lkg/k;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-eqz v0, :cond_a8

    invoke-static {p1}, Lxc/n;->l0(Ljava/lang/CharSequence;)Ljava/lang/CharSequence;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, v3, Lkg/c3;->b:Ljava/lang/String;

    sget-object p1, Lkg/g3;->i:Lkg/g3$a;

    sget-object v0, Lkg/g3;->o4:Lkg/g3;

    const/4 v8, 0x0

    const/16 v9, 0x3e

    const-string v5, ";"

    const/4 v6, 0x0

    const/4 v7, 0x0

    invoke-static/range {v4 .. v9}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {p1, v0, v2}, Lkg/g3$a;->c(Lkg/g3$a;Lkg/g3;Ljava/lang/Object;)V

    :cond_a8
    invoke-static {v1}, Lkg/n1;->a(Lkg/k;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_ae
    .packed-switch 0x0
        :pswitch_79
        :pswitch_27
    .end packed-switch
.end method
