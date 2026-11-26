###### Class cg.o (cg.o)
.class public final synthetic Lcg/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lcg/o;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 14

    iget v0, p0, Lcg/o;->a:I

    packed-switch v0, :pswitch_data_70

    check-cast p1, Lag/n;

    check-cast p2, Lng/e;

    invoke-static {p1, p2}, Lmg/v;->a(Lag/n;Lng/e;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_f
    check-cast p1, Lfh/i0$b;

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_1f

    sget-object v0, Lfh/i0;->e:Lfh/i0$a;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p2}, Lfh/i0$a;->a(Ljava/lang/String;)I

    move-result p2

    goto :goto_20

    :cond_1f
    const/4 p2, 0x0

    :goto_20
    iget p1, p1, Lfh/i0$b;->b:I

    add-int/2addr p1, p2

    invoke-static {p1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_28
    check-cast p1, Loe/m;

    check-cast p2, Ljava/lang/Byte;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-virtual {p1}, Loe/m;->v()B

    invoke-virtual {p1}, Loe/m;->v()B

    move-result p2

    invoke-virtual {p1}, Loe/m;->r()I

    move-result v0

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1, v0}, Ljava/util/ArrayList;-><init>(I)V

    const/4 v2, 0x0

    :goto_40
    if-ge v2, v0, :cond_6a

    invoke-virtual {p1}, Loe/m;->G()Ljava/lang/String;

    move-result-object v4

    invoke-virtual {p1}, Loe/m;->v()B

    move-result v5

    invoke-virtual {p1}, Loe/m;->x()I

    move-result v3

    int-to-long v6, v3

    const-wide/16 v8, 0x3e8

    mul-long v6, v6, v8

    invoke-virtual {p1}, Loe/m;->F()S

    move-result v8

    invoke-virtual {p1}, Loe/m;->x()I

    move-result v9

    invoke-static {p1, p2}, Lfg/d;->c(Loe/m;B)Lfg/c;

    move-result-object v10

    new-instance v3, Lcg/v$a;

    invoke-direct/range {v3 .. v10}, Lcg/v$a;-><init>(Ljava/lang/String;BJIILfg/c;)V

    invoke-virtual {v1, v3}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    add-int/lit8 v2, v2, 0x1

    goto :goto_40

    :cond_6a
    new-instance p1, Lcg/v;

    invoke-direct {p1, v1}, Lcg/v;-><init>(Ljava/util/ArrayList;)V

    return-object p1

    :pswitch_data_70
    .packed-switch 0x0
        :pswitch_28
        :pswitch_f
    .end packed-switch
.end method
