###### Class cg.n (cg.n)
.class public final synthetic Lcg/n;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/n;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 7

    iget v0, p0, Lcg/n;->a:I

    packed-switch v0, :pswitch_data_3c

    check-cast p1, Lag/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Byte;->byteValue()B

    move-result p2

    sget-object v0, Lmg/t$b;->f:Ljava/util/HashMap;

    invoke-static {p1, v0, p2}, Lmg/v;->b(Lag/m;Ljava/util/HashMap;B)Lng/e;

    move-result-object p1

    return-object p1

    :pswitch_14
    check-cast p1, Loe/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Loe/m;->v()B

    move-result p2

    invoke-virtual {p1}, Loe/m;->r()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_29
    if-ge v2, v0, :cond_35

    invoke-static {p1, p2}, Lfg/d;->c(Loe/m;B)Lfg/c;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_29

    :cond_35
    new-instance p1, Lcg/t;

    invoke-direct {p1, v1}, Lcg/t;-><init>(Ljava/util/List;)V

    return-object p1

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
