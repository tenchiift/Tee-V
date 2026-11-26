###### Class t3.f (t3.f)
.class public abstract Lt3/f;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lt3/f$a;
    }
.end annotation


# virtual methods
.method public abstract a()J
.end method

.method public abstract b()Lt3/f$a;
.end method

###### Class t3.f.a (t3.f$a)
.class public final enum Lt3/f$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lt3/f$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lt3/f$a;

.field public static final enum b:Lt3/f$a;

.field public static final enum c:Lt3/f$a;

.field public static final synthetic d:[Lt3/f$a;


# direct methods
.method static constructor <clinit>()V
    .registers 7

    new-instance v0, Lt3/f$a;

    const-string v1, "OK"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lt3/f$a;->a:Lt3/f$a;

    new-instance v1, Lt3/f$a;

    const-string v3, "TRANSIENT_ERROR"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Lt3/f$a;->b:Lt3/f$a;

    new-instance v3, Lt3/f$a;

    const-string v5, "FATAL_ERROR"

    const/4 v6, 0x2

    invoke-direct {v3, v5, v6}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v3, Lt3/f$a;->c:Lt3/f$a;

    const/4 v5, 0x3

    new-array v5, v5, [Lt3/f$a;

    aput-object v0, v5, v2

    aput-object v1, v5, v4

    aput-object v3, v5, v6

    sput-object v5, Lt3/f$a;->d:[Lt3/f$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lt3/f$a;
    .registers 2

    const-class v0, Lt3/f$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lt3/f$a;

    return-object p0
.end method

.method public static values()[Lt3/f$a;
    .registers 1

    sget-object v0, Lt3/f$a;->d:[Lt3/f$a;

    invoke-virtual {v0}, [Lt3/f$a;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lt3/f$a;

    return-object v0
.end method
