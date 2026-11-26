###### Class p9.b (p9.b)
.class public abstract Lp9/b;
.super Ljava/lang/Object;


# virtual methods
.method public abstract a(C)Z
.end method

###### Class p9.b.a (p9.b$a)
.class public abstract Lp9/b$a;
.super Lp9/b;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation

###### Class p9.b.C0304b (p9.b$b)
.class public final Lp9/b$b;
.super Lp9/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# instance fields
.field public final a:C


# direct methods
.method public constructor <init>(C)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-char p1, p0, Lp9/b$b;->a:C

    return-void
.end method


# virtual methods
.method public final a(C)Z
    .registers 3

    iget-char v0, p0, Lp9/b$b;->a:C

    if-ne p1, v0, :cond_6

    const/4 p1, 0x1

    return p1

    :cond_6
    const/4 p1, 0x0

    return p1
.end method

.method public final toString()Ljava/lang/String;
    .registers 9

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "CharMatcher.is(\'"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    const/4 v1, 0x6

    new-array v1, v1, [C

    const/16 v2, 0x5c

    const/4 v3, 0x0

    aput-char v2, v1, v3

    const/4 v2, 0x1

    const/16 v4, 0x75

    aput-char v4, v1, v2

    const/4 v2, 0x2

    aput-char v3, v1, v2

    const/4 v2, 0x3

    aput-char v3, v1, v2

    const/4 v2, 0x4

    aput-char v3, v1, v2

    const/4 v4, 0x5

    aput-char v3, v1, v4

    iget-char v4, p0, Lp9/b$b;->a:C

    :goto_22
    if-ge v3, v2, :cond_35

    rsub-int/lit8 v5, v3, 0x5

    and-int/lit8 v6, v4, 0xf

    const-string v7, "0123456789ABCDEF"

    invoke-virtual {v7, v6}, Ljava/lang/String;->charAt(I)C

    move-result v6

    aput-char v6, v1, v5

    shr-int/2addr v4, v2

    int-to-char v4, v4

    add-int/lit8 v3, v3, 0x1

    goto :goto_22

    :cond_35
    invoke-static {v1}, Ljava/lang/String;->copyValueOf([C)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "\')"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class p9.b.c (p9.b$c)
.class public abstract Lp9/b$c;
.super Lp9/b$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "c"
.end annotation


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "CharMatcher.none()"

    return-object v0
.end method

###### Class p9.b.d (p9.b$d)
.class public final Lp9/b$d;
.super Lp9/b$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "d"
.end annotation


# static fields
.field public static final a:Lp9/b$d;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lp9/b$d;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lp9/b$d;->a:Lp9/b$d;

    return-void
.end method


# virtual methods
.method public final a(C)Z
    .registers 2

    const/4 p1, 0x0

    return p1
.end method
