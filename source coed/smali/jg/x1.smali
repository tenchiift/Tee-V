###### Class jg.x1 (jg.x1)
.class public final Ljg/x1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Ljava/lang/Object;

.field public final synthetic c:Ljava/lang/Comparable;


# direct methods
.method public synthetic constructor <init>(Ljava/lang/Object;Ljava/lang/Comparable;I)V
    .registers 4

    iput p3, p0, Ljg/x1;->a:I

    iput-object p1, p0, Ljg/x1;->b:Ljava/lang/Object;

    iput-object p2, p0, Ljg/x1;->c:Ljava/lang/Comparable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 8

    iget v0, p0, Ljg/x1;->a:I

    packed-switch v0, :pswitch_data_4e

    iget-object v0, p0, Ljg/x1;->b:Ljava/lang/Object;

    move-object v1, v0

    check-cast v1, Ljava/util/ArrayList;

    iget-object v0, p0, Ljg/x1;->c:Ljava/lang/Comparable;

    check-cast v0, Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_18

    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->remove(Ljava/lang/Object;)Z

    goto :goto_1b

    :cond_18
    invoke-virtual {v1, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :goto_1b
    sget-object v0, Lah/e2;->a:Lah/e2;

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    sget-object v0, Lah/e2;->d:Lah/p2;

    const/4 v5, 0x0

    const/16 v6, 0x3e

    const-string v2, ","

    const/4 v3, 0x0

    const/4 v4, 0x0

    invoke-static/range {v1 .. v6}, Ldc/s;->h0(Ljava/lang/Iterable;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Ljava/lang/String;Lpc/l;I)Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v0}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    const-string v0, "131"

    invoke-static {v0, v2}, Lcg/k;->l(Ljava/lang/String;Ljava/lang/String;)V

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->d:Landroidx/lifecycle/x;

    invoke-virtual {v0, v1}, Landroidx/lifecycle/x;->j(Ljava/lang/Object;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_3d
    iget-object v0, p0, Ljg/x1;->b:Ljava/lang/Object;

    check-cast v0, Lstudio/scillarium/ottnavigator/i;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/i;->b:Lstudio/scillarium/ottnavigator/f;

    iget-object v1, p0, Ljg/x1;->c:Ljava/lang/Comparable;

    check-cast v1, Ljh/j;

    const/4 v2, 0x0

    invoke-virtual {v0, v1, v2, v2}, Lstudio/scillarium/ottnavigator/f;->k(Ljh/j;ZZ)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_4e
    .packed-switch 0x0
        :pswitch_3d
    .end packed-switch
.end method
