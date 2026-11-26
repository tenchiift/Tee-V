###### Class dc.h0 (dc.h0)
.class public final Ldc/h0;
.super Lic/h;

# interfaces
.implements Lpc/p;


# annotations
.annotation runtime Lic/e;
    c = "kotlin.collections.SlidingWindowKt$windowedIterator$1"
    f = "SlidingWindow.kt"
    l = {
        0x22,
        0x28,
        0x31,
        0x37,
        0x3a
    }
    m = "invokeSuspend"
.end annotation


# instance fields
.field public a:Ljava/lang/Object;

.field public b:Ljava/util/Iterator;

.field public c:I

.field public d:I

.field public e:I

.field public synthetic f:Ljava/lang/Object;

.field public final synthetic g:I

.field public final synthetic h:I

.field public final synthetic i:Ljava/util/Iterator;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Iterator<",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(IILjava/util/Iterator;Lgc/d;)V
    .registers 5

    iput p1, p0, Ldc/h0;->g:I

    iput p2, p0, Ldc/h0;->h:I

    iput-object p3, p0, Ldc/h0;->i:Ljava/util/Iterator;

    const/4 p1, 0x2

    invoke-direct {p0, p1, p4}, Lic/h;-><init>(ILgc/d;)V

    return-void
.end method


# virtual methods
.method public final create(Ljava/lang/Object;Lgc/d;)Lgc/d;
    .registers 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/lang/Object;",
            "Lgc/d<",
            "*>;)",
            "Lgc/d<",
            "Lcc/r;",
            ">;"
        }
    .end annotation

    new-instance v0, Ldc/h0;

    iget v1, p0, Ldc/h0;->h:I

    iget-object v2, p0, Ldc/h0;->i:Ljava/util/Iterator;

    iget v3, p0, Ldc/h0;->g:I

    invoke-direct {v0, v3, v1, v2, p2}, Ldc/h0;-><init>(IILjava/util/Iterator;Lgc/d;)V

    iput-object p1, v0, Ldc/h0;->f:Ljava/lang/Object;

    return-object v0
.end method

.method public final invoke(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    .registers 3

    check-cast p1, Lwc/j;

    check-cast p2, Lgc/d;

    invoke-virtual {p0, p1, p2}, Ldc/h0;->create(Ljava/lang/Object;Lgc/d;)Lgc/d;

    move-result-object p1

    check-cast p1, Ldc/h0;

    sget-object p2, Lcc/r;->a:Lcc/r;

    invoke-virtual {p1, p2}, Ldc/h0;->invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    return-object p1
.end method

.method public final invokeSuspend(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 22

    move-object/from16 v0, p0

    iget-object v1, v0, Ldc/h0;->f:Ljava/lang/Object;

    check-cast v1, Lwc/j;

    iget v2, v0, Ldc/h0;->e:I

    const/4 v3, 0x5

    const/4 v4, 0x4

    const/4 v5, 0x3

    const/4 v6, 0x2

    iget v7, v0, Ldc/h0;->h:I

    const/4 v8, 0x1

    iget v9, v0, Ldc/h0;->g:I

    const/4 v10, 0x0

    sget-object v11, Lhc/a;->a:Lhc/a;

    if-eqz v2, :cond_6c

    if-eq v2, v8, :cond_58

    if-eq v2, v6, :cond_53

    if-eq v2, v5, :cond_41

    if-eq v2, v4, :cond_31

    if-ne v2, v3, :cond_29

    iget-object v1, v0, Ldc/h0;->a:Ljava/lang/Object;

    check-cast v1, Ldc/f0;

    :goto_24
    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    goto/16 :goto_179

    :cond_29
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "call to \'resume\' before \'invoke\' with coroutine"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_31
    iget v2, v0, Ldc/h0;->d:I

    iget v5, v0, Ldc/h0;->c:I

    iget-object v6, v0, Ldc/h0;->a:Ljava/lang/Object;

    check-cast v6, Ldc/f0;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v6, v7}, Ldc/f0;->b(I)V

    goto/16 :goto_148

    :cond_41
    iget v2, v0, Ldc/h0;->d:I

    iget v6, v0, Ldc/h0;->c:I

    iget-object v12, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iget-object v13, v0, Ldc/h0;->a:Ljava/lang/Object;

    check-cast v13, Ldc/f0;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    invoke-virtual {v13, v7}, Ldc/f0;->b(I)V

    goto/16 :goto_d0

    :cond_53
    iget-object v1, v0, Ldc/h0;->a:Ljava/lang/Object;

    check-cast v1, Ljava/util/ArrayList;

    goto :goto_24

    :cond_58
    iget v2, v0, Ldc/h0;->d:I

    iget v3, v0, Ldc/h0;->c:I

    iget-object v4, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iget-object v5, v0, Ldc/h0;->a:Ljava/lang/Object;

    check-cast v5, Ljava/util/ArrayList;

    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v9}, Ljava/util/ArrayList;-><init>(I)V

    move v12, v2

    goto :goto_84

    :cond_6c
    invoke-static/range {p1 .. p1}, Lcc/l;->a(Ljava/lang/Object;)V

    const/16 v2, 0x400

    if-le v9, v2, :cond_74

    goto :goto_75

    :cond_74
    move v2, v9

    :goto_75
    sub-int v12, v7, v9

    iget-object v13, v0, Ldc/h0;->i:Ljava/util/Iterator;

    const/4 v14, 0x0

    if-ltz v12, :cond_c2

    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5, v2}, Ljava/util/ArrayList;-><init>(I)V

    move v3, v2

    move-object v4, v13

    const/4 v2, 0x0

    :cond_84
    :goto_84
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_ac

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    if-lez v2, :cond_93

    add-int/lit8 v2, v2, -0x1

    goto :goto_84

    :cond_93
    invoke-virtual {v5, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    invoke-virtual {v5}, Ljava/util/ArrayList;->size()I

    move-result v7

    if-ne v7, v9, :cond_84

    iput-object v1, v0, Ldc/h0;->f:Ljava/lang/Object;

    iput-object v5, v0, Ldc/h0;->a:Ljava/lang/Object;

    iput-object v4, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iput v3, v0, Ldc/h0;->c:I

    iput v12, v0, Ldc/h0;->d:I

    iput v8, v0, Ldc/h0;->e:I

    invoke-virtual {v1, v5, v0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v11

    :cond_ac
    invoke-interface {v5}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_179

    iput-object v10, v0, Ldc/h0;->f:Ljava/lang/Object;

    iput-object v10, v0, Ldc/h0;->a:Ljava/lang/Object;

    iput-object v10, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iput v3, v0, Ldc/h0;->c:I

    iput v12, v0, Ldc/h0;->d:I

    iput v6, v0, Ldc/h0;->e:I

    invoke-virtual {v1, v5, v0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v11

    :cond_c2
    new-instance v6, Ldc/f0;

    new-array v15, v2, [Ljava/lang/Object;

    invoke-direct {v6, v14, v15}, Ldc/f0;-><init>(I[Ljava/lang/Object;)V

    move-object/from16 v19, v6

    move v6, v2

    move v2, v12

    move-object v12, v13

    move-object/from16 v13, v19

    :goto_d0
    iget v14, v13, Ldc/f0;->b:I

    iget-object v15, v13, Ldc/f0;->a:[Ljava/lang/Object;

    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_146

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    const/16 v17, 0x1

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v8

    if-eq v8, v14, :cond_13e

    iget v8, v13, Ldc/f0;->c:I

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v18

    add-int v18, v18, v8

    rem-int v18, v18, v14

    aput-object v16, v15, v18

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v8

    add-int/lit8 v8, v8, 0x1

    iput v8, v13, Ldc/f0;->d:I

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v8

    if-ne v8, v14, :cond_127

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v8

    if-ge v8, v9, :cond_129

    shr-int/lit8 v8, v14, 0x1

    add-int/2addr v14, v8

    add-int/lit8 v14, v14, 0x1

    if-le v14, v9, :cond_10e

    move v14, v9

    :cond_10e
    iget v8, v13, Ldc/f0;->c:I

    if-nez v8, :cond_117

    invoke-static {v15, v14}, Ljava/util/Arrays;->copyOf([Ljava/lang/Object;I)[Ljava/lang/Object;

    move-result-object v8

    goto :goto_11d

    :cond_117
    new-array v8, v14, [Ljava/lang/Object;

    invoke-virtual {v13, v8}, Ldc/f0;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v8

    :goto_11d
    new-instance v14, Ldc/f0;

    invoke-virtual {v13}, Ldc/b;->size()I

    move-result v13

    invoke-direct {v14, v13, v8}, Ldc/f0;-><init>(I[Ljava/lang/Object;)V

    move-object v13, v14

    :cond_127
    const/4 v8, 0x1

    goto :goto_d0

    :cond_129
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v13}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Ldc/h0;->f:Ljava/lang/Object;

    iput-object v13, v0, Ldc/h0;->a:Ljava/lang/Object;

    iput-object v12, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iput v6, v0, Ldc/h0;->c:I

    iput v2, v0, Ldc/h0;->d:I

    iput v5, v0, Ldc/h0;->e:I

    invoke-virtual {v1, v3, v0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v11

    :cond_13e
    new-instance v1, Ljava/lang/IllegalStateException;

    const-string v2, "ring buffer is full"

    invoke-direct {v1, v2}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_146
    move v5, v6

    move-object v6, v13

    :goto_148
    invoke-virtual {v6}, Ldc/b;->size()I

    move-result v8

    if-le v8, v7, :cond_163

    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3, v6}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    iput-object v1, v0, Ldc/h0;->f:Ljava/lang/Object;

    iput-object v6, v0, Ldc/h0;->a:Ljava/lang/Object;

    iput-object v10, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iput v5, v0, Ldc/h0;->c:I

    iput v2, v0, Ldc/h0;->d:I

    iput v4, v0, Ldc/h0;->e:I

    invoke-virtual {v1, v3, v0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v11

    :cond_163
    invoke-interface {v6}, Ljava/util/Collection;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_179

    iput-object v10, v0, Ldc/h0;->f:Ljava/lang/Object;

    iput-object v10, v0, Ldc/h0;->a:Ljava/lang/Object;

    iput-object v10, v0, Ldc/h0;->b:Ljava/util/Iterator;

    iput v5, v0, Ldc/h0;->c:I

    iput v2, v0, Ldc/h0;->d:I

    iput v3, v0, Ldc/h0;->e:I

    invoke-virtual {v1, v6, v0}, Lwc/j;->a(Ljava/lang/Object;Lic/a;)V

    return-object v11

    :cond_179
    :goto_179
    sget-object v1, Lcc/r;->a:Lcc/r;

    return-object v1
.end method
