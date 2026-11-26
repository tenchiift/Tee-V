###### Class q9.b (q9.b)
.class public abstract Lq9/b;
.super Lq9/v0;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<T:",
        "Ljava/lang/Object;",
        ">",
        "Lq9/v0<",
        "TT;>;"
    }
.end annotation


# instance fields
.field public a:Lq9/b$a;

.field public b:Ljava/lang/Object;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "TT;"
        }
    .end annotation

    .annotation runtime Lorg/checkerframework/checker/nullness/compatqual/NullableDecl;
    .end annotation
.end field


# virtual methods
.method public final hasNext()Z
    .registers 6

    iget-object v0, p0, Lq9/b;->a:Lq9/b$a;

    sget-object v1, Lq9/b$a;->d:Lq9/b$a;

    if-eq v0, v1, :cond_3f

    invoke-virtual {v0}, Ljava/lang/Enum;->ordinal()I

    move-result v0

    const/4 v2, 0x1

    if-eqz v0, :cond_3e

    const/4 v3, 0x2

    if-eq v0, v3, :cond_3c

    iput-object v1, p0, Lq9/b;->a:Lq9/b$a;

    move-object v0, p0

    check-cast v0, Lq9/q0;

    :cond_15
    iget-object v1, v0, Lq9/q0;->c:Ljava/util/Iterator;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    sget-object v4, Lq9/b$a;->c:Lq9/b$a;

    if-eqz v3, :cond_2e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    iget-object v3, v0, Lq9/q0;->d:Lq9/r0;

    iget-object v3, v3, Lq9/r0;->b:Ljava/util/Set;

    invoke-interface {v3, v1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_15

    goto :goto_31

    :cond_2e
    iput-object v4, v0, Lq9/b;->a:Lq9/b$a;

    const/4 v1, 0x0

    :goto_31
    iput-object v1, p0, Lq9/b;->b:Ljava/lang/Object;

    iget-object v0, p0, Lq9/b;->a:Lq9/b$a;

    if-eq v0, v4, :cond_3c

    sget-object v0, Lq9/b$a;->a:Lq9/b$a;

    iput-object v0, p0, Lq9/b;->a:Lq9/b$a;

    return v2

    :cond_3c
    const/4 v0, 0x0

    return v0

    :cond_3e
    return v2

    :cond_3f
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

    invoke-virtual {p0}, Lq9/b;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_10

    sget-object v0, Lq9/b$a;->b:Lq9/b$a;

    iput-object v0, p0, Lq9/b;->a:Lq9/b$a;

    iget-object v0, p0, Lq9/b;->b:Ljava/lang/Object;

    const/4 v1, 0x0

    iput-object v1, p0, Lq9/b;->b:Ljava/lang/Object;

    return-object v0

    :cond_10
    new-instance v0, Ljava/util/NoSuchElementException;

    invoke-direct {v0}, Ljava/util/NoSuchElementException;-><init>()V

    throw v0
.end method

###### Class q9.b.a (q9.b$a)
.class public final enum Lq9/b$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lq9/b$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lq9/b$a;

.field public static final enum b:Lq9/b$a;

.field public static final enum c:Lq9/b$a;

.field public static final enum d:Lq9/b$a;

.field public static final synthetic e:[Lq9/b$a;


# direct methods
.method static constructor <clinit>()V
    .registers 9

    new-instance v0, Lq9/b$a;

    const-string v1, "READY"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lq9/b$a;->a:Lq9/b$a;

    new-instance v1, Lq9/b$a;

    const-string v3, "NOT_READY"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lq9/b$a;->b:Lq9/b$a;

    new-instance v3, Lq9/b$a;

    const-string v5, "DONE"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lq9/b$a;->c:Lq9/b$a;

    new-instance v5, Lq9/b$a;

    const-string v7, "FAILED"

    const/4 v8, 0x3

    invoke-direct {v5, v7, v8}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v5, Lq9/b$a;->d:Lq9/b$a;

    const/4 v7, 0x4

    new-array v7, v7, [Lq9/b$a;

    aput-object v0, v7, v2

    aput-object v1, v7, v4

    aput-object v3, v7, v6

    aput-object v5, v7, v8

    sput-object v7, Lq9/b$a;->e:[Lq9/b$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lq9/b$a;
    .registers 2

    const-class v0, Lq9/b$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lq9/b$a;

    return-object p0
.end method

.method public static values()[Lq9/b$a;
    .registers 1

    sget-object v0, Lq9/b$a;->e:[Lq9/b$a;

    invoke-virtual {v0}, [Lq9/b$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lq9/b$a;

    return-object v0
.end method
