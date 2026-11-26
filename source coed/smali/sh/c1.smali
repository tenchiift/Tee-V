###### Class sh.c1 (sh.c1)
.class public final synthetic Lsh/c1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/c1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/c1;->a:I

    packed-switch v0, :pswitch_data_28

    check-cast p1, Lnh/u;

    new-instance p1, Lcc/o;

    new-instance v0, Lgg/a;

    const/16 v1, 0x59

    invoke-direct {v0, v1}, Lgg/a;-><init>(I)V

    const/4 v1, 0x0

    invoke-direct {p1, v0, v1, v1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object p1

    :pswitch_15
    check-cast p1, Lnh/u;

    sget-object p1, Lkg/g3;->e4:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    invoke-static {p1}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    :pswitch_23
    sget-object p1, Lsh/q1;->j:Lsh/q1$c;

    sget-object p1, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    return-object p1

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_23
        :pswitch_15
    .end packed-switch
.end method
