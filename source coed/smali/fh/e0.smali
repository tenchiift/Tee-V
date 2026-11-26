###### Class fh.e0 (fh.e0)
.class public final synthetic Lfh/e0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lfh/e0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lfh/e0;->a:I

    packed-switch v0, :pswitch_data_170

    check-cast p1, Lsh/q1$c;

    check-cast p2, Lsh/q1$c;

    iget v0, p1, Lsh/q1$c;->c:I

    iget v1, p2, Lsh/q1$c;->c:I

    if-eq v0, v1, :cond_14

    invoke-static {v0, v1}, Lkotlin/jvm/internal/l;->b(II)I

    move-result p1

    goto :goto_62

    :cond_14
    sget-object v0, Lsh/q1;->k:Lcc/n;

    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map;

    iget-object v2, p1, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v1, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/Integer;

    const/4 v2, 0x0

    if-eqz v1, :cond_2c

    invoke-virtual {v1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    goto :goto_2d

    :cond_2c
    const/4 v1, 0x0

    :goto_2d
    invoke-virtual {v0}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map;

    iget-object v3, p2, Lsh/q1$c;->a:Ljava/lang/String;

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-eqz v0, :cond_42

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    goto :goto_43

    :cond_42
    const/4 v0, 0x0

    :goto_43
    if-le v1, v0, :cond_46

    goto :goto_53

    :cond_46
    if-le v0, v1, :cond_49

    goto :goto_5f

    :cond_49
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    if-ge v0, v1, :cond_55

    :goto_53
    const/4 p1, -0x1

    goto :goto_62

    :cond_55
    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    invoke-virtual {p2}, Ljava/lang/Enum;->ordinal()I

    move-result p2

    if-le p1, p2, :cond_61

    :goto_5f
    const/4 p1, 0x1

    goto :goto_62

    :cond_61
    const/4 p1, 0x0

    :goto_62
    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    return-object p1

    :pswitch_67
    check-cast p1, Lag/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Byte;->byteValue()B

    move-result p2

    invoke-virtual {p1}, Lag/m;->b()Ljava/util/ArrayList;

    move-result-object v0

    iget-object v1, p1, Lag/m;->a:Loe/m;

    if-nez v0, :cond_79

    sget-object v0, Ldc/u;->a:Ldc/u;

    :cond_79
    sget-object v2, Lng/j;->c:Lcc/n;

    invoke-virtual {v2}, Lcc/n;->getValue()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Lng/j;

    invoke-virtual {v1}, Loe/m;->v()B

    move-result v3

    aget-object v2, v2, v3

    new-instance v3, Ljh/j;

    const/4 v4, 0x0

    invoke-direct {v3, v4, v2}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    invoke-virtual {v1}, Loe/m;->x()I

    move-result v2

    iput v2, v3, Ljh/j;->e:I

    invoke-virtual {v1}, Loe/m;->v()B

    move-result v2

    iput v2, v3, Ljh/j;->f:I

    invoke-virtual {v1}, Loe/m;->x()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eqz v2, :cond_a4

    goto :goto_a5

    :cond_a4
    move-object v5, v4

    :goto_a5
    if-eqz v5, :cond_b1

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->g:Ljava/lang/Integer;

    :cond_b1
    invoke-virtual {v1}, Loe/m;->x()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    const/4 v6, -0x1

    if-eq v2, v6, :cond_bd

    goto :goto_be

    :cond_bd
    move-object v5, v4

    :goto_be
    if-eqz v5, :cond_ca

    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v2

    int-to-long v7, v2

    const-wide/16 v9, 0x3e8

    mul-long v7, v7, v9

    goto :goto_cf

    :cond_ca
    const-wide v7, 0x7fffffffffffffffL

    :goto_cf
    iput-wide v7, v3, Ljh/j;->h:J

    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->i:Ljava/lang/String;

    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->j:Ljava/lang/String;

    invoke-virtual {v1}, Loe/m;->x()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    if-eq v2, v6, :cond_e8

    goto :goto_e9

    :cond_e8
    move-object v5, v4

    :goto_e9
    if-eqz v5, :cond_f5

    invoke-virtual {v5}, Ljava/lang/Number;->intValue()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->k:Ljava/lang/Integer;

    :cond_f5
    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->m:Ljava/lang/String;

    invoke-virtual {v1}, Loe/m;->d()Loe/b;

    move-result-object v2

    sget-object v5, Loe/b;->f:Loe/b;

    if-ne v2, v5, :cond_107

    invoke-virtual {v1}, Loe/m;->D()V

    goto :goto_12a

    :cond_107
    invoke-virtual {v1}, Loe/m;->A()I

    move-result v2

    new-instance v4, Ljava/util/LinkedHashMap;

    invoke-direct {v4, v2}, Ljava/util/LinkedHashMap;-><init>(I)V

    const/4 v5, 0x0

    :goto_111
    if-ge v5, v2, :cond_12a

    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v6

    const-string v7, ""

    if-nez v6, :cond_11c

    move-object v6, v7

    :cond_11c
    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v8

    if-nez v8, :cond_123

    goto :goto_124

    :cond_123
    move-object v7, v8

    :goto_124
    invoke-interface {v4, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v5, v5, 0x1

    goto :goto_111

    :cond_12a
    :goto_12a
    iput-object v4, v3, Ljh/j;->p:Ljava/util/HashMap;

    invoke-virtual {v1}, Loe/m;->u()Z

    move-result v2

    invoke-static {v2}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v2

    iput-object v2, v3, Ljh/j;->o:Ljava/lang/Boolean;

    invoke-virtual {v1}, Loe/m;->v()B

    move-result v2

    iput v2, v3, Ljh/j;->q:I

    invoke-virtual {v1}, Loe/m;->x()I

    move-result v1

    iput v1, v3, Ljh/j;->r:I

    invoke-virtual {p1}, Lag/m;->c()Ljava/lang/String;

    move-result-object v1

    iput-object v1, v3, Ljh/j;->l:Ljava/lang/String;

    iget-object p1, p1, Lag/m;->b:Loe/m;

    invoke-static {p1, p2}, Lfg/d;->c(Loe/m;B)Lfg/c;

    move-result-object p1

    iput-object p1, v3, Ljh/j;->c:Lfg/c;

    new-instance p1, Lcc/j;

    invoke-direct {p1, v0, v3}, Lcc/j;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_156
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_166

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_167

    :cond_166
    const/4 p2, 0x0

    :goto_167
    iget p1, p1, Lfh/i0$b;->c:I

    add-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_170
    .packed-switch 0x0
        :pswitch_156
        :pswitch_67
    .end packed-switch
.end method
