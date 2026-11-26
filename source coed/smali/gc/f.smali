###### Class gc.f (gc.f)
.class public interface abstract Lgc/f;
.super Ljava/lang/Object;


# virtual methods
.method public abstract fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<R:",
            "Ljava/lang/Object;",
            ">(TR;",
            "Lpc/p<",
            "-TR;-",
            "Lgc/f$b;",
            "+TR;>;)TR;"
        }
    .end annotation
.end method

.method public abstract get(Lgc/f$c;)Lgc/f$b;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation
.end method

.method public abstract minusKey(Lgc/f$c;)Lgc/f;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation
.end method

.method public abstract plus(Lgc/f;)Lgc/f;
.end method

###### Class gc.f.a (gc.f$a)
.class public final Lgc/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lgc/f;Lgc/f;)Lgc/f;
    .registers 4

    sget-object v0, Lgc/g;->a:Lgc/g;

    if-ne p1, v0, :cond_5

    return-object p0

    :cond_5
    new-instance v0, Lah/g0;

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lah/g0;-><init>(I)V

    invoke-interface {p1, p0, v0}, Lgc/f;->fold(Ljava/lang/Object;Lpc/p;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lgc/f;

    return-object p0
.end method

###### Class gc.f.b (gc.f$b)
.class public interface abstract Lgc/f$b;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lgc/f$b$a;
    }
.end annotation


# virtual methods
.method public abstract getKey()Lgc/f$c;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Lgc/f$c<",
            "*>;"
        }
    .end annotation
.end method

###### Class gc.f.b.a (gc.f$b$a)
.class public final Lgc/f$b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public static a(Lgc/f$b;Lgc/f$c;)Lgc/f$b;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<E::",
            "Lgc/f$b;",
            ">(",
            "Lgc/f$b;",
            "Lgc/f$c<",
            "TE;>;)TE;"
        }
    .end annotation

    invoke-interface {p0}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_b

    return-object p0

    :cond_b
    const/4 p0, 0x0

    return-object p0
.end method

.method public static b(Lgc/f$b;Lgc/f$c;)Lgc/f;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lgc/f$b;",
            "Lgc/f$c<",
            "*>;)",
            "Lgc/f;"
        }
    .end annotation

    invoke-interface {p0}, Lgc/f$b;->getKey()Lgc/f$c;

    move-result-object v0

    invoke-static {v0, p1}, Lkotlin/jvm/internal/l;->a(Ljava/lang/Object;Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_c

    sget-object p0, Lgc/g;->a:Lgc/g;

    :cond_c
    return-object p0
.end method

###### Class gc.f.c (gc.f$c)
.class public interface abstract Lgc/f$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "c"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E::",
        "Lgc/f$b;",
        ">",
        "Ljava/lang/Object;"
    }
.end annotation
