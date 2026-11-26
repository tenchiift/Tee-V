###### Class sh.u1 (sh.u1)
.class public final synthetic Lsh/u1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/u1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/u1;->a:I

    packed-switch v0, :pswitch_data_38

    check-cast p1, Lah/d1$a;

    invoke-interface {p1}, Lah/d1$a;->d()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_d
    check-cast p1, Lnh/u;

    sget-boolean p1, Lkg/a;->j:Z

    if-eqz p1, :cond_31

    sget-object p1, Lkg/g3;->I1:Lkg/g3;

    const/4 v0, 0x1

    invoke-virtual {p1, v0}, Lkg/g3;->l(Z)Z

    move-result p1

    if-eqz p1, :cond_31

    sget p1, Ljg/a;->b:I

    const/16 v1, 0x80

    and-int/2addr p1, v1

    if-ne p1, v1, :cond_31

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->h:Lah/d5;

    invoke-virtual {p1}, Lah/d5;->v()Z

    move-result p1

    if-eqz p1, :cond_31

    goto :goto_32

    :cond_31
    const/4 v0, 0x0

    :goto_32
    invoke-static {v0}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object p1

    return-object p1

    nop

    :pswitch_data_38
    .packed-switch 0x0
        :pswitch_d
    .end packed-switch
.end method
