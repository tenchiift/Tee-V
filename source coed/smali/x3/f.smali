###### Class x3.f (x3.f)
.class public abstract Lx3/f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lx3/f$a;,
        Lx3/f$b;
    }
.end annotation


# virtual methods
.method public abstract a()La4/a;
.end method

.method public final b(Lp3/c;JI)J
    .registers 13

    invoke-virtual {p0}, Lx3/f;->a()La4/a;

    move-result-object v0

    invoke-interface {v0}, La4/a;->a()J

    move-result-wide v0

    sub-long/2addr p2, v0

    invoke-virtual {p0}, Lx3/f;->c()Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lx3/f$a;

    invoke-virtual {p1}, Lx3/f$a;->a()J

    move-result-wide v0

    add-int/lit8 p4, p4, -0x1

    const-wide/16 v2, 0x1

    cmp-long v4, v0, v2

    if-lez v4, :cond_21

    move-wide v2, v0

    goto :goto_23

    :cond_21
    const-wide/16 v2, 0x2

    :goto_23
    const-wide v4, 0x40c3880000000000L    # 10000.0

    invoke-static {v4, v5}, Ljava/lang/Math;->log(D)D

    move-result-wide v4

    int-to-long v6, p4

    mul-long v2, v2, v6

    long-to-double v2, v2

    invoke-static {v2, v3}, Ljava/lang/Math;->log(D)D

    move-result-wide v2

    div-double/2addr v4, v2

    const-wide/high16 v2, 0x3ff0000000000000L    # 1.0

    invoke-static {v2, v3, v4, v5}, Ljava/lang/Math;->max(DD)D

    move-result-wide v2

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    int-to-double v6, p4

    invoke-static {v4, v5, v6, v7}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v4

    long-to-double v0, v0

    mul-double v4, v4, v0

    mul-double v4, v4, v2

    double-to-long v0, v4

    invoke-static {v0, v1, p2, p3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide p2

    invoke-virtual {p1}, Lx3/f$a;->c()J

    move-result-wide v0

    invoke-static {p2, p3, v0, v1}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    return-wide p1
.end method

.method public abstract c()Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Map<",
            "Lp3/c;",
            "Lx3/f$a;",
            ">;"
        }
    .end annotation
.end method

###### Class x3.f.a (x3.f$a)
.class public abstract Lx3/f$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lx3/f;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x409
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public abstract a()J
.end method

.method public abstract b()Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/Set<",
            "Lx3/f$b;",
            ">;"
        }
    .end annotation
.end method

.method public abstract c()J
.end method

###### Class x3.f.b (x3.f$b)
.class public final enum Lx3/f$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lx3/f$b;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lx3/f$b;

.field public static final enum b:Lx3/f$b;

.field public static final enum c:Lx3/f$b;

.field public static final synthetic d:[Lx3/f$b;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lx3/f$b;

    const-string v1, "NETWORK_UNMETERED"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lx3/f$b;->a:Lx3/f$b;

    new-instance v1, Lx3/f$b;

    const-string v3, "DEVICE_IDLE"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lx3/f$b;->b:Lx3/f$b;

    new-instance v3, Lx3/f$b;

    const-string v5, "DEVICE_CHARGING"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lx3/f$b;->c:Lx3/f$b;

    const/4 v5, 0x3

    new-array v5, v5, [Lx3/f$b;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lx3/f$b;->d:[Lx3/f$b;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lx3/f$b;
    .registers 2

    const-class v0, Lx3/f$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lx3/f$b;

    return-object p0
.end method

.method public static values()[Lx3/f$b;
    .registers 1

    sget-object v0, Lx3/f$b;->d:[Lx3/f$b;

    invoke-virtual {v0}, [Lx3/f$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lx3/f$b;

    return-object v0
.end method
