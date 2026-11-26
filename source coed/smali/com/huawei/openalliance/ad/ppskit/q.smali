###### Class com.huawei.openalliance.ad.ppskit.q (com.huawei.openalliance.ad.ppskit.q)
.class public Lcom/huawei/openalliance/ad/ppskit/q;
.super Ljava/lang/Object;


# static fields
.field private static final a:Ljava/lang/String; = "AppDataCollectionProvider"


# direct methods
.method public constructor <init>()V
    .registers 1

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
    .registers 4

    :try_start_0
    const-string v0, "pps_inner_command"

    invoke-virtual {p2, v0}, Landroid/content/ContentValues;->getAsInteger(Ljava/lang/String;)Ljava/lang/Integer;

    move-result-object v0

    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/q$a;->a(I)Lcom/huawei/openalliance/ad/ppskit/q$a;

    move-result-object v0

    invoke-virtual {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/q$a;->a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I

    move-result p0
    :try_end_12
    .catchall {:try_start_0 .. :try_end_12} :catchall_13

    return p0

    :catchall_13
    move-exception p0

    const-string p1, "AppDataCollectionProvider"

    const-string p2, "update ex: "

    invoke-static {p2, p1, p0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    const/4 p0, 0x0

    return p0
.end method

.method private static a(Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x1

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pps_inner_command"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/q;->b(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)V

    return-void
.end method

.method public static a(Ljava/lang/String;Landroid/content/Context;Ljava/lang/String;)V
    .registers 4

    const-string v0, "appInstallList"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/q;->a(Ljava/lang/String;Landroid/content/Context;)V

    return-void

    :cond_c
    const-string v0, "insAppsList"

    invoke-virtual {v0, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_17

    invoke-static {p0, p1}, Lcom/huawei/openalliance/ad/ppskit/q;->b(Ljava/lang/String;Landroid/content/Context;)V

    :cond_17
    return-void
.end method

.method private static b(Ljava/lang/String;Landroid/content/Context;)V
    .registers 5

    new-instance v0, Landroid/content/ContentValues;

    invoke-direct {v0}, Landroid/content/ContentValues;-><init>()V

    const/4 v1, 0x2

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    const-string v2, "pps_inner_command"

    invoke-virtual {v0, v2, v1}, Landroid/content/ContentValues;->put(Ljava/lang/String;Ljava/lang/Integer;)V

    invoke-static {p0, p1, v0}, Lcom/huawei/openalliance/ad/ppskit/q;->b(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)V

    return-void
.end method

.method private static b(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)V
    .registers 4

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/q$1;

    invoke-direct {v0, p0, p1, p2}, Lcom/huawei/openalliance/ad/ppskit/q$1;-><init>(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)V

    invoke-static {v0}, Lcom/huawei/openalliance/ad/ppskit/utils/r;->d(Ljava/lang/Runnable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.q.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.q$1)
.class final Lcom/huawei/openalliance/ad/ppskit/q$1;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation


# instance fields
.field final synthetic a:Ljava/lang/String;

.field final synthetic b:Landroid/content/Context;

.field final synthetic c:Landroid/content/ContentValues;


# direct methods
.method public constructor <init>(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)V
    .registers 4

    iput-object p1, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->a:Ljava/lang/String;

    iput-object p2, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->b:Landroid/content/Context;

    iput-object p3, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->c:Landroid/content/ContentValues;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .registers 4

    :try_start_0
    iget-object v0, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->a:Ljava/lang/String;

    iget-object v1, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->b:Landroid/content/Context;

    iget-object v2, p0, Lcom/huawei/openalliance/ad/ppskit/q$1;->c:Landroid/content/ContentValues;

    invoke-static {v0, v1, v2}, Lcom/huawei/openalliance/ad/ppskit/q;->a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
    :try_end_9
    .catchall {:try_start_0 .. :try_end_9} :catchall_a

    return-void

    :catchall_a
    move-exception v0

    const-string v1, "AppDataCollectionProvider"

    const-string v2, "updateWithCommand "

    invoke-static {v2, v1, v0}, Landroidx/appcompat/widget/q;->e(Ljava/lang/String;Ljava/lang/String;Ljava/lang/Throwable;)V

    return-void
.end method

###### Class com.huawei.openalliance.ad.ppskit.q.a (com.huawei.openalliance.ad.ppskit.q$a)
.class abstract enum Lcom/huawei/openalliance/ad/ppskit/q$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4409
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcom/huawei/openalliance/ad/ppskit/q$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lcom/huawei/openalliance/ad/ppskit/q$a;

.field public static final enum b:Lcom/huawei/openalliance/ad/ppskit/q$a;

.field public static final enum c:Lcom/huawei/openalliance/ad/ppskit/q$a;

.field private static final synthetic e:[Lcom/huawei/openalliance/ad/ppskit/q$a;


# instance fields
.field private d:I


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lcom/huawei/openalliance/ad/ppskit/q$a$1;

    const-string v1, "INVALID"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2, v2}, Lcom/huawei/openalliance/ad/ppskit/q$a$1;-><init>(Ljava/lang/String;II)V

    sput-object v0, Lcom/huawei/openalliance/ad/ppskit/q$a;->a:Lcom/huawei/openalliance/ad/ppskit/q$a;

    new-instance v1, Lcom/huawei/openalliance/ad/ppskit/q$a$2;

    const-string v3, "REPORT_APP_INSTALL_LIST"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4, v4}, Lcom/huawei/openalliance/ad/ppskit/q$a$2;-><init>(Ljava/lang/String;II)V

    sput-object v1, Lcom/huawei/openalliance/ad/ppskit/q$a;->b:Lcom/huawei/openalliance/ad/ppskit/q$a;

    new-instance v3, Lcom/huawei/openalliance/ad/ppskit/q$a$3;

    const-string v5, "REPORT_APP_INSTALL_APPS"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6, v6}, Lcom/huawei/openalliance/ad/ppskit/q$a$3;-><init>(Ljava/lang/String;II)V

    sput-object v3, Lcom/huawei/openalliance/ad/ppskit/q$a;->c:Lcom/huawei/openalliance/ad/ppskit/q$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lcom/huawei/openalliance/ad/ppskit/q$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lcom/huawei/openalliance/ad/ppskit/q$a;->e:[Lcom/huawei/openalliance/ad/ppskit/q$a;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;II)V
    .registers 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput p3, p0, Lcom/huawei/openalliance/ad/ppskit/q$a;->d:I

    return-void
.end method

.method public synthetic constructor <init>(Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/q$1;)V
    .registers 5

    invoke-direct {p0, p1, p2, p3}, Lcom/huawei/openalliance/ad/ppskit/q$a;-><init>(Ljava/lang/String;II)V

    return-void
.end method

.method public static a(I)Lcom/huawei/openalliance/ad/ppskit/q$a;
    .registers 5

    invoke-static {}, Lcom/huawei/openalliance/ad/ppskit/q$a;->values()[Lcom/huawei/openalliance/ad/ppskit/q$a;

    move-result-object v0

    const/4 v1, 0x0

    if-ltz p0, :cond_20

    array-length v2, v0

    if-lt p0, v2, :cond_b

    goto :goto_20

    :cond_b
    aget-object v2, v0, p0

    invoke-virtual {v2}, Lcom/huawei/openalliance/ad/ppskit/q$a;->toString()Ljava/lang/String;

    move-result-object v2

    const/4 v3, 0x1

    new-array v3, v3, [Ljava/lang/Object;

    aput-object v2, v3, v1

    const-string v1, "AppDataCollectionProvider"

    const-string v2, "execute %s"

    invoke-static {v1, v2, v3}, Lcom/huawei/openalliance/ad/ppskit/lw;->b(Ljava/lang/String;Ljava/lang/String;[Ljava/lang/Object;)V

    aget-object p0, v0, p0

    return-object p0

    :cond_20
    :goto_20
    aget-object p0, v0, v1

    return-object p0
.end method

.method public static valueOf(Ljava/lang/String;)Lcom/huawei/openalliance/ad/ppskit/q$a;
    .registers 2

    const-class v0, Lcom/huawei/openalliance/ad/ppskit/q$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcom/huawei/openalliance/ad/ppskit/q$a;

    return-object p0
.end method

.method public static values()[Lcom/huawei/openalliance/ad/ppskit/q$a;
    .registers 1

    sget-object v0, Lcom/huawei/openalliance/ad/ppskit/q$a;->e:[Lcom/huawei/openalliance/ad/ppskit/q$a;

    invoke-virtual {v0}, [Lcom/huawei/openalliance/ad/ppskit/q$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcom/huawei/openalliance/ad/ppskit/q$a;

    return-object v0
.end method


# virtual methods
.method public a()I
    .registers 2

    iget v0, p0, Lcom/huawei/openalliance/ad/ppskit/q$a;->d:I

    return v0
.end method

.method public abstract a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
.end method

.method public toString()Ljava/lang/String;
    .registers 4

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "AppDataCollectionCmd: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p0}, Lcom/huawei/openalliance/ad/ppskit/q$a;->a()I

    move-result v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, ", "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-super {p0}, Ljava/lang/Enum;->toString()Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ENGLISH:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

###### Class com.huawei.openalliance.ad.ppskit.q.a.AnonymousClass1 (com.huawei.openalliance.ad.ppskit.q$a$1)
.class final enum Lcom/huawei/openalliance/ad/ppskit/q$a$1;
.super Lcom/huawei/openalliance/ad/ppskit/q$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4009
    name = null
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/q$a;-><init>(Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/q$1;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
    .registers 4

    const/4 p1, 0x0

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.q.a.AnonymousClass2 (com.huawei.openalliance.ad.ppskit.q$a$2)
.class final enum Lcom/huawei/openalliance/ad/ppskit/q$a$2;
.super Lcom/huawei/openalliance/ad/ppskit/q$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4009
    name = null
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/q$a;-><init>(Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/q$1;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
    .registers 4

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/p;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method

###### Class com.huawei.openalliance.ad.ppskit.q.a.AnonymousClass3 (com.huawei.openalliance.ad.ppskit.q$a$3)
.class final enum Lcom/huawei/openalliance/ad/ppskit/q$a$3;
.super Lcom/huawei/openalliance/ad/ppskit/q$a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4009
    name = null
.end annotation


# direct methods
.method public constructor <init>(Ljava/lang/String;II)V
    .registers 5

    const/4 v0, 0x0

    invoke-direct {p0, p1, p2, p3, v0}, Lcom/huawei/openalliance/ad/ppskit/q$a;-><init>(Ljava/lang/String;IILcom/huawei/openalliance/ad/ppskit/q$1;)V

    return-void
.end method


# virtual methods
.method public a(Ljava/lang/String;Landroid/content/Context;Landroid/content/ContentValues;)I
    .registers 4

    invoke-static {p2}, Lcom/huawei/openalliance/ad/ppskit/p;->a(Landroid/content/Context;)Lcom/huawei/openalliance/ad/ppskit/p;

    move-result-object p2

    invoke-virtual {p2, p1}, Lcom/huawei/openalliance/ad/ppskit/p;->b(Ljava/lang/String;)V

    const/4 p1, 0x1

    return p1
.end method
