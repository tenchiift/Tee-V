###### Class a1.b0 (a1.b0)
.class public final La1/b0;
.super Ljava/lang/Object;

# interfaces
.implements La1/l;


# instance fields
.field public final synthetic a:Lid/a;

.field public final synthetic b:Lkotlin/jvm/internal/w;

.field public final synthetic c:Lkotlin/jvm/internal/a0;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field public final synthetic d:La1/r;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "La1/r<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Lid/a;Lkotlin/jvm/internal/w;Lkotlin/jvm/internal/a0;La1/r;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lid/a;",
            "Lkotlin/jvm/internal/w;",
            "Lkotlin/jvm/internal/a0<",
            "Ljava/lang/Object;",
            ">;",
            "La1/r<",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, La1/b0;->a:Lid/a;

    iput-object p2, p0, La1/b0;->b:Lkotlin/jvm/internal/w;

    iput-object p3, p0, La1/b0;->c:Lkotlin/jvm/internal/a0;

    iput-object p4, p0, La1/b0;->d:La1/r;

    return-void
.end method


# virtual methods
.method public final a(La1/g;Lic/c;)Ljava/lang/Object;
    .registers 12

    instance-of v0, p2, La1/a0;

    if-eqz v0, :cond_13

    move-object v0, p2

    check-cast v0, La1/a0;

    iget v1, v0, La1/a0;->h:I

    const/high16 v2, -0x80000000

    and-int v3, v1, v2

    if-eqz v3, :cond_13

    sub-int/2addr v1, v2

    iput v1, v0, La1/a0;->h:I

    goto :goto_18

    :cond_13
    new-instance v0, La1/a0;

    invoke-direct {v0, p0, p2}, La1/a0;-><init>(La1/b0;Lic/c;)V

    :goto_18
    iget-object p2, v0, La1/a0;->f:Ljava/lang/Object;

    iget v1, v0, La1/a0;->h:I

    const/4 v2, 0x3

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    sget-object v6, Lhc/a;->a:Lhc/a;

    if-eqz v1, :cond_70

    if-eq v1, v4, :cond_58

    if-eq v1, v3, :cond_44

    if-ne v1, v2, :cond_3c

    iget-object p1, v0, La1/a0;->c:Ljava/lang/Object;

    iget-object v1, v0, La1/a0;->b:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/a0;

    iget-object v0, v0, La1/a0;->a:Ljava/lang/Object;

    check-cast v0, Lid/a;

    :try_start_34
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_37
    .catchall {:try_start_34 .. :try_end_37} :catchall_39

    goto/16 :goto_c5

    :catchall_39
    move-exception p1

    goto/16 :goto_da

    :cond_3c
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string p2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {p1, p2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_44
    iget-object p1, v0, La1/a0;->c:Ljava/lang/Object;

    check-cast p1, La1/r;

    iget-object v1, v0, La1/a0;->b:Ljava/lang/Object;

    check-cast v1, Lkotlin/jvm/internal/a0;

    iget-object v3, v0, La1/a0;->a:Ljava/lang/Object;

    check-cast v3, Lid/a;

    :try_start_50
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V
    :try_end_53
    .catchall {:try_start_50 .. :try_end_53} :catchall_54

    goto :goto_ac

    :catchall_54
    move-exception p1

    move-object v0, v3

    goto/16 :goto_da

    :cond_58
    iget-object p1, v0, La1/a0;->e:La1/r;

    iget-object v1, v0, La1/a0;->d:Lkotlin/jvm/internal/a0;

    iget-object v4, v0, La1/a0;->c:Ljava/lang/Object;

    check-cast v4, Lkotlin/jvm/internal/w;

    iget-object v7, v0, La1/a0;->b:Ljava/lang/Object;

    check-cast v7, Lid/a;

    iget-object v8, v0, La1/a0;->a:Ljava/lang/Object;

    check-cast v8, Lpc/p;

    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    move-object p2, v8

    move-object v8, p1

    move-object p1, p2

    move-object p2, v7

    goto :goto_90

    :cond_70
    invoke-static {p2}, Lcc/l;->a(Ljava/lang/Object;)V

    iput-object p1, v0, La1/a0;->a:Ljava/lang/Object;

    iget-object p2, p0, La1/b0;->a:Lid/a;

    iput-object p2, v0, La1/a0;->b:Ljava/lang/Object;

    iget-object v1, p0, La1/b0;->b:Lkotlin/jvm/internal/w;

    iput-object v1, v0, La1/a0;->c:Ljava/lang/Object;

    iget-object v7, p0, La1/b0;->c:Lkotlin/jvm/internal/a0;

    iput-object v7, v0, La1/a0;->d:Lkotlin/jvm/internal/a0;

    iget-object v8, p0, La1/b0;->d:La1/r;

    iput-object v8, v0, La1/a0;->e:La1/r;

    iput v4, v0, La1/a0;->h:I

    invoke-interface {p2, v0}, Lid/a;->c(Lic/c;)Ljava/lang/Object;

    move-result-object v4

    if-ne v4, v6, :cond_8e

    goto :goto_c2

    :cond_8e
    move-object v4, v1

    move-object v1, v7

    :goto_90
    :try_start_90
    iget-boolean v4, v4, Lkotlin/jvm/internal/w;->a:Z

    if-nez v4, :cond_d2

    iget-object v4, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    iput-object p2, v0, La1/a0;->a:Ljava/lang/Object;

    iput-object v1, v0, La1/a0;->b:Ljava/lang/Object;

    iput-object v8, v0, La1/a0;->c:Ljava/lang/Object;

    iput-object v5, v0, La1/a0;->d:Lkotlin/jvm/internal/a0;

    iput-object v5, v0, La1/a0;->e:La1/r;

    iput v3, v0, La1/a0;->h:I

    invoke-interface {p1, v4, v0}, Lpc/p;->invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1
    :try_end_a6
    .catchall {:try_start_90 .. :try_end_a6} :catchall_cf

    if-ne p1, v6, :cond_a9

    goto :goto_c2

    :cond_a9
    move-object v3, p2

    move-object p2, p1

    move-object p1, v8

    :goto_ac
    :try_start_ac
    iget-object v4, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    invoke-static {p2, v4}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_c8

    iput-object v3, v0, La1/a0;->a:Ljava/lang/Object;

    iput-object v1, v0, La1/a0;->b:Ljava/lang/Object;

    iput-object p2, v0, La1/a0;->c:Ljava/lang/Object;

    iput v2, v0, La1/a0;->h:I

    invoke-virtual {p1, p2, v0}, La1/r;->j(Ljava/lang/Object;Lic/c;)Ljava/lang/Object;

    move-result-object p1
    :try_end_c0
    .catchall {:try_start_ac .. :try_end_c0} :catchall_54

    if-ne p1, v6, :cond_c3

    :goto_c2
    return-object v6

    :cond_c3
    move-object p1, p2

    move-object v0, v3

    :goto_c5
    :try_start_c5
    iput-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;

    goto :goto_c9

    :cond_c8
    move-object v0, v3

    :goto_c9
    iget-object p1, v1, Lkotlin/jvm/internal/a0;->a:Ljava/lang/Object;
    :try_end_cb
    .catchall {:try_start_c5 .. :try_end_cb} :catchall_39

    invoke-interface {v0, v5}, Lid/a;->b(Ljava/lang/Object;)V

    return-object p1

    :catchall_cf
    move-exception p1

    move-object v0, p2

    goto :goto_da

    :cond_d2
    :try_start_d2
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "InitializerApi.updateData should not be called after initialization is complete."

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_da
    .catchall {:try_start_d2 .. :try_end_da} :catchall_cf

    :goto_da
    invoke-interface {v0, v5}, Lid/a;->b(Ljava/lang/Object;)V

    throw p1
.end method
