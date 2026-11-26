###### Class sh.v1 (sh.v1)
.class public final synthetic Lsh/v1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/v1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    iget v0, p0, Lsh/v1;->a:I

    packed-switch v0, :pswitch_data_14

    check-cast p1, Lng/e;

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_a
    check-cast p1, Lnh/u;

    sget-object v0, Lkg/e3;->Q:Lkg/e3;

    invoke-virtual {p1, v0}, Lnh/u;->j(Lkg/e3;)Z

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_14
    .packed-switch 0x0
        :pswitch_a
    .end packed-switch
.end method
