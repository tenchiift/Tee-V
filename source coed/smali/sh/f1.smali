###### Class sh.f1 (sh.f1)
.class public final synthetic Lsh/f1;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/f1;->a:I

    iput-object p1, p0, Lsh/f1;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 5

    iget v0, p0, Lsh/f1;->a:I

    iget-object v1, p0, Lsh/f1;->b:Lsh/q1;

    packed-switch v0, :pswitch_data_28

    invoke-static {v1}, Lsh/q1;->o(Lsh/q1;)Lcc/r;

    move-result-object v0

    return-object v0

    :pswitch_c
    invoke-virtual {v1}, Lsh/q1;->y()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_12
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v0

    const v2, 0x7f130328

    invoke-virtual {v0, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x1

    const/4 v3, 0x2

    invoke-virtual {v1, v3, v0, v2}, Lsh/q1;->C(ILjava/lang/String;Z)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_28
    .packed-switch 0x0
        :pswitch_12
        :pswitch_c
    .end packed-switch
.end method
