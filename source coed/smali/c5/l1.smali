###### Class c5.l1 (c5.l1)
.class public final Lc5/l1;
.super Ljava/lang/Object;


# static fields
.field public static final b:Lc5/l1;


# instance fields
.field public final a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 2

    new-instance v0, Lc5/l1;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lc5/l1;-><init>(Z)V

    sput-object v0, Lc5/l1;->b:Lc5/l1;

    return-void
.end method

.method public constructor <init>(Z)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lc5/l1;->a:Z

    return-void
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    if-ne p0, p1, :cond_3

    goto :goto_16

    :cond_3
    if-eqz p1, :cond_18

    const-class v0, Lc5/l1;

    invoke-virtual {p1}, Ljava/lang/Object;->getClass()Ljava/lang/Class;

    move-result-object v1

    if-eq v0, v1, :cond_e

    goto :goto_18

    :cond_e
    check-cast p1, Lc5/l1;

    iget-boolean v0, p0, Lc5/l1;->a:Z

    iget-boolean p1, p1, Lc5/l1;->a:Z

    if-ne v0, p1, :cond_18

    :goto_16
    const/4 p1, 0x1

    return p1

    :cond_18
    :goto_18
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget-boolean v0, p0, Lc5/l1;->a:Z

    xor-int/lit8 v0, v0, 0x1

    return v0
.end method
