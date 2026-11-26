###### Class com.applovin.impl.b0 (com.applovin.impl.b0)
.class public Lcom/applovin/impl/b0;
.super Ljava/lang/Object;

# interfaces
.implements Lcom/applovin/impl/w5$b;
.implements Lcom/applovin/impl/u5$b;


# instance fields
.field private final a:Lcom/applovin/impl/sdk/l;

.field private final b:Lcom/applovin/impl/b0$a;

.field private c:Lcom/applovin/impl/z;

.field private d:Ljava/lang/String;


# direct methods
.method public constructor <init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/b0$a;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    iput-object p2, p0, Lcom/applovin/impl/b0;->b:Lcom/applovin/impl/b0$a;

    return-void
.end method

.method public static a(Lcom/applovin/impl/z;Ljava/util/List;)Ljava/util/List;
    .registers 6

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :goto_9
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_40

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lcom/applovin/impl/a0;

    invoke-virtual {p0}, Lcom/applovin/impl/z;->a()Ljava/util/Map;

    move-result-object v2

    invoke-virtual {v1}, Lcom/applovin/impl/a0;->b()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/List;

    if-eqz v2, :cond_3c

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_29
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3c

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lcom/applovin/impl/a0;

    invoke-virtual {v3, v1}, Lcom/applovin/impl/a0;->a(Lcom/applovin/impl/a0;)Z

    move-result v3

    if-eqz v3, :cond_29

    goto :goto_9

    :cond_3c
    invoke-virtual {v0, v1}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    goto :goto_9

    :cond_40
    return-object v0
.end method


# virtual methods
.method public a()V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/b0;->c:Lcom/applovin/impl/z;

    if-eqz v0, :cond_c

    iget-object v1, p0, Lcom/applovin/impl/b0;->b:Lcom/applovin/impl/b0$a;

    iget-object v2, p0, Lcom/applovin/impl/b0;->d:Ljava/lang/String;

    invoke-interface {v1, v0, v2}, Lcom/applovin/impl/b0$a;->a(Lcom/applovin/impl/z;Ljava/lang/String;)V

    return-void

    :cond_c
    new-instance v0, Lcom/applovin/impl/w5;

    iget-object v1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {v0, v1, p0}, Lcom/applovin/impl/w5;-><init>(Lcom/applovin/impl/sdk/l;Lcom/applovin/impl/w5$b;)V

    iget-object v1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {v1}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object v1

    invoke-virtual {v1, v0}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;)V

    return-void
.end method

.method public a(Lcom/applovin/impl/b0$b;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/b0;->b:Lcom/applovin/impl/b0$a;

    const/4 v1, 0x0

    invoke-interface {v0, p1, v1}, Lcom/applovin/impl/b0$a;->a(Lcom/applovin/impl/b0$b;Ljava/lang/String;)V

    return-void
.end method

.method public a(Lcom/applovin/impl/b0$b;Ljava/lang/String;)V
    .registers 4

    iget-object v0, p0, Lcom/applovin/impl/b0;->b:Lcom/applovin/impl/b0$a;

    invoke-interface {v0, p1, p2}, Lcom/applovin/impl/b0$a;->a(Lcom/applovin/impl/b0$b;Ljava/lang/String;)V

    return-void
.end method

.method public a(Ljava/lang/String;)V
    .registers 4

    new-instance v0, Lcom/applovin/impl/u5;

    iget-object v1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-direct {v0, v1, p1, p0}, Lcom/applovin/impl/u5;-><init>(Lcom/applovin/impl/sdk/l;Ljava/lang/String;Lcom/applovin/impl/u5$b;)V

    iget-object p1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->s0()Lcom/applovin/impl/f6;

    move-result-object p1

    invoke-virtual {p1, v0}, Lcom/applovin/impl/f6;->a(Lcom/applovin/impl/k5;)V

    return-void
.end method

.method public a(Ljava/lang/String;Ljava/lang/String;)V
    .registers 12

    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const-string v2, "\n"

    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v2, p1

    const/4 v3, 0x1

    const/4 v4, 0x0

    const/4 v5, 0x0

    :goto_14
    if-ge v5, v2, :cond_5d

    aget-object v6, p1, v5

    const-string v7, "#"

    const/4 v8, 0x2

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    aget-object v6, v6, v4

    invoke-virtual {v6}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lcom/applovin/impl/sdk/utils/StringUtils;->isValidString(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_58

    new-instance v7, Lcom/applovin/impl/a0;

    invoke-direct {v7, v6, v3}, Lcom/applovin/impl/a0;-><init>(Ljava/lang/String;I)V

    invoke-virtual {v7}, Lcom/applovin/impl/a0;->h()Z

    move-result v6

    if-eqz v6, :cond_55

    invoke-virtual {v7}, Lcom/applovin/impl/a0;->b()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v0, v6}, Ljava/util/HashMap;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_47

    invoke-virtual {v0, v6}, Ljava/util/HashMap;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/util/List;

    goto :goto_4c

    :cond_47
    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    :goto_4c
    if-eqz v8, :cond_58

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    invoke-virtual {v0, v6, v8}, Ljava/util/HashMap;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_58

    :cond_55
    invoke-virtual {v1, v7}, Ljava/util/ArrayList;->add(Ljava/lang/Object;)Z

    :cond_58
    :goto_58
    add-int/lit8 v3, v3, 0x1

    add-int/lit8 v5, v5, 0x1

    goto :goto_14

    :cond_5d
    new-instance p1, Lcom/applovin/impl/z;

    invoke-direct {p1, v0, v1}, Lcom/applovin/impl/z;-><init>(Ljava/util/Map;Ljava/util/List;)V

    iput-object p1, p0, Lcom/applovin/impl/b0;->c:Lcom/applovin/impl/z;

    iput-object p2, p0, Lcom/applovin/impl/b0;->d:Ljava/lang/String;

    iget-object p1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    invoke-static {}, Lcom/applovin/impl/sdk/p;->a()Z

    move-result p1

    if-eqz p1, :cond_8c

    iget-object p1, p0, Lcom/applovin/impl/b0;->a:Lcom/applovin/impl/sdk/l;

    invoke-virtual {p1}, Lcom/applovin/impl/sdk/l;->Q()Lcom/applovin/impl/sdk/p;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "app-ads.txt fetched: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    iget-object v1, p0, Lcom/applovin/impl/b0;->c:Lcom/applovin/impl/z;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/Object;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v1, "AppAdsTxtService"

    invoke-virtual {p1, v1, v0}, Lcom/applovin/impl/sdk/p;->a(Ljava/lang/String;Ljava/lang/String;)V

    :cond_8c
    iget-object p1, p0, Lcom/applovin/impl/b0;->b:Lcom/applovin/impl/b0$a;

    iget-object v0, p0, Lcom/applovin/impl/b0;->c:Lcom/applovin/impl/z;

    invoke-interface {p1, v0, p2}, Lcom/applovin/impl/b0$a;->a(Lcom/applovin/impl/z;Ljava/lang/String;)V

    return-void
.end method

###### Class com.applovin.impl.b0.a (com.applovin.impl.b0$a)
.class public interface abstract Lcom/applovin/impl/b0$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x609
    name = "a"
.end annotation


# virtual methods
.method public abstract a(Lcom/applovin/impl/b0$b;Ljava/lang/String;)V
.end method

.method public abstract a(Lcom/applovin/impl/z;Ljava/lang/String;)V
.end method

###### Class com.applovin.impl.b0.b (com.applovin.impl.b0$b)
.class public final enum Lcom/applovin/impl/b0$b;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "b"
.end annotation


# static fields
.field public static final enum a:Lcom/applovin/impl/b0$b;

.field public static final enum b:Lcom/applovin/impl/b0$b;

.field public static final enum c:Lcom/applovin/impl/b0$b;

.field public static final enum d:Lcom/applovin/impl/b0$b;

.field public static final enum e:Lcom/applovin/impl/b0$b;

.field private static final synthetic f:[Lcom/applovin/impl/b0$b;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lcom/applovin/impl/b0$b;

    const-string v1, "APP_DETAILS_NOT_FOUND"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/b0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/b0$b;->a:Lcom/applovin/impl/b0$b;

    new-instance v0, Lcom/applovin/impl/b0$b;

    const-string v1, "INVALID_DEVELOPER_URI"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/b0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/b0$b;->b:Lcom/applovin/impl/b0$b;

    new-instance v0, Lcom/applovin/impl/b0$b;

    const-string v1, "APPADSTXT_NOT_FOUND"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/b0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/b0$b;->c:Lcom/applovin/impl/b0$b;

    new-instance v0, Lcom/applovin/impl/b0$b;

    const-string v1, "MISSING_APPLOVIN_ENTRIES"

    const/4 v2, 0x3

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/b0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/b0$b;->d:Lcom/applovin/impl/b0$b;

    new-instance v0, Lcom/applovin/impl/b0$b;

    const-string v1, "MISSING_NON_APPLOVIN_ENTRIES"

    const/4 v2, 0x4

    invoke-direct {v0, v1, v2}, Lcom/applovin/impl/b0$b;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lcom/applovin/impl/b0$b;->e:Lcom/applovin/impl/b0$b;

    invoke-static {}, Lcom/applovin/impl/b0$b;->a()[Lcom/applovin/impl/b0$b;

    move-result-object v0

    sput-object v0, Lcom/applovin/impl/b0$b;->f:[Lcom/applovin/impl/b0$b;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .registers 3

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method private static synthetic a()[Lcom/applovin/impl/b0$b;
    .registers 3

    const/4 v0, 0x5

    new-array v0, v0, [Lcom/applovin/impl/b0$b;

    sget-object v1, Lcom/applovin/impl/b0$b;->a:Lcom/applovin/impl/b0$b;

    const/4 v2, 0x0

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/b0$b;->b:Lcom/applovin/impl/b0$b;

    const/4 v2, 0x1

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/b0$b;->c:Lcom/applovin/impl/b0$b;

    const/4 v2, 0x2

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/b0$b;->d:Lcom/applovin/impl/b0$b;

    const/4 v2, 0x3

    aput-object v1, v0, v2

    sget-object v1, Lcom/applovin/impl/b0$b;->e:Lcom/applovin/impl/b0$b;

    const/4 v2, 0x4

    aput-object v1, v0, v2

    return-object v0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/applovin/impl/b0$b;
    .registers 2

    const-class v0, Lcom/applovin/impl/b0$b;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/applovin/impl/b0$b;

    return-object p0
.end method

.method public static values()[Lcom/applovin/impl/b0$b;
    .registers 1

    sget-object v0, Lcom/applovin/impl/b0$b;->f:[Lcom/applovin/impl/b0$b;

    invoke-virtual {v0}, [Lcom/applovin/impl/b0$b;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/applovin/impl/b0$b;

    return-object v0
.end method
