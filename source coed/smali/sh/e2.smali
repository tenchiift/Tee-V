###### Class sh.e2 (sh.e2)
.class public final synthetic Lsh/e2;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lpc/a;


# direct methods
.method public synthetic constructor <init>(Lpc/a;I)V
    .registers 3

    iput p2, p0, Lsh/e2;->a:I

    iput-object p1, p0, Lsh/e2;->b:Lpc/a;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lsh/e2;->a:I

    const/4 v1, 0x0

    packed-switch v0, :pswitch_data_62

    iget-object v0, p0, Lsh/e2;->b:Lpc/a;

    sget-object v2, Lwh/a;->a:Lwh/t0;

    if-eqz v2, :cond_e

    iget-object v1, v2, Lwh/t0;->a:Ljava/lang/String;

    :cond_e
    if-nez v1, :cond_16

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    goto :goto_48

    :cond_16
    new-instance v2, Lzf/a;

    sget-object v3, Lxa/j;->a:[Ljava/lang/String;

    const-wide v4, 0x30a00000000L

    invoke-static {v4, v5, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    const-wide v5, 0x31200000000L

    invoke-static {v5, v6, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-wide v6, 0x31600000000L

    invoke-static {v6, v7, v3}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3, v1}, Ljava/util/Collections;->singletonMap(Ljava/lang/Object;Ljava/lang/Object;)Ljava/util/Map;

    move-result-object v1

    const/4 v3, 0x4

    invoke-direct {v2, v4, v5, v3, v1}, Lzf/a;-><init>(Ljava/lang/String;Ljava/lang/String;ILjava/util/Map;)V

    new-instance v1, Lah/b0;

    const/4 v3, 0x7

    invoke-direct {v1, v0, v3}, Lah/b0;-><init>(Ljava/lang/Object;I)V

    invoke-static {v1, v2}, Lwh/a;->a(Lpc/l;Lzf/a;)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_48
    return-object v0

    :pswitch_49
    iget-object v0, p0, Lsh/e2;->b:Lpc/a;

    sget-object v2, Lkg/f3;->e:Lcg/z;

    invoke-virtual {v2, v1}, Lcg/z;->e(Ljava/lang/Object;)V

    sget-object v1, Lah/r0;->a:Lah/r0$b;

    invoke-static {}, Lah/r0;->d()V

    sget-object v1, Lah/k;->a:Lah/k;

    invoke-static {}, Lah/k;->a()V

    if-eqz v0, :cond_5f

    invoke-interface {v0}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_5f
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_62
    .packed-switch 0x0
        :pswitch_49
    .end packed-switch
.end method
