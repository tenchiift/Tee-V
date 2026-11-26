###### Class u3.a (u3.a)
.class public final Lu3/a;
.super Ljava/lang/Object;

# interfaces
.implements Lbc/a;


# static fields
.field public static final c:Ljava/lang/Object;


# instance fields
.field public volatile a:Lu3/b;

.field public volatile b:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lu3/a;->c:Ljava/lang/Object;

    return-void
.end method

.method public static a(Lu3/b;)Lbc/a;
    .registers 3

    instance-of v0, p0, Lu3/a;

    if-eqz v0, :cond_5

    return-object p0

    :cond_5
    new-instance v0, Lu3/a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sget-object v1, Lu3/a;->c:Ljava/lang/Object;

    iput-object v1, v0, Lu3/a;->b:Ljava/lang/Object;

    iput-object p0, v0, Lu3/a;->a:Lu3/b;

    return-object v0
.end method


# virtual methods
.method public final get()Ljava/lang/Object;
    .registers 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    iget-object v0, p0, Lu3/a;->b:Ljava/lang/Object;

    sget-object v1, Lu3/a;->c:Ljava/lang/Object;

    if-ne v0, v1, :cond_45

    monitor-enter p0

    :try_start_7
    iget-object v0, p0, Lu3/a;->b:Ljava/lang/Object;

    if-ne v0, v1, :cond_41

    iget-object v0, p0, Lu3/a;->a:Lu3/b;

    invoke-interface {v0}, Lbc/a;->get()Ljava/lang/Object;

    move-result-object v0

    iget-object v2, p0, Lu3/a;->b:Ljava/lang/Object;

    if-eq v2, v1, :cond_39

    if-ne v2, v0, :cond_18

    goto :goto_39

    :cond_18
    new-instance v1, Ljava/lang/IllegalStateException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Scoped provider was invoked recursively returning different results: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v2, " & "

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v0, ". This is likely due to a circular dependency."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_39
    :goto_39
    iput-object v0, p0, Lu3/a;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lu3/a;->a:Lu3/b;

    goto :goto_41

    :catchall_3f
    move-exception v0

    goto :goto_43

    :cond_41
    :goto_41
    monitor-exit p0

    return-object v0

    :goto_43
    monitor-exit p0
    :try_end_44
    .catchall {:try_start_7 .. :try_end_44} :catchall_3f

    throw v0

    :cond_45
    return-object v0
.end method
