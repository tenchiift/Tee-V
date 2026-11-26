###### Class og.d (og.d)
.class public final Log/d;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic a:Ljava/util/ArrayList;

.field public final synthetic b:Ljava/util/HashSet;

.field public final synthetic c:Lstudio/scillarium/ottnavigator/b;

.field public final synthetic d:Ljava/lang/Object;

.field public final synthetic e:J


# direct methods
.method public constructor <init>(Ljava/util/ArrayList;Ljava/util/HashSet;Lstudio/scillarium/ottnavigator/b;Ljava/util/List;J)V
    .registers 7

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Log/d;->a:Ljava/util/ArrayList;

    iput-object p2, p0, Log/d;->b:Ljava/util/HashSet;

    iput-object p3, p0, Log/d;->c:Lstudio/scillarium/ottnavigator/b;

    iput-object p4, p0, Log/d;->d:Ljava/lang/Object;

    iput-wide p5, p0, Log/d;->e:J

    return-void
.end method


# virtual methods
.method public final run()V
    .registers 11

    :try_start_0
    iget-object v0, p0, Log/d;->a:Ljava/util/ArrayList;

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v1
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_6} :catch_50

    const/4 v2, 0x0

    :cond_7
    :goto_7
    const-string v3, "channel_id"

    iget-wide v4, p0, Log/d;->e:J

    iget-object v6, p0, Log/d;->c:Lstudio/scillarium/ottnavigator/b;

    iget-object v7, p0, Log/d;->b:Ljava/util/HashSet;

    if-ge v2, v1, :cond_52

    :try_start_11
    invoke-virtual {v0, v2}, Ljava/util/ArrayList;->get(I)Ljava/lang/Object;

    move-result-object v8

    add-int/lit8 v2, v2, 0x1

    check-cast v8, Ljh/j;

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    invoke-virtual {v9}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_7

    iget-object v9, v8, Ljh/j;->c:Lfg/c;

    invoke-virtual {v9}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {v6, v8}, Log/e;->a(Landroid/content/Context;Ljh/j;)Ld2/d$a;

    move-result-object v7

    iget-object v7, v7, Ld2/b$a;->a:Landroid/content/ContentValues;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v4

    invoke-virtual {v7, v3, v4}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v3

    sget-object v4, Ld2/e$b;->a:Landroid/net/Uri;

    new-instance v5, Ld2/d;

    invoke-direct {v5}, Ljava/lang/Object;-><init>()V

    iput-object v7, v5, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v5}, Ld2/d;->a()Landroid/content/ContentValues;

    move-result-object v5

    invoke-virtual {v3, v4, v5}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;

    goto :goto_7

    :catch_50
    move-exception v0

    goto :goto_9c

    :cond_52
    iget-object v0, p0, Log/d;->d:Ljava/lang/Object;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_58
    :goto_58
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_9b

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljh/j;

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/HashSet;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_58

    iget-object v2, v1, Ljh/j;->c:Lfg/c;

    invoke-virtual {v2}, Lfg/c;->e()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v7, v2}, Ljava/util/HashSet;->add(Ljava/lang/Object;)Z

    invoke-static {v6, v1}, Log/e;->a(Landroid/content/Context;Ljh/j;)Ld2/d$a;

    move-result-object v1

    iget-object v1, v1, Ld2/b$a;->a:Landroid/content/ContentValues;

    invoke-static {v4, v5}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v2

    invoke-virtual {v1, v3, v2}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Long;)V

    invoke-virtual {v6}, Landroid/content/Context;->getContentResolver()Landroid/content/ContentResolver;

    move-result-object v2

    sget-object v8, Ld2/e$b;->a:Landroid/net/Uri;

    new-instance v9, Ld2/d;

    invoke-direct {v9}, Ljava/lang/Object;-><init>()V

    iput-object v1, v9, Ld2/b;->a:Landroid/content/ContentValues;

    invoke-virtual {v9}, Ld2/d;->a()Landroid/content/ContentValues;

    move-result-object v1

    invoke-virtual {v2, v8, v1}, Landroid/content/ContentResolver;->insert(Landroid/net/Uri;Landroid/content/ContentValues;)Landroid/net/Uri;
    :try_end_9a
    .catch Ljava/lang/Exception; {:try_start_11 .. :try_end_9a} :catch_50

    goto :goto_58

    :cond_9b
    return-void

    :goto_9c
    const/4 v1, 0x0

    invoke-static {v0, v1}, Lag/g0;->b(Ljava/lang/Exception;Ljava/lang/String;)V

    return-void
.end method
