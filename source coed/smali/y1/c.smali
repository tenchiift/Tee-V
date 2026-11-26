###### Class y1.c (y1.c)
.class public final Ly1/c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Ly1/c$a;,
        Ly1/c$b;
    }
.end annotation


# instance fields
.field public final a:Lp/b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lp/b<",
            "Ljava/lang/String;",
            "Ly1/c$b;",
            ">;"
        }
    .end annotation
.end field

.field public b:Z

.field public c:Landroid/os/Bundle;

.field public d:Z

.field public e:Ly1/a$a;

.field public f:Z


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lp/b;

    invoke-direct {v0}, Lp/b;-><init>()V

    iput-object v0, p0, Ly1/c;->a:Lp/b;

    const/4 v0, 0x1

    iput-boolean v0, p0, Ly1/c;->f:Z

    return-void
.end method


# virtual methods
.method public final a(Ljava/lang/String;)Landroid/os/Bundle;
    .registers 5

    iget-boolean v0, p0, Ly1/c;->d:Z

    if-eqz v0, :cond_23

    iget-object v0, p0, Ly1/c;->c:Landroid/os/Bundle;

    const/4 v1, 0x0

    if-eqz v0, :cond_22

    invoke-virtual {v0, p1}, Landroid/os/Bundle;->getBundle(Ljava/lang/String;)Landroid/os/Bundle;

    move-result-object v0

    iget-object v2, p0, Ly1/c;->c:Landroid/os/Bundle;

    if-eqz v2, :cond_14

    invoke-virtual {v2, p1}, Landroid/os/Bundle;->remove(Ljava/lang/String;)V

    :cond_14
    iget-object p1, p0, Ly1/c;->c:Landroid/os/Bundle;

    if-eqz p1, :cond_1f

    invoke-virtual {p1}, Landroid/os/BaseBundle;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_1f

    return-object v0

    :cond_1f
    iput-object v1, p0, Ly1/c;->c:Landroid/os/Bundle;

    return-object v0

    :cond_22
    return-object v1

    :cond_23
    new-instance p1, Ljava/lang/IllegalStateException;

    const-string v0, "You can consumeRestoredStateForKey only after super.onCreate of corresponding component"

    invoke-direct {p1, v0}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final b()Ly1/c$b;
    .registers 5

    iget-object v0, p0, Ly1/c;->a:Lp/b;

    invoke-virtual {v0}, Lp/b;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_6
    move-object v1, v0

    check-cast v1, Lp/b$e;

    invoke-virtual {v1}, Lp/b$e;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2a

    invoke-virtual {v1}, Lp/b$e;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ly1/c$b;

    const-string v3, "androidx.lifecycle.internal.SavedStateHandlesProvider"

    invoke-static {v2, v3}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_6

    return-object v1

    :cond_2a
    const/4 v0, 0x0

    return-object v0
.end method

.method public final c(Ljava/lang/String;Ly1/c$b;)V
    .registers 5

    iget-object v0, p0, Ly1/c;->a:Lp/b;

    invoke-virtual {v0, p1}, Lp/b;->a(Ljava/lang/Object;)Lp/b$c;

    move-result-object v1

    if-eqz v1, :cond_b

    iget-object p1, v1, Lp/b$c;->b:Ljava/lang/Object;

    goto :goto_26

    :cond_b
    new-instance v1, Lp/b$c;

    invoke-direct {v1, p1, p2}, Lp/b$c;-><init>(Ljava/lang/Object;Ljava/lang/Object;)V

    iget p1, v0, Lp/b;->d:I

    add-int/lit8 p1, p1, 0x1

    iput p1, v0, Lp/b;->d:I

    iget-object p1, v0, Lp/b;->b:Lp/b$c;

    if-nez p1, :cond_1f

    iput-object v1, v0, Lp/b;->a:Lp/b$c;

    iput-object v1, v0, Lp/b;->b:Lp/b$c;

    goto :goto_25

    :cond_1f
    iput-object v1, p1, Lp/b$c;->c:Lp/b$c;

    iput-object p1, v1, Lp/b$c;->d:Lp/b$c;

    iput-object v1, v0, Lp/b;->b:Lp/b$c;

    :goto_25
    const/4 p1, 0x0

    :goto_26
    check-cast p1, Ly1/c$b;

    if-nez p1, :cond_2b

    return-void

    :cond_2b
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string p2, "SavedStateProvider with the given key is already registered"

    invoke-direct {p1, p2}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method public final d()V
    .registers 6

    const-class v0, Landroidx/lifecycle/i$a;

    iget-boolean v1, p0, Ly1/c;->f:Z

    if-eqz v1, :cond_41

    iget-object v1, p0, Ly1/c;->e:Ly1/a$a;

    if-nez v1, :cond_f

    new-instance v1, Ly1/a$a;

    invoke-direct {v1, p0}, Ly1/a$a;-><init>(Ly1/c;)V

    :cond_f
    iput-object v1, p0, Ly1/c;->e:Ly1/a$a;

    const/4 v1, 0x0

    :try_start_12
    invoke-virtual {v0, v1}, Ljava/lang/Class;->getDeclaredConstructor([Ljava/lang/Class;)Ljava/lang/reflect/Constructor;
    :try_end_15
    .catch Ljava/lang/NoSuchMethodException; {:try_start_12 .. :try_end_15} :catch_23

    iget-object v1, p0, Ly1/c;->e:Ly1/a$a;

    if-eqz v1, :cond_22

    invoke-virtual {v0}, Ljava/lang/Class;->getName()Ljava/lang/String;

    move-result-object v0

    iget-object v1, v1, Ly1/a$a;->a:Ljava/util/LinkedHashSet;

    invoke-interface {v1, v0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_22
    return-void

    :catch_23
    move-exception v1

    new-instance v2, Ljava/lang/IllegalArgumentException;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Class "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0}, Ljava/lang/Class;->getSimpleName()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " must have default constructor in order to be automatically recreated"

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0, v1}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;Ljava/lang/Throwable;)V

    throw v2

    :cond_41
    new-instance v0, Ljava/lang/IllegalStateException;

    const-string v1, "Can not perform this action after onSaveInstanceState"

    invoke-direct {v0, v1}, Ljava/lang/IllegalStateException;-><init>(Ljava/lang/String;)V

    throw v0
.end method

###### Class y1.c.a (y1.c$a)
.class public interface abstract Ly1/c$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Ly1/e;)V
.end method

###### Class y1.c.b (y1.c$b)
.class public interface abstract Ly1/c$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a()Landroid/os/Bundle;
.end method
