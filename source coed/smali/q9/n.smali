###### Class q9.n (q9.n)
.class public abstract Lq9/n;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lq9/n$a;

.field public static final b:Lq9/n$b;

.field public static final c:Lq9/n$b;


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lq9/n$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lq9/n;->a:Lq9/n$a;

    new-instance v0, Lq9/n$b;

    const/4 v1, -0x1

    invoke-direct {v0, v1}, Lq9/n$b;-><init>(I)V

    sput-object v0, Lq9/n;->b:Lq9/n$b;

    new-instance v0, Lq9/n$b;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Lq9/n$b;-><init>(I)V

    sput-object v0, Lq9/n;->c:Lq9/n$b;

    return-void
.end method


# virtual methods
.method public abstract a(II)Lq9/n;
.end method

.method public abstract b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Lq9/n;
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;",
            "Ljava/util/Comparator<",
            "TT;>;)",
            "Lq9/n;"
        }
    .end annotation
.end method

.method public abstract c(ZZ)Lq9/n;
.end method

.method public abstract d(ZZ)Lq9/n;
.end method

.method public abstract e()I
.end method

###### Class q9.n.a (q9.n$a)
.class public final Lq9/n$a;
.super Lq9/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# direct methods
.method public static f(I)Lq9/n;
    .registers 1

    if-gez p0, :cond_5

    sget-object p0, Lq9/n;->b:Lq9/n$b;

    return-object p0

    :cond_5
    if-lez p0, :cond_a

    sget-object p0, Lq9/n;->c:Lq9/n$b;

    return-object p0

    :cond_a
    sget-object p0, Lq9/n;->a:Lq9/n$a;

    return-object p0
.end method


# virtual methods
.method public final a(II)Lq9/n;
    .registers 3

    if-ge p1, p2, :cond_4

    const/4 p1, -0x1

    goto :goto_9

    :cond_4
    if-le p1, p2, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, 0x0

    :goto_9
    invoke-static {p1}, Lq9/n$a;->f(I)Lq9/n;

    move-result-object p1

    return-object p1
.end method

.method public final b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Lq9/n;
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;",
            "Ljava/util/Comparator<",
            "TT;>;)",
            "Lq9/n;"
        }
    .end annotation

    invoke-interface {p3, p1, p2}, Ljava/util/Comparator;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    invoke-static {p1}, Lq9/n$a;->f(I)Lq9/n;

    move-result-object p1

    return-object p1
.end method

.method public final c(ZZ)Lq9/n;
    .registers 3

    if-ne p1, p2, :cond_4

    const/4 p1, 0x0

    goto :goto_9

    :cond_4
    if-eqz p1, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, -0x1

    :goto_9
    invoke-static {p1}, Lq9/n$a;->f(I)Lq9/n;

    move-result-object p1

    return-object p1
.end method

.method public final d(ZZ)Lq9/n;
    .registers 3

    if-ne p2, p1, :cond_4

    const/4 p1, 0x0

    goto :goto_9

    :cond_4
    if-eqz p2, :cond_8

    const/4 p1, 0x1

    goto :goto_9

    :cond_8
    const/4 p1, -0x1

    :goto_9
    invoke-static {p1}, Lq9/n$a;->f(I)Lq9/n;

    move-result-object p1

    return-object p1
.end method

.method public final e()I
    .registers 2

    const/4 v0, 0x0

    return v0
.end method

###### Class q9.n.b (q9.n$b)
.class public final Lq9/n$b;
.super Lq9/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final d:I


# direct methods
.method public constructor <init>(I)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lq9/n$b;->d:I

    return-void
.end method


# virtual methods
.method public final a(II)Lq9/n;
    .registers 3

    return-object p0
.end method

.method public final b(Ljava/lang/Object;Ljava/lang/Object;Ljava/util/Comparator;)Lq9/n;
    .registers 4
    .param p1    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .param p2    # Ljava/lang/Object;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .param p3    # Ljava/util/Comparator;
        .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
        .end annotation
    .end param
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "<T:",
            "Ljava/lang/Object;",
            ">(TT;TT;",
            "Ljava/util/Comparator<",
            "TT;>;)",
            "Lq9/n;"
        }
    .end annotation

    return-object p0
.end method

.method public final c(ZZ)Lq9/n;
    .registers 3

    return-object p0
.end method

.method public final d(ZZ)Lq9/n;
    .registers 3

    return-object p0
.end method

.method public final e()I
    .registers 2

    iget v0, p0, Lq9/n$b;->d:I

    return v0
.end method
