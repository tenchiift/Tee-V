###### Class ch.d (ch.d)
.class public final synthetic Lch/d;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Lch/d;->a:I

    iput-object p1, p0, Lch/d;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lch/d;->a:I

    packed-switch v0, :pswitch_data_56

    iget-object v0, p0, Lch/d;->b:Ljava/lang/Object;

    check-cast v0, Lkotlin/jvm/internal/w;

    check-cast p1, Ljava/lang/Integer;

    check-cast p2, Ljava/lang/Exception;

    const/4 p2, 0x1

    if-nez p1, :cond_11

    goto :goto_1c

    :cond_11
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x193

    if-ne v1, v2, :cond_1c

    iput-boolean p2, v0, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_37

    :cond_1c
    :goto_1c
    if-nez p1, :cond_1f

    goto :goto_2a

    :cond_1f
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result v1

    const/16 v2, 0x194

    if-ne v1, v2, :cond_2a

    iput-boolean p2, v0, Lkotlin/jvm/internal/w;->a:Z

    goto :goto_37

    :cond_2a
    :goto_2a
    if-nez p1, :cond_2d

    goto :goto_37

    :cond_2d
    invoke-virtual {p1}, Ljava/lang/Integer;->intValue()I

    move-result p1

    const/16 v1, 0x196

    if-ne p1, v1, :cond_37

    iput-boolean p2, v0, Lkotlin/jvm/internal/w;->a:Z

    :cond_37
    :goto_37
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_3a
    iget-object v0, p0, Lch/d;->b:Ljava/lang/Object;

    check-cast v0, Lkg/j1;

    check-cast p1, Ljava/lang/Integer;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    check-cast p2, Ljava/lang/String;

    const-wide p1, 0x844200000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const/4 p1, 0x0

    invoke-virtual {v0, p1}, Lkg/j1;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_56
    .packed-switch 0x0
        :pswitch_3a
    .end packed-switch
.end method
