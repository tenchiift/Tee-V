###### Class sh.v0 (sh.v0)
.class public final synthetic Lsh/v0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lsh/q1;


# direct methods
.method public synthetic constructor <init>(Lsh/q1;I)V
    .registers 3

    iput p2, p0, Lsh/v0;->a:I

    iput-object p1, p0, Lsh/v0;->b:Lsh/q1;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 4

    iget v0, p0, Lsh/v0;->a:I

    packed-switch v0, :pswitch_data_22

    iget-object v0, p0, Lsh/v0;->b:Lsh/q1;

    iget-object v0, v0, Lsh/q1;->e:Lnh/u;

    iget-object v0, v0, Lnh/u;->a:Lstudio/scillarium/ottnavigator/PlayerActivity;

    iget-object v0, v0, Lstudio/scillarium/ottnavigator/PlayerActivity;->H:Lnh/l;

    const/4 v1, 0x0

    if-eqz v0, :cond_11

    goto :goto_12

    :cond_11
    move-object v0, v1

    :goto_12
    sget-object v2, Lkg/e3;->p:Lkg/e3;

    invoke-virtual {v0, v2, v1}, Lnh/l;->e(Lkg/e3;Ljava/lang/Integer;)Z

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_1a
    iget-object v0, p0, Lsh/v0;->b:Lsh/q1;

    invoke-virtual {v0}, Lsh/q1;->t()V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_22
    .packed-switch 0x0
        :pswitch_1a
    .end packed-switch
.end method
