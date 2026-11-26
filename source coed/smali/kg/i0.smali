###### Class kg.i0 (kg.i0)
.class public final synthetic Lkg/i0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/z0;

.field public final synthetic c:Lkg/k;

.field public final synthetic d:Lkg/z0;

.field public final synthetic e:Ljava/lang/Object;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;Lkg/z0;)V
    .registers 6

    const/4 v0, 0x0

    iput v0, p0, Lkg/i0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lkg/i0;->c:Lkg/k;

    iput-object p2, p0, Lkg/i0;->b:Lkg/z0;

    iput-object p3, p0, Lkg/i0;->d:Lkg/z0;

    iput-object p4, p0, Lkg/i0;->e:Ljava/lang/Object;

    return-void
.end method

.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;)V
    .registers 6

    const/4 v0, 0x1

    iput v0, p0, Lkg/i0;->a:I

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p2, p0, Lkg/i0;->b:Lkg/z0;

    iput-object p1, p0, Lkg/i0;->c:Lkg/k;

    iput-object p3, p0, Lkg/i0;->d:Lkg/z0;

    iput-object p4, p0, Lkg/i0;->e:Ljava/lang/Object;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 9

    iget v0, p0, Lkg/i0;->a:I

    iget-object v1, p0, Lkg/i0;->e:Ljava/lang/Object;

    packed-switch v0, :pswitch_data_46

    move-object v6, v1

    check-cast v6, Lsh/h;

    new-instance v2, Lkg/t0;

    const/4 v7, 0x0

    iget-object v3, p0, Lkg/i0;->c:Lkg/k;

    iget-object v4, p0, Lkg/i0;->d:Lkg/z0;

    iget-object v5, p0, Lkg/i0;->b:Lkg/z0;

    invoke-direct/range {v2 .. v7}, Lkg/t0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iget-boolean v0, v5, Lkg/z0;->s:Z

    if-eqz v0, :cond_28

    sget-object v0, Lah/x3;->a:Lcc/n;

    iget-object v0, v3, Lkg/k;->a:Landroid/app/Activity;

    new-instance v1, Lah/v2;

    const/4 v3, 0x4

    invoke-direct {v1, v2, v3}, Lah/v2;-><init>(Ljava/lang/Object;I)V

    invoke-static {v0, v1}, Lah/x3;->f(Landroid/app/Activity;Lpc/a;)V

    goto :goto_2b

    :cond_28
    invoke-virtual {v2}, Lkg/t0;->invoke()Ljava/lang/Object;

    :goto_2b
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_2e
    check-cast v1, Lkg/z0;

    new-instance v0, Lkg/q0;

    const/4 v2, 0x0

    iget-object v3, p0, Lkg/i0;->c:Lkg/k;

    iget-object v4, p0, Lkg/i0;->d:Lkg/z0;

    invoke-direct {v0, v3, v4, v1, v2}, Lkg/q0;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    iput-object v0, v3, Lkg/k;->j:Lpc/a;

    iget-object v0, p0, Lkg/i0;->b:Lkg/z0;

    iget-object v0, v0, Lkg/z0;->p:Lpc/l;

    invoke-interface {v0, v3}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_data_46
    .packed-switch 0x0
        :pswitch_2e
    .end packed-switch
.end method
