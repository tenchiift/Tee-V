###### Class ef.a (ef.a)
.class public final Lef/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:Ljava/io/File;

.field public final b:Ljava/io/File;

.field public final c:Ljava/io/File;

.field public final d:Ljava/io/File;

.field public volatile e:Lef/a$c;

.field public final f:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 0

    return-void
.end method

.method public constructor <init>(Ljava/io/File;)V
    .registers 5

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lef/a;->a:Ljava/io/File;

    invoke-virtual {p1}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_4f

    iput-object v0, p0, Lef/a;->b:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v0, v1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object v1

    iput-object v1, p0, Lef/a;->c:Ljava/io/File;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p1}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ".taken"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lnc/d;->B(Ljava/io/File;Ljava/lang/String;)Ljava/io/File;

    move-result-object p1

    iput-object p1, p0, Lef/a;->d:Ljava/io/File;

    sget-object p1, Lef/a$c$b;->a:Lef/a$c$b;

    iput-object p1, p0, Lef/a;->e:Lef/a$c;

    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lef/a;->f:Ljava/lang/Object;

    return-void

    :cond_4f
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "File "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string p1, " not in directory"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method


# virtual methods
.method public final a(Ljava/util/Collection;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Collection<",
            "Lef/b;",
            ">;)V"
        }
    .end annotation

    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_7

    return-void

    :cond_7
    iget-object v0, p0, Lef/a;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_a
    iget-object v1, p0, Lef/a;->e:Lef/a$c;

    instance-of v2, v1, Lef/a$c$c;

    if-eqz v2, :cond_35

    check-cast v1, Lef/a$c$c;

    iget-object v1, v1, Lef/a$c$c;->a:Ljava/lang/ref/WeakReference;

    invoke-virtual {v1}, Ljava/lang/ref/Reference;->get()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/List;

    if-ne p1, v1, :cond_35

    iget-object v1, p0, Lef/a;->b:Ljava/io/File;

    invoke-virtual {v1}, Ljava/io/File;->mkdirs()Z

    iget-object v1, p0, Lef/a;->d:Ljava/io/File;

    iget-object v2, p0, Lef/a;->a:Ljava/io/File;

    invoke-virtual {v1, v2}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    new-instance v1, Lef/a$c$a;

    check-cast p1, Ljava/util/List;

    invoke-direct {v1, p1}, Lef/a$c$a;-><init>(Ljava/util/List;)V

    iput-object v1, p0, Lef/a;->e:Lef/a$c;
    :try_end_31
    .catchall {:try_start_a .. :try_end_31} :catchall_33

    monitor-exit v0

    return-void

    :catchall_33
    move-exception p1

    goto :goto_67

    :cond_35
    :try_start_35
    iget-object v1, p0, Lef/a;->e:Lef/a$c;

    instance-of v2, v1, Lef/a$c$b;

    if-eqz v2, :cond_40

    invoke-virtual {p0}, Lef/a;->b()Ljava/util/List;

    move-result-object v1

    goto :goto_4f

    :cond_40
    instance-of v2, v1, Lef/a$c$a;

    if-eqz v2, :cond_49

    check-cast v1, Lef/a$c$a;

    iget-object v1, v1, Lef/a$c$a;->a:Ljava/util/List;

    goto :goto_4f

    :cond_49
    instance-of v1, v1, Lef/a$c$c;

    if-eqz v1, :cond_61

    sget-object v1, Ldc/u;->a:Ldc/u;

    :goto_4f
    invoke-static {v1, p1}, Lef/a$a;->a(Ljava/util/List;Ljava/util/Collection;)Ljava/util/List;

    move-result-object p1

    invoke-virtual {p0, p1}, Lef/a;->c(Ljava/util/List;)V

    new-instance v1, Lef/a$c$a;

    invoke-direct {v1, p1}, Lef/a$c$a;-><init>(Ljava/util/List;)V

    iput-object v1, p0, Lef/a;->e:Lef/a$c;

    sget-object p1, Lcc/r;->a:Lcc/r;
    :try_end_5f
    .catchall {:try_start_35 .. :try_end_5f} :catchall_33

    monitor-exit v0

    return-void

    :cond_61
    :try_start_61
    new-instance p1, Lcc/h;

    invoke-direct {p1}, Ljava/lang/RuntimeException;-><init>()V

    throw p1
    :try_end_67
    .catchall {:try_start_61 .. :try_end_67} :catchall_33

    :goto_67
    monitor-exit v0

    throw p1
.end method

.method public final b()Ljava/util/List;
    .registers 14
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Lef/b;",
            ">;"
        }
    .end annotation

    const-string v0, "Couldn\'t read "

    const-string v1, "Tracer"

    iget-object v2, p0, Lef/a;->a:Ljava/io/File;

    invoke-virtual {v2}, Ljava/io/File;->exists()Z

    move-result v3

    sget-object v4, Ldc/u;->a:Ldc/u;

    if-nez v3, :cond_f

    goto :goto_81

    :cond_f
    :try_start_f
    invoke-static {v2}, Lnc/d;->A(Ljava/io/File;)Ljava/lang/String;

    move-result-object v3

    new-instance v5, Lorg/json/JSONArray;

    invoke-direct {v5, v3}, Lorg/json/JSONArray;-><init>(Ljava/lang/String;)V

    invoke-static {}, Lag/h0;->l()Lec/b;

    move-result-object v3

    invoke-virtual {v5}, Lorg/json/JSONArray;->length()I

    move-result v6

    const/4 v7, 0x0

    :goto_21
    if-ge v7, v6, :cond_44

    invoke-virtual {v5, v7}, Lorg/json/JSONArray;->getJSONObject(I)Lorg/json/JSONObject;

    move-result-object v8

    new-instance v9, Lef/b;

    const-string v10, "event"

    invoke-virtual {v8, v10}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    const-string v11, "reason"

    invoke-virtual {v8, v11}, Lorg/json/JSONObject;->getString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    const-string v12, "count"

    invoke-virtual {v8, v12}, Lorg/json/JSONObject;->getInt(Ljava/lang/String;)I

    move-result v8

    invoke-direct {v9, v10, v11, v8}, Lef/b;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {v3, v9}, Lec/b;->add(Ljava/lang/Object;)Z

    add-int/lit8 v7, v7, 0x1

    goto :goto_21

    :cond_44
    invoke-static {v3}, Lag/h0;->j(Lec/b;)Lec/b;

    move-result-object v0
    :try_end_48
    .catch Lorg/json/JSONException; {:try_start_f .. :try_end_48} :catch_4b
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_48} :catch_49

    return-object v0

    :catch_49
    move-exception v3

    goto :goto_4d

    :catch_4b
    move-exception v3

    goto :goto_5d

    :goto_4d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    return-object v4

    :goto_5d
    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0, v3}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_6c
    invoke-static {v2}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_6f
    .catch Ljava/io/IOException; {:try_start_6c .. :try_end_6f} :catch_70

    goto :goto_81

    :catch_70
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "Couldn\'t delete "

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v1, v0}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_81
    return-object v4
.end method

.method public final c(Ljava/util/List;)V
    .registers 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lef/b;",
            ">;)V"
        }
    .end annotation

    iget-object v0, p0, Lef/a;->c:Ljava/io/File;

    iget-object v1, p0, Lef/a;->a:Ljava/io/File;

    check-cast p1, Ljava/util/Collection;

    new-instance v2, Lorg/json/JSONArray;

    invoke-direct {v2}, Lorg/json/JSONArray;-><init>()V

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_f
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lef/b;

    new-instance v4, Lorg/json/JSONObject;

    invoke-direct {v4}, Lorg/json/JSONObject;-><init>()V

    const-string v5, "event"

    iget-object v6, v3, Lef/b;->a:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "reason"

    iget-object v6, v3, Lef/b;->b:Ljava/lang/String;

    invoke-virtual {v4, v5, v6}, Lorg/json/JSONObject;->put(Ljava/lang/String;Ljava/lang/Object;)Lorg/json/JSONObject;

    const-string v5, "count"

    iget v3, v3, Lef/b;->c:I

    invoke-virtual {v4, v5, v3}, Lorg/json/JSONObject;->put(Ljava/lang/String;I)Lorg/json/JSONObject;

    invoke-virtual {v2, v4}, Lorg/json/JSONArray;->put(Ljava/lang/Object;)Lorg/json/JSONArray;

    goto :goto_f

    :cond_39
    invoke-virtual {v2}, Lorg/json/JSONArray;->toString()Ljava/lang/String;

    move-result-object p1

    :try_start_3d
    iget-object v2, p0, Lef/a;->b:Ljava/io/File;

    invoke-static {v2}, Lgf/a;->b(Ljava/io/File;)V

    invoke-static {v0, p1}, Lnc/d;->D(Ljava/io/File;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lgf/a;->c(Ljava/io/File;Ljava/io/File;)V
    :try_end_48
    .catch Ljava/io/IOException; {:try_start_3d .. :try_end_48} :catch_49

    return-void

    :catch_49
    move-exception p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v2, "Couldn\'t write "

    invoke-direct {v0, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "Tracer"

    invoke-static {v2, v0, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)I

    :try_start_5d
    invoke-static {v1}, Lgf/a;->a(Ljava/io/File;)V
    :try_end_60
    .catch Ljava/io/IOException; {:try_start_5d .. :try_end_60} :catch_61

    goto :goto_72

    :catch_61
    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "Couldn\'t delete "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v2, p1}, Landroid/util/Log;->e(Ljava/lang/String;Ljava/lang/String;)I

    :goto_72
    return-void
.end method

.method public final d()Ljava/util/Collection;
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Collection<",
            "Lef/b;",
            ">;"
        }
    .end annotation

    iget-object v0, p0, Lef/a;->e:Lef/a$c;

    instance-of v1, v0, Lef/a$c$a;

    if-eqz v1, :cond_14

    move-object v1, v0

    check-cast v1, Lef/a$c$a;

    iget-object v1, v1, Lef/a$c$a;->a:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_14

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0

    :cond_14
    instance-of v0, v0, Lef/a$c$c;

    if-eqz v0, :cond_1b

    sget-object v0, Ldc/u;->a:Ldc/u;

    return-object v0

    :cond_1b
    iget-object v0, p0, Lef/a;->f:Ljava/lang/Object;

    monitor-enter v0

    :try_start_1e
    iget-object v1, p0, Lef/a;->e:Lef/a$c;

    instance-of v2, v1, Lef/a$c$b;

    if-eqz v2, :cond_2b

    invoke-virtual {p0}, Lef/a;->b()Ljava/util/List;

    move-result-object v1

    goto :goto_33

    :catchall_29
    move-exception v1

    goto :goto_66

    :cond_2b
    instance-of v2, v1, Lef/a$c$a;

    if-eqz v2, :cond_58

    check-cast v1, Lef/a$c$a;

    iget-object v1, v1, Lef/a$c$a;->a:Ljava/util/List;

    :goto_33
    move-object v2, v1

    check-cast v2, Ljava/util/Collection;

    invoke-interface {v2}, Ljava/util/Collection;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_4b

    iget-object v2, p0, Lef/a;->a:Ljava/io/File;

    iget-object v3, p0, Lef/a;->d:Ljava/io/File;

    invoke-virtual {v2, v3}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    new-instance v2, Lef/a$c$c;

    invoke-direct {v2, v1}, Lef/a$c$c;-><init>(Ljava/util/List;)V

    iput-object v2, p0, Lef/a;->e:Lef/a$c;

    goto :goto_54

    :cond_4b
    new-instance v2, Lef/a$c$a;

    sget-object v3, Ldc/u;->a:Ldc/u;

    invoke-direct {v2, v3}, Lef/a$c$a;-><init>(Ljava/util/List;)V

    iput-object v2, p0, Lef/a;->e:Lef/a$c;

    :goto_54
    check-cast v1, Ljava/util/Collection;
    :try_end_56
    .catchall {:try_start_1e .. :try_end_56} :catchall_29

    monitor-exit v0

    return-object v1

    :cond_58
    :try_start_58
    instance-of v1, v1, Lef/a$c$c;

    if-eqz v1, :cond_60

    sget-object v1, Ldc/u;->a:Ldc/u;
    :try_end_5e
    .catchall {:try_start_58 .. :try_end_5e} :catchall_29

    monitor-exit v0

    return-object v1

    :cond_60
    :try_start_60
    new-instance v1, Lcc/h;

    invoke-direct {v1}, Ljava/lang/RuntimeException;-><init>()V

    throw v1
    :try_end_66
    .catchall {:try_start_60 .. :try_end_66} :catchall_29

    :goto_66
    monitor-exit v0

    throw v1
.end method

###### Class ef.a.C0221a (ef.a$a)
.class public final Lef/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Ljava/util/List;Ljava/util/Collection;)Ljava/util/List;
    .registers 5

    invoke-interface {p0}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_f

    check-cast p1, Ljava/lang/Iterable;

    sget-object p0, Lef/a$b;->a:Lef/a$b;

    invoke-static {p1, p0}, Ldc/s;->r0(Ljava/lang/Iterable;Ljava/util/Comparator;)Ljava/util/List;

    move-result-object p0

    return-object p0

    :cond_f
    invoke-interface {p1}, Ljava/util/Collection;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_16

    return-object p0

    :cond_16
    invoke-static {}, Lag/h0;->l()Lec/b;

    move-result-object v0

    check-cast p0, Ljava/util/Collection;

    invoke-virtual {v0, p0}, Lec/b;->addAll(Ljava/util/Collection;)Z

    invoke-interface {p1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object p0

    :goto_23
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result p1

    if-eqz p1, :cond_33

    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lef/b;

    invoke-static {v0, p1}, Lef/a$a;->b(Lec/b;Lef/b;)V

    goto :goto_23

    :cond_33
    invoke-virtual {v0}, Ldc/f;->v()I

    move-result p0

    const/16 p1, 0xf

    if-le p0, p1, :cond_69

    sget-object p0, Lsc/d;->a:Lsc/d$a;

    new-instance p1, Lsc/c;

    invoke-direct {p1, p0}, Lsc/c;-><init>(Lsc/d;)V

    const/4 p0, 0x0

    :goto_43
    invoke-virtual {v0}, Ldc/f;->v()I

    move-result v1

    const/16 v2, 0xe

    if-le v1, v2, :cond_5d

    invoke-virtual {v0}, Ldc/f;->v()I

    move-result v1

    invoke-virtual {p1, v1}, Ljava/util/Random;->nextInt(I)I

    move-result v1

    invoke-virtual {v0, v1}, Ldc/f;->w(I)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lef/b;

    iget v1, v1, Lef/b;->c:I

    add-int/2addr p0, v1

    goto :goto_43

    :cond_5d
    new-instance p1, Lef/b;

    const-string v1, "unknown"

    const-string v2, "max_size_exceeded"

    invoke-direct {p1, v1, v2, p0}, Lef/b;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-static {v0, p1}, Lef/a$a;->b(Lec/b;Lef/b;)V

    :cond_69
    invoke-static {v0}, Lag/h0;->j(Lec/b;)Lec/b;

    move-result-object p0

    return-object p0
.end method

.method public static b(Lec/b;Lef/b;)V
    .registers 10

    invoke-virtual {p0}, Lec/b;->v()I

    move-result v0

    invoke-virtual {p0}, Lec/b;->v()I

    move-result v1

    invoke-static {v1, v0}, Ldc/l;->L(II)V

    add-int/lit8 v0, v0, -0x1

    const/4 v1, 0x0

    const/4 v2, 0x0

    :goto_f
    if-gt v2, v0, :cond_3c

    add-int v3, v2, v0

    ushr-int/lit8 v3, v3, 0x1

    invoke-virtual {p0, v3}, Lec/b;->get(I)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lef/b;

    iget-object v5, p1, Lef/b;->a:Ljava/lang/String;

    iget-object v6, p1, Lef/b;->b:Ljava/lang/String;

    iget-object v7, v4, Lef/b;->a:Ljava/lang/String;

    invoke-virtual {v7, v5}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_28

    goto :goto_32

    :cond_28
    iget-object v4, v4, Lef/b;->b:Ljava/lang/String;

    invoke-virtual {v4, v6}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v5

    if-eqz v5, :cond_31

    goto :goto_32

    :cond_31
    const/4 v5, 0x0

    :goto_32
    if-gez v5, :cond_37

    add-int/lit8 v2, v3, 0x1

    goto :goto_f

    :cond_37
    if-lez v5, :cond_3f

    add-int/lit8 v0, v3, -0x1

    goto :goto_f

    :cond_3c
    add-int/lit8 v2, v2, 0x1

    neg-int v3, v2

    :cond_3f
    if-ltz v3, :cond_59

    invoke-virtual {p0, v3}, Lec/b;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Lef/b;

    iget p1, p1, Lef/b;->c:I

    new-instance v1, Lef/b;

    iget-object v2, v0, Lef/b;->a:Ljava/lang/String;

    iget-object v4, v0, Lef/b;->b:Ljava/lang/String;

    iget v0, v0, Lef/b;->c:I

    add-int/2addr v0, p1

    invoke-direct {v1, v2, v4, v0}, Lef/b;-><init>(Ljava/lang/String;Ljava/lang/String;I)V

    invoke-virtual {p0, v3, v1}, Lec/b;->set(ILjava/lang/Object;)Ljava/lang/Object;

    return-void

    :cond_59
    neg-int v0, v3

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v0, p1}, Lec/b;->add(ILjava/lang/Object;)V

    return-void
.end method

###### Class ef.a.b (ef.a$b)
.class public final Lef/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Ljava/util/Comparator<",
        "Lef/b;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lef/a$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lef/a$b;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lef/a$b;->a:Lef/a$b;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 5

    check-cast p1, Lef/b;

    check-cast p2, Lef/b;

    iget-object v0, p2, Lef/b;->a:Ljava/lang/String;

    iget-object p2, p2, Lef/b;->b:Ljava/lang/String;

    iget-object v1, p1, Lef/b;->a:Ljava/lang/String;

    invoke-virtual {v1, v0}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result v0

    if-eqz v0, :cond_11

    return v0

    :cond_11
    iget-object p1, p1, Lef/b;->b:Ljava/lang/String;

    invoke-virtual {p1, p2}, Ljava/lang/String;->compareTo(Ljava/lang/String;)I

    move-result p1

    if-eqz p1, :cond_1a

    return p1

    :cond_1a
    const/4 p1, 0x0

    return p1
.end method

###### Class ef.a.c (ef.a$c)
.class public abstract Lef/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lef/a$c$b;,
        Lef/a$c$a;,
        Lef/a$c$c;
    }
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class ef.a.c.C0222a (ef.a$c$a)
.class public final Lef/a$c$a;
.super Lef/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lef/b;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lef/b;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lef/a$c;-><init>()V

    iput-object p1, p0, Lef/a$c$a;->a:Ljava/util/List;

    return-void
.end method

###### Class ef.a.c.b (ef.a$c$b)
.class public final Lef/a$c$b;
.super Lef/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final a:Lef/a$c$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lef/a$c$b;

    invoke-direct {v0}, Lef/a$c;-><init>()V

    sput-object v0, Lef/a$c$b;->a:Lef/a$c$b;

    return-void
.end method

###### Class ef.a.c.C0223c (ef.a$c$c)
.class public final Lef/a$c$c;
.super Lef/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# instance fields
.field public final a:Ljava/lang/ref/WeakReference;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/lang/ref/WeakReference<",
            "Ljava/util/List<",
            "Lef/b;",
            ">;>;"
        }
    .end annotation
.end field


# direct methods
.method public constructor <init>(Ljava/util/List;)V
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lef/b;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Lef/a$c;-><init>()V

    new-instance v0, Ljava/lang/ref/WeakReference;

    invoke-direct {v0, p1}, Ljava/lang/ref/WeakReference;-><init>(Ljava/lang/Object;)V

    iput-object v0, p0, Lef/a$c$c;->a:Ljava/lang/ref/WeakReference;

    return-void
.end method
