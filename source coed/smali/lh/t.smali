###### Class lh.t (lh.t)
.class public final Llh/t;
.super Ljava/lang/Object;


# instance fields
.field public final a:Landroid/app/Activity;

.field public final b:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "TT;>;"
        }
    .end annotation
.end field

.field public final c:Lpc/a;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/a<",
            "Lcc/r;",
            ">;"
        }
    .end annotation
.end field

.field public final d:Lpc/l;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/l<",
            "TT;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Ljava/util/LinkedHashSet;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/LinkedHashSet<",
            "TT;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Landroid/app/Activity;Ljava/util/List;Lpc/a;Lpc/l;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/t;->a:Landroid/app/Activity;

    iput-object p2, p0, Llh/t;->b:Ljava/util/List;

    iput-object p3, p0, Llh/t;->c:Lpc/a;

    iput-object p4, p0, Llh/t;->d:Lpc/l;

    new-instance p1, Ljava/util/LinkedHashSet;

    invoke-direct {p1}, Ljava/util/LinkedHashSet;-><init>()V

    iput-object p1, p0, Llh/t;->e:Ljava/util/LinkedHashSet;

    return-void
.end method


# virtual methods
.method public final a(Lpc/p;)V
    .registers 26
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lpc/p<",
            "-",
            "Ljava/util/Collection<",
            "+TT;>;-",
            "Ljava/util/Collection<",
            "+TT;>;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    new-instance v2, Lsh/h;

    iget-object v3, v0, Llh/t;->c:Lpc/a;

    const/4 v4, 0x5

    const/4 v5, 0x0

    invoke-direct {v2, v5, v3, v4}, Lsh/h;-><init>(Ljava/lang/String;Lpc/a;I)V

    iget-object v3, v0, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {v3}, Ljava/util/AbstractCollection;->size()I

    move-result v4

    iget-object v6, v0, Llh/t;->b:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v4, " / "

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v7, 0x2

    invoke-static {v2, v4, v5, v7}, Lsh/h;->h(Lsh/h;Ljava/lang/String;Ljava/lang/Integer;I)V

    sget-object v4, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    const v5, 0x7f1304b7

    invoke-virtual {v4, v5}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Lgg/a;

    const/16 v5, 0x18

    invoke-direct {v8, v5}, Lgg/a;-><init>(I)V

    new-instance v5, Lah/b1;

    invoke-direct {v5, v7, v1, v0}, Lah/b1;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v19, 0xffde

    move-object v9, v3

    move-object v3, v4

    const/4 v4, 0x0

    move-object/from16 v18, v5

    const/4 v5, 0x0

    move-object v10, v6

    const/4 v6, 0x0

    const/4 v11, 0x2

    const/4 v7, 0x0

    move-object v12, v9

    const/4 v9, 0x0

    move-object v13, v10

    const/4 v10, 0x0

    const/4 v14, 0x2

    const/4 v11, 0x0

    move-object v15, v12

    const/4 v12, 0x0

    move-object/from16 v16, v13

    const/4 v13, 0x0

    const/16 v17, 0x2

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    move-object/from16 v21, v16

    const/16 v16, 0x0

    const/16 v22, 0x2

    const/16 v17, 0x0

    move-object/from16 v23, v20

    invoke-static/range {v2 .. v19}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    const v3, 0x7f1302dd

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v4

    invoke-virtual {v4, v3}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v3

    new-instance v7, Lgg/a;

    const/16 v4, 0x4f

    invoke-direct {v7, v4}, Lgg/a;-><init>(I)V

    new-instance v4, Llh/r;

    const/4 v5, 0x0

    invoke-direct {v4, v5, v0, v1}, Llh/r;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xffde

    move-object v1, v2

    move-object v2, v3

    const/4 v3, 0x0

    move-object/from16 v17, v4

    const/4 v4, 0x0

    const/4 v8, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    iget-object v2, v1, Lsh/h;->a:Ljava/lang/String;

    if-eqz v2, :cond_a5

    invoke-virtual {v1, v2}, Lsh/h;->i(Ljava/lang/String;)V

    :cond_a5
    move-object/from16 v6, v21

    check-cast v6, Ljava/lang/Iterable;

    invoke-interface {v6}, Ljava/lang/Iterable;->iterator()Ljava/util/Iterator;

    move-result-object v19

    :goto_ad
    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_f3

    invoke-interface/range {v19 .. v19}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    iget-object v3, v0, Llh/t;->d:Lpc/l;

    invoke-interface {v3, v2}, Lpc/l;->invoke(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    move-object/from16 v4, v23

    invoke-virtual {v4, v2}, Ljava/util/AbstractCollection;->contains(Ljava/lang/Object;)Z

    move-result v5

    move-object v15, v4

    new-instance v4, Lcg/b;

    const/4 v6, 0x2

    invoke-direct {v4, v0, v2, v1, v6}, Lcg/b;-><init>(Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v5}, Ljava/lang/Boolean;->valueOf(Z)Ljava/lang/Boolean;

    move-result-object v12

    new-instance v5, Ljg/y0;

    invoke-direct {v5, v6, v0, v2}, Ljg/y0;-><init>(ILjava/lang/Object;Ljava/lang/Object;)V

    const v18, 0xfbfa

    move-object v2, v3

    const/4 v3, 0x0

    move-object/from16 v17, v5

    const/4 v5, 0x0

    const/4 v14, 0x2

    const/4 v6, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v13, 0x0

    const/16 v22, 0x2

    const/4 v14, 0x0

    move-object/from16 v20, v15

    const/4 v15, 0x0

    const/16 v16, 0x0

    invoke-static/range {v1 .. v18}, Lsh/h;->d(Lsh/h;Ljava/lang/CharSequence;Ljava/lang/CharSequence;Lpc/l;ZZLgg/a;Ljava/lang/Integer;Lgg/a;Ljava/lang/Integer;Ljava/lang/Integer;Ljava/lang/Boolean;ZLpc/a;Lag/a0;ZLpc/a;I)V

    move-object/from16 v23, v20

    goto :goto_ad

    :cond_f3
    iget-object v2, v0, Llh/t;->a:Landroid/app/Activity;

    invoke-virtual {v1, v2}, Lsh/h;->g(Landroid/app/Activity;)V

    return-void
.end method

.method public final b(Ljava/util/Collection;Lpc/p;)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "+TT;>;",
            "Lpc/p<",
            "-",
            "Ljava/util/Collection<",
            "+TT;>;-",
            "Ljava/util/Collection<",
            "+TT;>;",
            "Lcc/r;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Llh/t;->b:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_10

    iget-object p1, p0, Llh/t;->c:Lpc/a;

    if-eqz p1, :cond_f

    invoke-interface {p1}, Lpc/a;->invoke()Ljava/lang/Object;

    :cond_f
    return-void

    :cond_10
    if-eqz p1, :cond_17

    iget-object v0, p0, Llh/t;->e:Ljava/util/LinkedHashSet;

    invoke-virtual {v0, p1}, Ljava/util/AbstractCollection;->addAll(Ljava/util/Collection;)Z

    :cond_17
    invoke-virtual {p0, p2}, Llh/t;->a(Lpc/p;)V

    return-void
.end method

###### Class lh.t.a (lh.t$a)
.class public final Llh/t$a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = null
.end annotation


# instance fields
.field public final synthetic a:Llh/t;

.field public final synthetic b:Lpc/p;


# direct methods
.method public constructor <init>(Llh/t;Lpc/p;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Llh/t$a;->a:Llh/t;

    iput-object p2, p0, Llh/t$a;->b:Lpc/p;

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 3

    :try_start_0
    iget-object v0, p0, Llh/t$a;->a:Llh/t;

    iget-object v1, p0, Llh/t$a;->b:Lpc/p;

    invoke-virtual {v0, v1}, Llh/t;->a(Lpc/p;)V
    :try_end_7
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_7} :catch_8

    return-void

    :catch_8
    move-exception v0

    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
