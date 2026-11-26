###### Class i3.a (i3.a)
.class public abstract Li3/a;
.super Ljava/lang/Object;


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

###### Class i3.a.C0245a (i3.a$a)
.class public final Li3/a$a;
.super Li3/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:I


# direct methods
.method public constructor <init>(I)V
    .registers 3

    invoke-direct {p0}, Li3/a;-><init>()V

    iput p1, p0, Li3/a$a;->a:I

    if-lez p1, :cond_8

    return-void

    :cond_8
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "px must be > 0."

    invoke-direct {p1, v0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public final equals(Ljava/lang/Object;)Z
    .registers 4

    const/4 v0, 0x1

    if-ne p0, p1, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Li3/a$a;

    if-eqz v1, :cond_11

    check-cast p1, Li3/a$a;

    iget p1, p1, Li3/a$a;->a:I

    iget v1, p0, Li3/a$a;->a:I

    if-ne v1, p1, :cond_11

    return v0

    :cond_11
    const/4 p1, 0x0

    return p1
.end method

.method public final hashCode()I
    .registers 2

    iget v0, p0, Li3/a$a;->a:I

    return v0
.end method

.method public final toString()Ljava/lang/String;
    .registers 2

    iget v0, p0, Li3/a$a;->a:I

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class i3.a.b (i3.a$b)
.class public final Li3/a$b;
.super Li3/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# static fields
.field public static final a:Li3/a$b;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Li3/a$b;

    invoke-direct {v0}, Li3/a;-><init>()V

    sput-object v0, Li3/a$b;->a:Li3/a$b;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 2

    const-string v0, "Dimension.Undefined"

    return-object v0
.end method
