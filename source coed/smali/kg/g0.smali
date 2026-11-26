###### Class kg.g0 (kg.g0)
.class public final synthetic Lkg/g0;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/a;


# instance fields
.field public final synthetic a:I

.field public final synthetic b:Lkg/k;

.field public final synthetic c:Lkg/z0;

.field public final synthetic d:Lkg/z0;


# direct methods
.method public synthetic constructor <init>(Lkg/k;Lkg/z0;Lkg/z0;I)V
    .registers 5

    iput p4, p0, Lkg/g0;->a:I

    iput-object p1, p0, Lkg/g0;->b:Lkg/k;

    iput-object p2, p0, Lkg/g0;->c:Lkg/z0;

    iput-object p3, p0, Lkg/g0;->d:Lkg/z0;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 10

    iget v0, p0, Lkg/g0;->a:I

    const/16 v1, 0x8

    const/4 v2, 0x0

    iget-object v3, p0, Lkg/g0;->d:Lkg/z0;

    iget-object v4, p0, Lkg/g0;->c:Lkg/z0;

    iget-object v5, p0, Lkg/g0;->b:Lkg/k;

    packed-switch v0, :pswitch_data_3c

    invoke-static {v5, v4, v3, v2, v1}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    :pswitch_14
    iget-object v0, v5, Lkg/k;->a:Landroid/app/Activity;

    const-wide v6, 0x180a00000000L

    sget-object v8, Lxa/k;->a:[Ljava/lang/String;

    invoke-static {v6, v7, v8}, Lah/a;->f(J[Ljava/lang/String;)Ljava/lang/String;

    sget-object v6, Lkg/v0;->d:Lwh/n0;

    if-eqz v6, :cond_28

    invoke-virtual {v6, v0}, Lwh/n0;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_38

    :cond_28
    sget-object v0, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->b()Ldh/j;

    move-result-object v0

    invoke-virtual {v0}, Ldh/j;->b()I

    sget-object v0, Lstudio/scillarium/ottnavigator/a;->b:Ljava/util/HashMap;

    invoke-static {v5, v4, v3, v2, v1}, Lkg/v0;->f(Lkg/k;Lkg/z0;Lkg/z0;Lsh/h;I)V

    sget-object v0, Lcc/r;->a:Lcc/r;

    :goto_38
    sget-object v0, Lcc/r;->a:Lcc/r;

    return-object v0

    nop

    :pswitch_data_3c
    .packed-switch 0x0
        :pswitch_14
    .end packed-switch
.end method
