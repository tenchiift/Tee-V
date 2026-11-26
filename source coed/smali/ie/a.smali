###### Class ie.a (ie.a)
.class public final Lie/a;
.super Ljava/lang/Object;


# instance fields
.field public final a:I

.field public final b:I

.field public final c:I

.field public final d:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lie/b;",
            ">;"
        }
    .end annotation
.end field

.field public final e:Z

.field public f:Lle/u;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lle/u<",
            "Lle/q;",
            ">;"
        }
    .end annotation
.end field

.field public g:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lie/a$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lie/a$a;->a:I

    iput v0, p0, Lie/a;->a:I

    const/4 v0, 0x0

    iput v0, p0, Lie/a;->b:I

    iget-boolean p1, p1, Lie/a$a;->b:Z

    if-eqz p1, :cond_11

    const v0, 0x8000

    :cond_11
    iput-boolean p1, p0, Lie/a;->e:Z

    iput v0, p0, Lie/a;->c:I

    sget-object p1, Ljava/util/Collections;->EMPTY_LIST:Ljava/util/List;

    iput-object p1, p0, Lie/a;->d:Ljava/util/List;

    return-void
.end method

.method public constructor <init>(Lle/u;)V
    .registers 8
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lle/u<",
            "Lle/q;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iget v0, p1, Lle/u;->d:I

    iput v0, p0, Lie/a;->a:I

    iget-wide v0, p1, Lle/u;->e:J

    const/16 v2, 0x10

    shr-long v2, v0, v2

    const-wide/16 v4, 0xff

    and-long/2addr v2, v4

    long-to-int v3, v2

    iput v3, p0, Lie/a;->b:I

    long-to-int v2, v0

    const v3, 0xffff

    and-int/2addr v2, v3

    iput v2, p0, Lie/a;->c:I

    const-wide/32 v2, 0x8000

    and-long/2addr v0, v2

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-lez v4, :cond_26

    const/4 v0, 0x1

    goto :goto_27

    :cond_26
    const/4 v0, 0x0

    :goto_27
    iput-boolean v0, p0, Lie/a;->e:Z

    iget-object v0, p1, Lle/u;->f:Lle/h;

    check-cast v0, Lle/q;

    iget-object v0, v0, Lle/q;->c:Ljava/util/List;

    iput-object v0, p0, Lie/a;->d:Ljava/util/List;

    iput-object p1, p0, Lie/a;->f:Lle/u;

    return-void
.end method


# virtual methods
.method public final toString()Ljava/lang/String;
    .registers 6

    iget-object v0, p0, Lie/a;->g:Ljava/lang/String;

    if-nez v0, :cond_74

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "EDNS: version: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget v1, p0, Lie/a;->b:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", flags:"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-boolean v1, p0, Lie/a;->e:Z

    if-eqz v1, :cond_1e

    const-string v1, " do"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1e
    const-string v1, "; udp: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget v1, p0, Lie/a;->a:I

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    iget-object v1, p0, Lie/a;->d:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_6e

    const/16 v2, 0xa

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_39
    :goto_39
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_6e

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lie/b;

    invoke-virtual {v3}, Lie/b;->b()Lie/a$b;

    move-result-object v4

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v4, ": "

    invoke-virtual {v0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    iget-object v4, v3, Lie/b;->e:Ljava/lang/String;

    if-nez v4, :cond_5f

    invoke-virtual {v3}, Lie/b;->a()Ljava/lang/StringBuilder;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    iput-object v4, v3, Lie/b;->e:Ljava/lang/String;

    :cond_5f
    iget-object v3, v3, Lie/b;->e:Ljava/lang/String;

    invoke-virtual {v0, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_39

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    goto :goto_39

    :cond_6e
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lie/a;->g:Ljava/lang/String;

    :cond_74
    iget-object v0, p0, Lie/a;->g:Ljava/lang/String;

    return-object v0
.end method

###### Class ie.a.C0250a (ie.a$a)
.class public final Lie/a$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public a:I

.field public b:Z

###### Class ie.a.b (ie.a$b)
.class public final enum Lie/a$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lie/a$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum b:Lie/a$b;

.field public static final enum c:Lie/a$b;

.field public static final d:Ljava/util/HashMap;

.field public static final synthetic e:[Lie/a$b;


# instance fields
.field public final a:I


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lie/a$b;

    const/4 v1, -0x1

    const-string v2, "UNKNOWN"

    const/4 v3, 0x0

    invoke-direct {v0, v2, v3, v1}, Lie/a$b;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lie/a$b;->b:Lie/a$b;

    new-instance v1, Lie/a$b;

    const/4 v2, 0x3

    const-string v4, "NSID"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v2}, Lie/a$b;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lie/a$b;->c:Lie/a$b;

    const/4 v2, 0x2

    new-array v2, v2, [Lie/a$b;

    aput-object v0, v2, v3

    aput-object v1, v2, v5

    sput-object v2, Lie/a$b;->e:[Lie/a$b;

    new-instance v0, Ljava/util/HashMap;

    invoke-static {}, Lie/a$b;->values()[Lie/a$b;

    move-result-object v1

    array-length v1, v1

    invoke-direct {v0, v1}, Ljava/util/HashMap;-><init>(I)V

    sput-object v0, Lie/a$b;->d:Ljava/util/HashMap;

    invoke-static {}, Lie/a$b;->values()[Lie/a$b;

    move-result-object v0

    array-length v1, v0

    :goto_30
    if-ge v3, v1, :cond_42

    aget-object v2, v0, v3

    sget-object v4, Lie/a$b;->d:Ljava/util/HashMap;

    iget v5, v2, Lie/a$b;->a:I

    invoke-static {v5}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    invoke-virtual {v4, v5, v2}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v3, v3, 0x1

    goto :goto_30

    :cond_42
    return-void
.end method

.method public constructor <init>(Ljava/lang/String;II)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lie/a$b;->a:I

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lie/a$b;
    .registers 2

    const-class v0, Lie/a$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lie/a$b;

    return-object p0
.end method

.method public static values()[Lie/a$b;
    .registers 1

    sget-object v0, Lie/a$b;->e:[Lie/a$b;

    invoke-virtual {v0}, [Lie/a$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lie/a$b;

    return-object v0
.end method
