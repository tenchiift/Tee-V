###### Class i7.a (i7.a)
.class public final Li7/a;
.super Ljava/lang/Object;


# static fields
.field public static final synthetic a:I


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li7/v0;

    invoke-direct {v0}, Lr7/a$a;-><init>()V

    sget-object v0, Lo7/i;->a:Lr7/a$f;

    return-void
.end method

###### Class i7.a.InterfaceC0246a (i7.a$a)
.class public interface abstract Li7/a$a;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/h;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a()Z
.end method

.method public abstract c()Ljava/lang/String;
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation
.end method

.method public abstract e()Lcom/google/android/gms/cast/ApplicationMetadata;
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation
.end method

.method public abstract getSessionId()Ljava/lang/String;
    .annotation build Landroidx/annotation/RecentlyNullable;
    .end annotation
.end method

###### Class i7.a.b (i7.a$b)
.class public final Li7/a$b;
.super Ljava/lang/Object;

# interfaces
.implements Lr7/a$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Li7/a$b$a;
    }
.end annotation


# instance fields
.field public final b:Lcom/google/android/gms/cast/CastDevice;

.field public final c:Lj7/e0;

.field public final d:Landroid/os/Bundle;

.field public final e:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Li7/a$b$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget-object v0, p1, Li7/a$b$a;->a:Lcom/google/android/gms/cast/CastDevice;

    iput-object v0, p0, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    iget-object v0, p1, Li7/a$b$a;->b:Lj7/e0;

    iput-object v0, p0, Li7/a$b;->c:Lj7/e0;

    iget-object p1, p1, Li7/a$b$a;->c:Landroid/os/Bundle;

    iput-object p1, p0, Li7/a$b;->d:Landroid/os/Bundle;

    invoke-static {}, Ljava/util/UUID;->randomUUID()Ljava/util/UUID;

    move-result-object p1

    invoke-virtual {p1}, Ljava/util/UUID;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Li7/a$b;->e:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Li7/a$b;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Li7/a$b;

    iget-object v1, p0, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    iget-object v3, p1, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    invoke-static {v1, v3}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_64

    iget-object v1, p1, Li7/a$b;->d:Landroid/os/Bundle;

    iget-object v3, p0, Li7/a$b;->d:Landroid/os/Bundle;

    if-eqz v3, :cond_57

    if-nez v1, :cond_1f

    goto :goto_57

    :cond_1f
    invoke-virtual {v3}, Landroid/os/BaseBundle;->size()I

    move-result v4

    invoke-virtual {v1}, Landroid/os/BaseBundle;->size()I

    move-result v5

    if-eq v4, v5, :cond_2a

    goto :goto_64

    :cond_2a
    invoke-virtual {v3}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v4

    invoke-virtual {v1}, Landroid/os/BaseBundle;->keySet()Ljava/util/Set;

    move-result-object v5

    invoke-interface {v4, v5}, Ljava/util/Set;->containsAll(Ljava/util/Collection;)Z

    move-result v5

    if-eqz v5, :cond_64

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3c
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_59

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-virtual {v3, v5}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v6

    invoke-virtual {v1, v5}, Landroid/os/BaseBundle;->get(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v5

    invoke-static {v6, v5}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_3c

    goto :goto_64

    :cond_57
    :goto_57
    if-ne v3, v1, :cond_64

    :cond_59
    iget-object v1, p0, Li7/a$b;->e:Ljava/lang/String;

    iget-object p1, p1, Li7/a$b;->e:Ljava/lang/String;

    invoke-static {v1, p1}, Lt7/f;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_64

    return v0

    :cond_64
    :goto_64
    return v2
.end method

.method public final hashCode()I
    .registers 5

    const/4 v0, 0x0

    invoke-static {v0}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const/4 v2, 0x4

    new-array v2, v2, [Ljava/lang/Object;

    iget-object v3, p0, Li7/a$b;->b:Lcom/google/android/gms/cast/CastDevice;

    aput-object v3, v2, v0

    const/4 v0, 0x1

    iget-object v3, p0, Li7/a$b;->d:Landroid/os/Bundle;

    aput-object v3, v2, v0

    const/4 v0, 0x2

    aput-object v1, v2, v0

    const/4 v0, 0x3

    iget-object v1, p0, Li7/a$b;->e:Ljava/lang/String;

    aput-object v1, v2, v0

    invoke-static {v2}, Ljava/util/Arrays;->hashCode([Ljava/lang/Object;)I

    move-result v0

    return v0
.end method

###### Class i7.a.b.C0247a (i7.a$b$a)
.class public final Li7/a$b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:Lcom/google/android/gms/cast/CastDevice;

.field public b:Lj7/e0;

.field public c:Landroid/os/Bundle;

###### Class i7.a.c (i7.a$c)
.class public Li7/a$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public a(I)V
    .registers 2

    return-void
.end method

.method public b(I)V
    .registers 2

    return-void
.end method

.method public c(Lcom/google/android/gms/cast/ApplicationMetadata;)V
    .registers 2

    return-void
.end method

.method public d()V
    .registers 1

    return-void
.end method

.method public e(I)V
    .registers 2

    return-void
.end method

.method public f()V
    .registers 1

    return-void
.end method

###### Class i7.a.d (i7.a$d)
.class public interface abstract Li7/a$d;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "d"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/String;)V
    .param p1    # Ljava/lang/String;
        .annotation build Landroidx/annotation/RecentlyNonNull;
        .end annotation
    .end param
.end method
