###### Class com.applovin.impl.u3 (com.applovin.impl.u3)
.class public Lcom/applovin/impl/u3;
.super Ljava/lang/Object;


# static fields
.field private static final c:Ljava/util/Set;

.field private static final d:Ljava/util/Map;

.field public static final e:Lcom/applovin/impl/u3;

.field public static final f:Lcom/applovin/impl/u3;

.field public static final g:Lcom/applovin/impl/u3;


# instance fields
.field private a:Ljava/lang/String;

.field private b:Ljava/util/Set;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lcom/applovin/impl/u3;->c:Ljava/util/Set;

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lcom/applovin/impl/u3;->d:Ljava/util/Map;

    sget-object v0, Lcom/applovin/impl/u3$a;->b:Lcom/applovin/impl/u3$a;

    const/4 v1, 0x2

    new-array v1, v1, [Lcom/applovin/impl/u3$a;

    const/4 v2, 0x0

    aput-object v0, v1, v2

    sget-object v3, Lcom/applovin/impl/u3$a;->c:Lcom/applovin/impl/u3$a;

    const/4 v4, 0x1

    aput-object v3, v1, v4

    const-string v3, "ars"

    invoke-static {v3, v1}, Lcom/applovin/impl/u3;->a(Ljava/lang/String;[Lcom/applovin/impl/u3$a;)Lcom/applovin/impl/u3;

    move-result-object v1

    sput-object v1, Lcom/applovin/impl/u3;->e:Lcom/applovin/impl/u3;

    new-array v1, v4, [Lcom/applovin/impl/u3$a;

    aput-object v0, v1, v2

    const-string v3, "ar"

    invoke-static {v3, v1}, Lcom/applovin/impl/u3;->a(Ljava/lang/String;[Lcom/applovin/impl/u3$a;)Lcom/applovin/impl/u3;

    move-result-object v1

    sput-object v1, Lcom/applovin/impl/u3;->f:Lcom/applovin/impl/u3;

    new-array v1, v4, [Lcom/applovin/impl/u3$a;

    aput-object v0, v1, v2

    const-string v0, "ttdasi_ms"

    invoke-static {v0, v1}, Lcom/applovin/impl/u3;->a(Ljava/lang/String;[Lcom/applovin/impl/u3$a;)Lcom/applovin/impl/u3;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/u3;->g:Lcom/applovin/impl/u3;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;Ljava/util/Set;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/u3;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/applovin/impl/u3;->b:Ljava/util/Set;

    return-void
.end method

.method public static a(Ljava/lang/String;)Lcom/applovin/impl/u3;
    .registers 2

    sget-object v0, Lcom/applovin/impl/u3;->d:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/u3;

    return-object p0
.end method

.method private static varargs a(Ljava/lang/String;[Lcom/applovin/impl/u3$a;)Lcom/applovin/impl/u3;
    .registers 5

    sget-object v0, Lcom/applovin/impl/u3;->c:Ljava/util/Set;

    invoke-interface {v0, p0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_1f

    new-instance v1, Lcom/applovin/impl/u3;

    new-instance v2, Ljava/util/HashSet;

    invoke-static {p1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object p1

    invoke-direct {v2, p1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    invoke-direct {v1, p0, v2}, Lcom/applovin/impl/u3;-><init>(Ljava/lang/String;Ljava/util/Set;)V

    invoke-interface {v0, p0}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    sget-object p1, Lcom/applovin/impl/u3;->d:Ljava/util/Map;

    invoke-interface {p1, p0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1

    :cond_1f
    new-instance p1, Ljava/lang/IllegalArgumentException;

    const-string v0, "Key has already been used: "

    invoke-static {v0, p0}, Landroidx/appcompat/widget/y;->e(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-direct {p1, p0}, Ljava/lang/IllegalArgumentException;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method public a()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/u3;->a:Ljava/lang/String;

    return-object v0
.end method

.method public a(Lcom/applovin/impl/u3$a;)Z
    .registers 3

    iget-object v0, p0, Lcom/applovin/impl/u3;->b:Ljava/util/Set;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method

.method public a(Ljava/lang/Object;)Z
    .registers 2

    instance-of p1, p1, Lcom/applovin/impl/u3;

    return p1
.end method

.method public b()Ljava/util/Set;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/u3;->b:Ljava/util/Set;

    return-object v0
.end method

.method public equals(Ljava/lang/Object;)Z
    .registers 6

    const/4 v0, 0x1

    if-ne p1, p0, :cond_4

    return v0

    :cond_4
    instance-of v1, p1, Lcom/applovin/impl/u3;

    const/4 v2, 0x0

    if-nez v1, :cond_a

    return v2

    :cond_a
    check-cast p1, Lcom/applovin/impl/u3;

    invoke-virtual {p1, p0}, Lcom/applovin/impl/u3;->a(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    return v2

    :cond_13
    invoke-virtual {p0}, Lcom/applovin/impl/u3;->a()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p1}, Lcom/applovin/impl/u3;->a()Ljava/lang/String;

    move-result-object v3

    if-nez v1, :cond_20

    if-eqz v3, :cond_27

    goto :goto_26

    :cond_20
    invoke-virtual {v1, v3}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_27

    :goto_26
    return v2

    :cond_27
    invoke-virtual {p0}, Lcom/applovin/impl/u3;->b()Ljava/util/Set;

    move-result-object v1

    invoke-virtual {p1}, Lcom/applovin/impl/u3;->b()Ljava/util/Set;

    move-result-object p1

    if-nez v1, :cond_34

    if-eqz p1, :cond_3b

    goto :goto_3a

    :cond_34
    invoke-virtual {v1, p1}, Ljava/lang/Object;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-nez p1, :cond_3b

    :goto_3a
    return v2

    :cond_3b
    return v0
.end method

.method public hashCode()I
    .registers 4

    invoke-virtual {p0}, Lcom/applovin/impl/u3;->a()Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x2b

    if-nez v0, :cond_b

    const/16 v0, 0x2b

    goto :goto_f

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Object;->hashCode()I

    move-result v0

    :goto_f
    add-int/lit8 v0, v0, 0x3b

    invoke-virtual {p0}, Lcom/applovin/impl/u3;->b()Ljava/util/Set;

    move-result-object v2

    mul-int/lit8 v0, v0, 0x3b

    if-nez v2, :cond_1a

    goto :goto_1e

    :cond_1a
    invoke-virtual {v2}, Ljava/lang/Object;->hashCode()I

    move-result v1

    :goto_1e
    add-int/2addr v0, v1

    return v0
.end method

.method public toString()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/u3;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.impl.u3.a (com.applovin.impl.u3$a)
.class public final enum Lcom/applovin/impl/u3$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation


# static fields
.field public static final enum b:Lcom/applovin/impl/u3$a;

.field public static final enum c:Lcom/applovin/impl/u3$a;

.field private static final synthetic d:[Lcom/applovin/impl/u3$a;


# instance fields
.field private final a:Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 4

    new-instance v0, Lcom/applovin/impl/u3$a;

    const/4 v1, 0x0

    const-string v2, "session"

    const-string v3, "SESSION"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/impl/u3$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/impl/u3$a;->b:Lcom/applovin/impl/u3$a;

    new-instance v0, Lcom/applovin/impl/u3$a;

    const/4 v1, 0x1

    const-string v2, "install"

    const-string v3, "INSTALL"

    invoke-direct {v0, v3, v1, v2}, Lcom/applovin/impl/u3$a;-><init>(Ljava/lang/String;ILjava/lang/String;)V

    sput-object v0, Lcom/applovin/impl/u3$a;->c:Lcom/applovin/impl/u3$a;

    invoke-static {}, Lcom/applovin/impl/u3$a;->a()[Lcom/applovin/impl/u3$a;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/u3$a;->d:[Lcom/applovin/impl/u3$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;ILjava/lang/String;)V
    .registers 4

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-object p3, p0, Lcom/applovin/impl/u3$a;->a:Ljava/lang/String;

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/u3$a;
    .registers 3

    const/4 v0, 0x2

    new-array v0, v0, [Lcom/applovin/impl/u3$a;

    sget-object v1, Lcom/applovin/impl/u3$a;->b:Lcom/applovin/impl/u3$a;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/u3$a;->c:Lcom/applovin/impl/u3$a;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/u3$a;
    .registers 2

    const-class v0, Lcom/applovin/impl/u3$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/u3$a;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/u3$a;
    .registers 1

    sget-object v0, Lcom/applovin/impl/u3$a;->d:[Lcom/applovin/impl/u3$a;

    invoke-virtual {v0}, [Lcom/applovin/impl/u3$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/u3$a;

    return-object v0
.end method


# virtual methods
.method public b()Ljava/lang/String;
    .registers 2

    iget-object v0, p0, Lcom/applovin/impl/u3$a;->a:Ljava/lang/String;

    return-object v0
.end method

###### Class com.applovin.impl.u3.b (com.applovin.impl.u3$b)
.class public interface abstract Lcom/applovin/impl/u3$b;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "b"
.end annotation


# virtual methods
.method public abstract a(Ljava/lang/Object;)Ljava/lang/Object;
.end method
