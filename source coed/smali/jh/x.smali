###### Class jh.x (jh.x)
.class public final synthetic Ljh/x;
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

    iput p4, p0, Ljh/x;->a:I

    iput-object p1, p0, Ljh/x;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljh/x;->c:Ljava/lang/Object;

    iput-object p3, p0, Ljh/x;->d:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ljh/x;->a:I

    iget-object v1, p0, Ljh/x;->d:Ljava/lang/Object;

    iget-object v2, p0, Ljh/x;->c:Ljava/lang/Object;

    iget-object v3, p0, Ljh/x;->b:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_c0

    check-cast v3, Ljava/lang/String;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Lwh/k0;

    check-cast p1, Ljava/lang/Boolean;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    new-instance p1, Lah/u1;

    const/16 v0, 0x11

    invoke-direct {p1, v1, v0}, Lah/u1;-><init>(Ljava/lang/Object;I)V

    new-instance v4, Lah/l5;

    invoke-direct {v4, v1, v0}, Lah/l5;-><init>(Ljava/lang/Object;I)V

    new-instance v0, Lwh/m0;

    invoke-direct {v0, v3, v2, p1, v4}, Lwh/m0;-><init>(Ljava/lang/String;Ljava/lang/String;Lpc/a;Lpc/a;)V

    invoke-static {v3, v2, v0}, Lwh/a;->b(Ljava/lang/String;Ljava/lang/String;Lpc/l;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_2d
    check-cast v3, Lvg/g0;

    check-cast v2, Ljava/lang/String;

    check-cast v1, Ljava/lang/String;

    check-cast p1, Lcc/j;

    const-wide v4, 0x3e0500000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v4, v5, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    iget-object v0, p1, Lcc/j;->a:Ljava/lang/Object;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v3, v2, v0, v1}, Lvg/g0;->i(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)I

    move-result v0

    if-lez v0, :cond_4a

    goto :goto_4b

    :cond_4a
    const/4 p1, 0x0

    :goto_4b
    return-object p1

    :pswitch_4c
    check-cast v3, Ljh/a0;

    check-cast v2, Landroid/util/JsonReader;

    check-cast v1, Ljh/a0$d;

    check-cast p1, Ljava/lang/String;

    invoke-static {p1, v2}, Ljh/a0;->a(Ljava/lang/String;Landroid/util/JsonReader;)Ljava/lang/String;

    move-result-object p1

    if-nez p1, :cond_5d

    sget-object p1, Lcc/r;->a:Lcc/r;

    goto :goto_be

    :cond_5d
    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v4, -0x3605951d

    if-eq v0, v4, :cond_a8

    const v4, -0x25b9fe28

    if-eq v0, v4, :cond_8b

    const v4, 0x3164ae

    if-eq v0, v4, :cond_71

    goto :goto_b0

    :cond_71
    const-string v0, "info"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_7a

    goto :goto_b0

    :cond_7a
    new-instance p1, Ljh/a0$b;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lah/u4;

    const/4 v4, 0x2

    invoke-direct {v0, v3, v2, p1, v4}, Lah/u4;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V

    iput-object p1, v1, Ljh/a0$d;->b:Ljh/a0$b;

    goto :goto_bc

    :cond_8b
    const-string v0, "episodes"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_94

    goto :goto_b0

    :cond_94
    new-instance p1, Lkotlin/jvm/internal/y;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    sget-object v0, Lag/k;->a:Lcc/n;

    new-instance v0, Ljh/u;

    const/4 v4, 0x0

    invoke-direct {v0, v2, v3, p1, v4}, Ljh/u;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v2, v0}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    move-result-object p1

    iput-object p1, v1, Ljh/a0$d;->c:Ljava/lang/Object;

    goto :goto_bc

    :cond_a8
    const-string v0, "season"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_b6

    :goto_b0
    sget-object p1, Lag/g0;->c:Lcc/n;

    invoke-virtual {v2}, Landroid/util/JsonReader;->skipValue()V

    goto :goto_bc

    :cond_b6
    invoke-virtual {v2}, Landroid/util/JsonReader;->nextInt()I

    move-result p1

    iput p1, v1, Ljh/a0$d;->a:I

    :goto_bc
    sget-object p1, Lcc/r;->a:Lcc/r;

    :goto_be
    return-object p1

    nop

    :pswitch_data_c0
    .packed-switch 0x0
        :pswitch_4c
        :pswitch_2d
    .end packed-switch
.end method
