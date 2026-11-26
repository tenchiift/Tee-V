###### Class lh.l (lh.l)
.class public final synthetic Llh/l;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/p;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;I)V
    .registers 3

    iput p2, p0, Llh/l;->a:I

    iput-object p1, p0, Llh/l;->b:Ljava/lang/Object;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget v0, p0, Llh/l;->a:I

    packed-switch v0, :pswitch_data_6c

    iget-object v0, p0, Llh/l;->b:Ljava/lang/Object;

    check-cast v0, Ljava/lang/Integer;

    check-cast p1, Ljava/util/Collection;

    check-cast p2, Ljava/util/Collection;

    const-wide v1, 0x73e400000000L

    sget-object p2, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v1, v2, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide v1, 0x73ec00000000L

    invoke-static {v1, v2, p2}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p2, Lah/e2;->a:Lah/e2;

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p2, Lah/e2;->f:Lah/v0;

    check-cast p1, Ljava/lang/Iterable;

    invoke-static {p1}, Ldc/s;->x0(Ljava/lang/Iterable;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p2}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    invoke-static {p1, v0}, Lah/v0;->e(Ljava/util/List;Ljava/lang/Integer;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_35
    iget-object v0, p0, Llh/l;->b:Ljava/lang/Object;

    check-cast v0, Lcg/z;

    move-object v2, p1

    check-cast v2, Landroid/app/Activity;

    check-cast p2, Lstudio/scillarium/ottnavigator/c;

    const-wide p1, 0x697a00000000L

    sget-object v1, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    const-wide p1, 0x697e00000000L

    invoke-static {p1, p2, v1}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object p1, Lah/e2;->a:Lah/e2;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object p1, Lah/e2;->e:Lah/i0;

    invoke-virtual {v0}, Lcg/z;->c()Ljava/lang/String;

    move-result-object p2

    invoke-static {p1, p2}, Lah/i0;->h(Lah/i0;Ljava/lang/String;)Lng/e;

    move-result-object v1

    if-eqz v1, :cond_69

    const/4 v5, 0x0

    const/16 v6, 0x1c

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Loh/c1;->b(Lng/e;Landroid/app/Activity;Lah/v;Lmg/s;Loh/n2;I)V

    :cond_69
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_data_6c
    .packed-switch 0x0
        :pswitch_35
    .end packed-switch
.end method
