###### Class sh.x1 (sh.x1)
.class public final synthetic Lsh/x1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I


# direct methods
.method public synthetic constructor <init>(I)V
    .registers 2

    iput p1, p0, Lsh/x1;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lsh/x1;->a:I

    packed-switch v0, :pswitch_data_48

    check-cast p1, Lkg/k;

    new-instance v0, Lwh/e;

    iget-object v1, p1, Lkg/k;->a:Landroid/app/Activity;

    new-instance v2, Lkg/q2;

    const/4 v3, 0x1

    invoke-direct {v2, p1, v3}, Lkg/q2;-><init>(Lkg/k;I)V

    invoke-direct {v0, v1, v2}, Lwh/e;-><init>(Landroid/app/Activity;Lpc/a;)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_17
    check-cast p1, Ljava/io/InputStream;

    if-eqz p1, :cond_1e

    invoke-static {p1}, Lvh/a0;->c(Ljava/io/InputStream;)V

    :cond_1e
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :pswitch_21
    check-cast p1, Lnh/u;

    new-instance v0, Lcc/o;

    const/16 v1, 0x108

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-virtual {p1}, Lnh/u;->g()Z

    move-result p1

    if-eqz p1, :cond_35

    const p1, 0x7f13041b

    goto :goto_38

    :cond_35
    const p1, 0x7f13041a

    :goto_38
    sget-object v2, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v2

    invoke-virtual {v2, p1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, p1}, Lcc/o;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;)V

    return-object v0

    nop

    :pswitch_data_48
    .packed-switch 0x0
        :pswitch_21
        :pswitch_17
    .end packed-switch
.end method
