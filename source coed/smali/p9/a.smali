###### Class p9.a (p9.a)
.class public abstract Lp9/a;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Iterator;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Ljava/util/Iterator<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public a:Lp9/a$a;

.field public b:Ljava/lang/String;
    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation
.end field


# virtual methods
.method public final hasNext()Z
    .registers 11

    iget-object v0, p0, Lp9/a;->a:Lp9/a$a;

    sget-object v1, Lp9/a$a;->d:Lp9/a$a;

    if-eq v0, v1, :cond_b9

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_b8

    const/4 v3, 0x2

    if-eq v0, v3, :cond_b6

    iput-object v1, p0, Lp9/a;->a:Lp9/a$a;

    move-object v0, p0

    check-cast v0, Lp9/j$a;

    iget v1, v0, Lp9/j$a;->e:I

    :cond_17
    :goto_17
    iget v3, v0, Lp9/j$a;->e:I

    const/4 v4, -0x1

    sget-object v5, Lp9/a$a;->c:Lp9/a$a;

    if-eq v3, v4, :cond_a8

    move-object v6, v0

    check-cast v6, Lp9/h;

    iget-object v7, v6, Lp9/h;->g:Lp9/i;

    iget-object v7, v7, Lp9/i;->a:Lp9/b$b;

    iget-object v6, v6, Lp9/j$a;->c:Ljava/lang/CharSequence;

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v8

    invoke-static {v3, v8}, Lp9/g;->c(II)V

    :goto_2e
    if-ge v3, v8, :cond_3e

    invoke-interface {v6, v3}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v9

    invoke-virtual {v7, v9}, Lp9/b$b;->a(C)Z

    move-result v9

    if-eqz v9, :cond_3b

    goto :goto_3f

    :cond_3b
    add-int/lit8 v3, v3, 0x1

    goto :goto_2e

    :cond_3e
    const/4 v3, -0x1

    :goto_3f
    iget-object v6, v0, Lp9/j$a;->c:Ljava/lang/CharSequence;

    if-ne v3, v4, :cond_4a

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iput v4, v0, Lp9/j$a;->e:I

    goto :goto_4e

    :cond_4a
    add-int/lit8 v7, v3, 0x1

    iput v7, v0, Lp9/j$a;->e:I

    :goto_4e
    iget v7, v0, Lp9/j$a;->e:I

    if-ne v7, v1, :cond_5f

    add-int/lit8 v7, v7, 0x1

    iput v7, v0, Lp9/j$a;->e:I

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v3

    if-le v7, v3, :cond_17

    iput v4, v0, Lp9/j$a;->e:I

    goto :goto_17

    :cond_5f
    :goto_5f
    iget-object v7, v0, Lp9/j$a;->d:Lp9/b;

    if-ge v1, v3, :cond_70

    invoke-interface {v6, v1}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Lp9/b;->a(C)Z

    move-result v8

    if-eqz v8, :cond_70

    add-int/lit8 v1, v1, 0x1

    goto :goto_5f

    :cond_70
    :goto_70
    if-le v3, v1, :cond_81

    add-int/lit8 v8, v3, -0x1

    invoke-interface {v6, v8}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v8

    invoke-virtual {v7, v8}, Lp9/b;->a(C)Z

    move-result v8

    if-eqz v8, :cond_81

    add-int/lit8 v3, v3, -0x1

    goto :goto_70

    :cond_81
    iget v8, v0, Lp9/j$a;->f:I

    if-ne v8, v2, :cond_9c

    invoke-interface {v6}, Ljava/lang/CharSequence;->length()I

    move-result v3

    iput v4, v0, Lp9/j$a;->e:I

    :goto_8b
    if-le v3, v1, :cond_9f

    add-int/lit8 v0, v3, -0x1

    invoke-interface {v6, v0}, Ljava/lang/CharSequence;->charAt(I)C

    move-result v0

    invoke-virtual {v7, v0}, Lp9/b;->a(C)Z

    move-result v0

    if-eqz v0, :cond_9f

    add-int/lit8 v3, v3, -0x1

    goto :goto_8b

    :cond_9c
    sub-int/2addr v8, v2

    iput v8, v0, Lp9/j$a;->f:I

    :cond_9f
    invoke-interface {v6, v1, v3}, Ljava/lang/CharSequence;->subSequence(II)Ljava/lang/CharSequence;

    move-result-object v0

    invoke-interface {v0}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_ab

    :cond_a8
    iput-object v5, v0, Lp9/a;->a:Lp9/a$a;

    const/4 v0, 0x0

    :goto_ab
    iput-object v0, p0, Lp9/a;->b:Ljava/lang/String;

    iget-object v0, p0, Lp9/a;->a:Lp9/a$a;

    if-eq v0, v5, :cond_b6

    sget-object v0, Lp9/a$a;->a:Lp9/a$a;

    iput-object v0, p0, Lp9/a;->a:Lp9/a$a;

    return v2

    :cond_b6
    const/4 v0, 0x0

    return v0

    :cond_b8
    return v2

    :cond_b9
    new-instance v0, Ljava/lang/IllegalStateException;

    invoke-direct {v0}, Ljava/lang/IllegalStateException;-><init>()V

    throw v0
.end method

.method public final next()Ljava/lang/Object;
    .registers 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()TT;"
        }
    .end annotation

    invoke-virtual {p0}, Lp9/a;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object v0, Lp9/a$a;->b:Lp9/a$a;

    iput-object v0, p0, Lp9/a;->a:Lp9/a$a;

    iget-object v0, p0, Lp9/a;->b:Ljava/lang/String;

    const/4 v1, 0x0

    iput-object v1, p0, Lp9/a;->b:Ljava/lang/String;

    return-object v0

    :cond_10
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

.method public final remove()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method

###### Class p9.a.EnumC0303a (p9.a$a)
.class public final enum Lp9/a$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lp9/a$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lp9/a$a;

.field public static final enum b:Lp9/a$a;

.field public static final enum c:Lp9/a$a;

.field public static final enum d:Lp9/a$a;

.field public static final synthetic e:[Lp9/a$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lp9/a$a;

    const-string v1, "READY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lp9/a$a;->a:Lp9/a$a;

    new-instance v1, Lp9/a$a;

    const-string v3, "NOT_READY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lp9/a$a;->b:Lp9/a$a;

    new-instance v3, Lp9/a$a;

    const-string v5, "DONE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lp9/a$a;->c:Lp9/a$a;

    new-instance v5, Lp9/a$a;

    const-string v7, "FAILED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lp9/a$a;->d:Lp9/a$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lp9/a$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lp9/a$a;->e:[Lp9/a$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lp9/a$a;
    .registers 2

    const-class v0, Lp9/a$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lp9/a$a;

    return-object p0
.end method

.method public static values()[Lp9/a$a;
    .registers 1

    sget-object v0, Lp9/a$a;->e:[Lp9/a$a;

    invoke-virtual {v0}, [Lp9/a$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lp9/a$a;

    return-object v0
.end method
