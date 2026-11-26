###### Class com.applovin.impl.d5 (com.applovin.impl.d5)
.class public Lcom/applovin/impl/d5;
.super Ljava/lang/Object;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Ljava/util/Map;

.field private final c:Ljava/lang/Object;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/d5;->b:Ljava/util/Map;

    new-instance v0, Ljava/lang/Object;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lcom/applovin/impl/d5;->c:Ljava/lang/Object;

    iput-object p1, p0, Lcom/applovin/impl/d5;->a:Lcom/applovin/impl/sdk/l;

    return-void
.end method

.method private a(Lcom/applovin/impl/f5;Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)Ljava/lang/String;
    .registers 7

    invoke-virtual {p1}, Lcom/applovin/impl/m3;->c()Ljava/lang/String;

    move-result-object v0

    sget-object v1, Lcom/applovin/impl/d5$a;->a:[I

    invoke-virtual {p1}, Lcom/applovin/impl/f5;->t()Lcom/applovin/impl/d5$b;

    move-result-object p1

    invoke-virtual {p1}, Ljava/lang/Enum;->ordinal()I

    move-result p1

    aget p1, v1, p1

    const/4 v1, 0x1

    const-string v2, "_"

    if-eq p1, v1, :cond_1e

    const/4 p3, 0x2

    if-eq p1, p3, :cond_19

    return-object v0

    :cond_19
    invoke-static {v0, v2, p2}, La9/b;->c(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1e
    invoke-static {v0, v2}, Landroidx/appcompat/app/t;->f(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/StringBuilder;

    move-result-object p1

    invoke-virtual {p3}, Lcom/applovin/mediation/MaxAdFormat;->getLabel()Ljava/lang/String;

    move-result-object p2

    invoke-virtual {p1, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method


# virtual methods
.method public a(Lcom/applovin/impl/e5;Lcom/applovin/impl/f5;Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)V
    .registers 10

    if-nez p1, :cond_3

    goto :goto_d

    :cond_3
    invoke-virtual {p2}, Lcom/applovin/impl/f5;->v()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v4, v0, v2

    if-gtz v4, :cond_e

    :goto_d
    return-void

    :cond_e
    iget-object v2, p0, Lcom/applovin/impl/d5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result v2

    if-eqz v2, :cond_32

    iget-object v2, p0, Lcom/applovin/impl/d5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "Caching signal for: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "SignalCacheManager"

    invoke-virtual {v2, v4, v3}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_32
    invoke-direct {p0, p2, p3, p4}, Lcom/applovin/impl/d5;->a(Lcom/applovin/impl/f5;Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Lcom/applovin/impl/d5$c;

    const/4 p4, 0x0

    invoke-direct {p3, p1, v0, v1, p4}, Lcom/applovin/impl/d5$c;-><init>(Lcom/applovin/impl/e5;JLcom/applovin/impl/d5$a;)V

    iget-object p1, p0, Lcom/applovin/impl/d5;->c:Ljava/lang/Object;

    monitor-enter p1

    :try_start_3f
    iget-object p4, p0, Lcom/applovin/impl/d5;->b:Ljava/util/Map;

    invoke-interface {p4, p2, p3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p1

    return-void

    :catchall_46
    move-exception p2

    monitor-exit p1
    :try_end_48
    .catchall {:try_start_3f .. :try_end_48} :catchall_46

    throw p2
.end method

.method public b(Lcom/applovin/impl/f5;Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)Lcom/applovin/impl/e5;
    .registers 8

    const-string v0, "Returning cached signal for: "

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/impl/d5;->a(Lcom/applovin/impl/f5;Ljava/lang/String;Lcom/applovin/mediation/MaxAdFormat;)Ljava/lang/String;

    move-result-object p2

    iget-object p3, p0, Lcom/applovin/impl/d5;->c:Ljava/lang/Object;

    monitor-enter p3

    :try_start_9
    iget-object v1, p0, Lcom/applovin/impl/d5;->b:Ljava/util/Map;

    invoke-interface {v1, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/applovin/impl/d5$c;

    const/4 v2, 0x0

    if-nez v1, :cond_18

    monitor-exit p3

    return-object v2

    :catchall_16
    move-exception p1

    goto :goto_4d

    :cond_18
    invoke-static {v1}, Lcom/applovin/impl/d5$c;->a(Lcom/applovin/impl/d5$c;)Z

    move-result v3

    if-eqz v3, :cond_25

    iget-object p1, p0, Lcom/applovin/impl/d5;->b:Ljava/util/Map;

    invoke-interface {p1, p2}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    monitor-exit p3

    return-object v2

    :cond_25
    iget-object p2, p0, Lcom/applovin/impl/d5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p2

    if-eqz p2, :cond_47

    iget-object p2, p0, Lcom/applovin/impl/d5;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p2}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p2

    const-string v2, "SignalCacheManager"

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p2, v2, p1}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_47
    invoke-static {v1}, Lcom/applovin/impl/d5$c;->b(Lcom/applovin/impl/d5$c;)Lcom/applovin/impl/e5;

    move-result-object p1

    monitor-exit p3

    return-object p1

    :goto_4d
    monitor-exit p3
    :try_end_4e
    .catchall {:try_start_9 .. :try_end_4e} :catchall_16

    throw p1
.end method

###### Class com.applovin.impl.d5.a (com.applovin.impl.d5$a)
.class abstract synthetic Lcom/applovin/impl/d5$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1009
    name = null
.end annotation


# static fields
.field static final synthetic a:[I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    invoke-static {}, Lcom/applovin/impl/d5$b;->values()[Lcom/applovin/impl/d5$b;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lcom/applovin/impl/d5$a;->a:[I

    :try_start_9
    sget-object v1, Lcom/applovin/impl/d5$b;->a:Lcom/applovin/impl/d5$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_12
    .catch Ljava/lang/NoSuchFieldError; {:try_start_9 .. :try_end_12} :catch_12

    :catch_12
    :try_start_12
    sget-object v0, Lcom/applovin/impl/d5$a;->a:[I

    sget-object v1, Lcom/applovin/impl/d5$b;->b:Lcom/applovin/impl/d5$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1d
    .catch Ljava/lang/NoSuchFieldError; {:try_start_12 .. :try_end_1d} :catch_1d

    :catch_1d
    :try_start_1d
    sget-object v0, Lcom/applovin/impl/d5$a;->a:[I

    sget-object v1, Lcom/applovin/impl/d5$b;->c:Lcom/applovin/impl/d5$b;

    invoke-virtual {v1}, Ljava/lang/Enum;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_28
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1d .. :try_end_28} :catch_28

    :catch_28
    return-void
.end method

###### Class com.applovin.impl.d5.b (com.applovin.impl.d5$b)
.class public final enum Lcom/applovin/impl/d5$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/d5$b;

.field public static final enum b:Lcom/applovin/impl/d5$b;

.field public static final enum c:Lcom/applovin/impl/d5$b;

.field private static final synthetic d:[Lcom/applovin/impl/d5$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/d5$b;

    const-string v1, "AD_FORMAT"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d5$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d5$b;->a:Lcom/applovin/impl/d5$b;

    new-instance v0, Lcom/applovin/impl/d5$b;

    const-string v1, "AD_UNIT_ID"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d5$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d5$b;->b:Lcom/applovin/impl/d5$b;

    new-instance v0, Lcom/applovin/impl/d5$b;

    const-string v1, "ALL"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/d5$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/d5$b;->c:Lcom/applovin/impl/d5$b;

    invoke-static {}, Lcom/applovin/impl/d5$b;->a()[Lcom/applovin/impl/d5$b;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/d5$b;->d:[Lcom/applovin/impl/d5$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/d5$b;
    .registers 3

    const/4 v0, 0x3

    new-array v0, v0, [Lcom/applovin/impl/d5$b;

    sget-object v1, Lcom/applovin/impl/d5$b;->a:Lcom/applovin/impl/d5$b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/d5$b;->b:Lcom/applovin/impl/d5$b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/d5$b;->c:Lcom/applovin/impl/d5$b;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/d5$b;
    .registers 2

    const-class v0, Lcom/applovin/impl/d5$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/d5$b;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/d5$b;
    .registers 1

    sget-object v0, Lcom/applovin/impl/d5$b;->d:[Lcom/applovin/impl/d5$b;

    invoke-virtual {v0}, [Lcom/applovin/impl/d5$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/d5$b;

    return-object v0
.end method

###### Class com.applovin.impl.d5.c (com.applovin.impl.d5$c)
.class Lcom/applovin/impl/d5$c;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "c"
.end annotation


# instance fields
.field private final a:Lcom/applovin/impl/e5;

.field private final b:J

.field private final c:J


# direct methods
.method private constructor <init>(Lcom/applovin/impl/e5;J)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/d5$c;->a:Lcom/applovin/impl/e5;

    iput-wide p2, p0, Lcom/applovin/impl/d5$c;->b:J

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide p1

    iput-wide p1, p0, Lcom/applovin/impl/d5$c;->c:J

    return-void
.end method

.method public synthetic constructor <init>(Lcom/applovin/impl/e5;JLcom/applovin/impl/d5$a;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/applovin/impl/d5$c;-><init>(Lcom/applovin/impl/e5;J)V

    return-void
.end method

.method public static synthetic a(Lcom/applovin/impl/d5$c;)Z
    .registers 1

    invoke-direct {p0}, Lcom/applovin/impl/d5$c;->d()Z

    move-result p0

    return p0
.end method

.method public static synthetic b(Lcom/applovin/impl/d5$c;)Lcom/applovin/impl/e5;
    .registers 1

    iget-object p0, p0, Lcom/applovin/impl/d5$c;->a:Lcom/applovin/impl/e5;

    return-object p0
.end method

.method private d()Z
    .registers 6

    invoke-static {}, Landroid/os/SystemClock;->elapsedRealtime()J

    move-result-wide v0

    iget-wide v2, p0, Lcom/applovin/impl/d5$c;->c:J

    sub-long/2addr v0, v2

    iget-wide v2, p0, Lcom/applovin/impl/d5$c;->b:J

    cmp-long v4, v0, v2

    if-lez v4, :cond_f

    const/4 v0, 0x1

    return v0

    :cond_f
    const/4 v0, 0x0

    return v0
.end method


# virtual methods
.method public a()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/d5$c;->c:J

    return-wide v0
.end method

.method public a(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Lcom/applovin/impl/d5$c;

    return p1
.end method

.method public b()J
    .registers 3

    iget-wide v0, p0, Lcom/applovin/impl/d5$c;->b:J

    return-wide v0
.end method

.method public c()Lcom/applovin/impl/e5;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/d5$c;->a:Lcom/applovin/impl/e5;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 9

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/applovin/impl/d5$c;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/applovin/impl/d5$c;

    invoke-virtual {p1, p0}, Lcom/applovin/impl/d5$c;->a(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    return v2

    :cond_13
    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->b()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/applovin/impl/d5$c;->b()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-eqz v1, :cond_20

    return v2

    :cond_20
    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->a()J

    move-result-wide v3

    invoke-virtual {p1}, Lcom/applovin/impl/d5$c;->a()J

    move-result-wide v5

    cmp-long v1, v3, v5

    if-eqz v1, :cond_2d

    return v2

    :cond_2d
    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->c()Lcom/applovin/impl/e5;

    move-result-object v1

    invoke-virtual {p1}, Lcom/applovin/impl/d5$c;->c()Lcom/applovin/impl/e5;

    move-result-object p1

    if-nez v1, :cond_3a

    if-eqz p1, :cond_41

    goto :goto_40

    :cond_3a
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_41

    :goto_40
    return v2

    :cond_41
    return v0
.end method

.method public hashCode()I
    .registers 8

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->b()J

    move-result-wide v0

    const/16 v2, 0x20

    ushr-long v3, v0, v2

    xor-long/2addr v0, v3

    long-to-int v1, v0

    add-int/lit8 v1, v1, 0x3b

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->a()J

    move-result-wide v3

    mul-int/lit8 v1, v1, 0x3b

    ushr-long v5, v3, v2

    xor-long/2addr v3, v5

    long-to-int v0, v3

    add-int/2addr v1, v0

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->c()Lcom/applovin/impl/e5;

    move-result-object v0

    mul-int/lit8 v1, v1, 0x3b

    if-nez v0, :cond_22

    const/16 v0, 0x2b

    goto :goto_26

    :cond_22
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_26
    add-int/2addr v1, v0

    return v1
.end method

.method public toString()Ljava/lang/String;
    .registers 5

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "SignalCacheManager.SignalWrapper(signal="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->c()Lcom/applovin/impl/e5;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    const-string v1, ", expirationTimeMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->b()J

    move-result-wide v1

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, ", cacheTimestampMillis="

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Lcom/applovin/impl/d5$c;->a()J

    move-result-wide v1

    const-string v3, ")"

    invoke-static {v0, v1, v2, v3}, La0/g;->d(Ljava/lang/StringBuilder;JLjava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
