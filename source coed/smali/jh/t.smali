###### Class jh.t (jh.t)
.class public final Ljh/t;
.super Ljava/lang/Object;


# virtual methods
.method public final a(Ljava/lang/String;Ljh/j;Lah/d5$a;I)Ljava/util/ArrayList;
    .registers 20

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    :try_start_a
    new-instance v13, Ljh/o;

    move-object v4, p0

    move-object/from16 v1, p2

    move-object/from16 v5, p3

    move/from16 v3, p4

    move-object v0, v13

    invoke-direct/range {v0 .. v6}, Ljh/o;-><init>(Ljh/j;Ljava/util/ArrayList;ILjh/t;Lah/d5$a;Ljava/util/ArrayList;)V

    move-object v13, v0

    const/16 v14, 0x3e

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    move-object/from16 v7, p1

    invoke-static/range {v7 .. v14}, Lbg/f;->p(Ljava/lang/String;Ljava/util/Map;ZLpc/p;Lah/e4;Lvg/f0;Lpc/l;I)V
    :try_end_24
    .catch Ljava/lang/Exception; {:try_start_a .. :try_end_24} :catch_54

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {v6}, Ljava/util/ArrayList;->size()I

    move-result v1

    const/4 v3, 0x0

    :goto_2e
    if-ge v3, v1, :cond_53

    invoke-virtual {v6, v3}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v4

    add-int/lit8 v3, v3, 0x1

    move-object v5, v4

    check-cast v5, Ljh/j;

    iget-object v7, v5, Ljh/j;->l:Ljava/lang/String;

    invoke-static {v2, v7}, Ldc/s;->U(Ljava/lang/Iterable;Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4f

    iget-object v5, v5, Ljh/j;->g:Ljava/lang/Integer;

    if-nez v5, :cond_46

    goto :goto_2e

    :cond_46
    invoke-virtual {v5}, Ljava/lang/Integer;->intValue()I

    move-result v5

    const/16 v7, 0x141

    if-eq v5, v7, :cond_4f

    goto :goto_2e

    :cond_4f
    invoke-virtual {v0, v4}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_2e

    :cond_53
    return-object v0

    :catch_54
    move-exception v0

    move-object/from16 v5, p3

    iget-object v1, v5, Lah/d5$a;->a:Ljava/util/concurrent/ConcurrentLinkedQueue;

    invoke-virtual {v0}, Ljava/lang/Throwable;->getMessage()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "error ("

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ")"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/util/concurrent/ConcurrentLinkedQueue;->add(Ljava/lang/Object;)Z

    invoke-static {v0}, Log/b0;->b(Ljava/lang/Exception;)V

    return-object v6
.end method

###### Class jh.o (jh.o)
.class public final synthetic Ljh/o;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Ljh/j;

.field public final synthetic b:Ljava/util/ArrayList;

.field public final synthetic c:I

.field public final synthetic d:Ljh/t;

.field public final synthetic e:Lah/d5$a;

.field public final synthetic f:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Ljh/j;Ljava/util/ArrayList;ILjh/t;Lah/d5$a;Ljava/util/ArrayList;)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/o;->a:Ljh/j;

    iput-object p2, p0, Ljh/o;->b:Ljava/util/ArrayList;

    iput p3, p0, Ljh/o;->c:I

    iput-object p4, p0, Ljh/o;->d:Ljh/t;

    iput-object p5, p0, Ljh/o;->e:Lah/d5$a;

    iput-object p6, p0, Ljh/o;->f:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    iget-object v2, p0, Ljh/o;->a:Ljh/j;

    iget-object v3, p0, Ljh/o;->b:Ljava/util/ArrayList;

    iget v4, p0, Ljh/o;->c:I

    iget-object v5, p0, Ljh/o;->d:Ljh/t;

    iget-object v6, p0, Ljh/o;->e:Lah/d5$a;

    iget-object v7, p0, Ljh/o;->f:Ljava/util/ArrayList;

    check-cast p1, Ljava/io/Reader;

    sget-object v0, Lag/k;->a:Lcc/n;

    invoke-static {p1}, Lag/k;->e(Ljava/io/Reader;)Landroid/util/JsonReader;

    move-result-object v1

    :try_start_14
    new-instance v0, Ljh/p;

    invoke-direct/range {v0 .. v7}, Ljh/p;-><init>(Landroid/util/JsonReader;Ljh/j;Ljava/util/ArrayList;ILjh/t;Lah/d5$a;Ljava/util/ArrayList;)V

    invoke-static {v1, v0}, Lag/k;->d(Landroid/util/JsonReader;Lpc/l;)V
    :try_end_1c
    .catch Ljava/lang/Exception; {:try_start_14 .. :try_end_1c} :catch_27
    .catchall {:try_start_14 .. :try_end_1c} :catchall_24

    :try_start_1c
    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_1e
    .catchall {:try_start_1c .. :try_end_1e} :catchall_24

    invoke-virtual {v1}, Landroid/util/JsonReader;->close()V

    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1

    :catchall_24
    move-exception v0

    move-object p1, v0

    goto :goto_2a

    :catch_27
    move-exception v0

    move-object p1, v0

    :try_start_29
    throw p1
    :try_end_2a
    .catchall {:try_start_29 .. :try_end_2a} :catchall_24

    :goto_2a
    :try_start_2a
    throw p1
    :try_end_2b
    .catchall {:try_start_2a .. :try_end_2b} :catchall_2b

    :catchall_2b
    move-exception v0

    invoke-static {v1, p1}, Ljd/a;->c(Ljava/io/Closeable;Ljava/lang/Throwable;)V

    throw v0
.end method

###### Class jh.p (jh.p)
.class public final synthetic Ljh/p;
.super Ljava/lang/Object;

# interfaces
.implements Lpc/l;


# instance fields
.field public final synthetic a:Landroid/util/JsonReader;

.field public final synthetic b:Ljh/j;

.field public final synthetic c:Ljava/util/ArrayList;

.field public final synthetic d:I

.field public final synthetic e:Ljh/t;

.field public final synthetic f:Lah/d5$a;

.field public final synthetic g:Ljava/util/ArrayList;


# direct methods
.method public synthetic constructor <init>(Landroid/util/JsonReader;Ljh/j;Ljava/util/ArrayList;ILjh/t;Lah/d5$a;Ljava/util/ArrayList;)V
    .registers 8

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Ljh/p;->a:Landroid/util/JsonReader;

    iput-object p2, p0, Ljh/p;->b:Ljh/j;

    iput-object p3, p0, Ljh/p;->c:Ljava/util/ArrayList;

    iput p4, p0, Ljh/p;->d:I

    iput-object p5, p0, Ljh/p;->e:Ljh/t;

    iput-object p6, p0, Ljh/p;->f:Lah/d5$a;

    iput-object p7, p0, Ljh/p;->g:Ljava/util/ArrayList;

    return-void
.end method


# virtual methods
.method public final invoke(Ljava/lang/Object;)Ljava/lang/Object;
    .registers 10

    check-cast p1, Ljava/lang/String;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result v0

    const v1, 0x2467f7fc

    iget-object v4, p0, Ljh/p;->a:Landroid/util/JsonReader;

    iget-object v3, p0, Ljh/p;->b:Ljh/j;

    if-eq v0, v1, :cond_88

    const v1, 0x3a82bf8b

    iget-object v6, p0, Ljh/p;->g:Ljava/util/ArrayList;

    if-eq v0, v1, :cond_38

    const v1, 0x556423d0

    if-eq v0, v1, :cond_1d

    goto/16 :goto_99

    :cond_1d
    const-string v0, "channels"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_27

    goto/16 :goto_99

    :cond_27
    new-instance v5, Lkotlin/jvm/internal/a0;

    invoke-direct {v5}, Lkotlin/jvm/internal/a0;-><init>()V

    sget-object p1, Lag/k;->a:Lcc/n;

    new-instance v2, Ljh/q;

    const/4 v7, 0x0

    invoke-direct/range {v2 .. v7}, Ljh/q;-><init>(Ljava/lang/Comparable;Ljava/lang/Object;Ljava/lang/Object;Ljava/lang/Object;I)V

    invoke-static {v4, v2}, Lag/k;->a(Landroid/util/JsonReader;Lpc/a;)Ljava/util/List;

    goto :goto_9c

    :cond_38
    const-string v0, "next_page_url"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_41

    goto :goto_99

    :cond_41
    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lag/h0;->E(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    if-eqz p1, :cond_9c

    iget-object v0, p0, Ljh/p;->c:Ljava/util/ArrayList;

    invoke-virtual {v0, p1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    const/4 v0, 0x5

    iget v1, p0, Ljh/p;->d:I

    if-ge v1, v0, :cond_63

    add-int/lit8 v1, v1, 0x1

    iget-object v0, p0, Ljh/p;->e:Ljh/t;

    iget-object v2, p0, Ljh/p;->f:Lah/d5$a;

    invoke-virtual {v0, p1, v3, v2, v1}, Ljh/t;->a(Ljava/lang/String;Ljh/j;Lah/d5$a;I)Ljava/util/ArrayList;

    move-result-object p1

    invoke-virtual {v6, p1}, Ljava/util/ArrayList;->addAll(Ljava/util/Collection;)Z

    goto :goto_9c

    :cond_63
    new-instance v0, Ljh/j;

    sget-object v1, Lng/j;->d:Lng/j;

    invoke-direct {v0, v3, v1}, Ljh/j;-><init>(Ljh/j;Lng/j;)V

    sget-object v1, Lstudio/scillarium/ottnavigator/b;->g:Lstudio/scillarium/ottnavigator/b;

    invoke-static {}, Lstudio/scillarium/ottnavigator/b$a;->a()Lstudio/scillarium/ottnavigator/b;

    move-result-object v1

    const v2, 0x7f13039c

    invoke-virtual {v1, v2}, Landroid/content/Context;->getString(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljh/j;->k(Ljava/lang/String;)V

    const/16 v1, 0x141

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    iput-object v1, v0, Ljh/j;->g:Ljava/lang/Integer;

    iput-object p1, v0, Ljh/j;->l:Ljava/lang/String;

    invoke-virtual {v6, v0}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9c

    :cond_88
    const-string v0, "background-image"

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_99

    invoke-virtual {v4}, Landroid/util/JsonReader;->nextString()Ljava/lang/String;

    move-result-object p1

    if-eqz v3, :cond_9c

    iput-object p1, v3, Ljh/j;->i:Ljava/lang/String;

    goto :goto_9c

    :cond_99
    :goto_99
    invoke-virtual {v4}, Landroid/util/JsonReader;->skipValue()V

    :cond_9c
    :goto_9c
    sget-object p1, Lcc/r;->a:Lcc/r;

    return-object p1
.end method
