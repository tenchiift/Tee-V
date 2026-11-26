###### Class ah.h2 (ah.h2)
.class public final synthetic Lah/h2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:I


# direct methods
.method public synthetic constructor <init>(II)V
    .registers 3

    iput p2, p0, Lah/h2;->a:I

    iput p1, p0, Lah/h2;->b:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 6

    iget v0, p0, Lah/h2;->a:I

    iget v1, p0, Lah/h2;->b:I

    packed-switch v0, :pswitch_data_3e

    check-cast p1, Lkg/k;

    sget-object p1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object p1

    invoke-virtual {p1, v1}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :pswitch_14
    check-cast p1, Lfg/c;

    const-wide v2, 0x162800000000L

    sget-object v0, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v2, v3, v0}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v0, Lah/j2;->b:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lhh/y;

    invoke-virtual {v0, p1}, Lhh/y;->b(Lfg/c;)V

    sget-object v0, Lah/j2;->a:Lag/x;

    iget-object v0, v0, Lag/x;->b:Lag/x$a;

    invoke-virtual {v0}, Ljava/lang/ThreadLocal;->get()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lfh/j;

    invoke-virtual {v0, p1, v1}, Lfh/j;->c(Lfg/c;I)V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    nop

    :pswitch_data_3e
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
