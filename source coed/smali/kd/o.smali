###### Class kd.o (kd.o)
.class public abstract enum Lkd/o;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lkd/o;",
        ">;"
    }
.end annotation


# static fields
.field public static final enum a:Lkd/o$b;

.field public static final enum b:Lkd/o$c;

.field public static final synthetic c:[Lkd/o;

.field public static final d:Lkd/o$a;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Lkd/o$b;

    invoke-direct {v0}, Lkd/o$b;-><init>()V

    sput-object v0, Lkd/o;->a:Lkd/o$b;

    new-instance v1, Lkd/o$c;

    invoke-direct {v1}, Lkd/o$c;-><init>()V

    sput-object v1, Lkd/o;->b:Lkd/o$c;

    new-instance v2, Lkd/o$a;

    invoke-direct {v2}, Lkd/o$a;-><init>()V

    const/4 v3, 0x3

    new-array v3, v3, [Lkd/o;

    const/4 v4, 0x0

    aput-object v0, v3, v4

    const/4 v0, 0x1

    aput-object v1, v3, v0

    const/4 v0, 0x2

    aput-object v2, v3, v0

    sput-object v3, Lkd/o;->c:[Lkd/o;

    sput-object v2, Lkd/o;->d:Lkd/o$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Lkd/o;
    .registers 2

    const-class v0, Lkd/o;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lkd/o;

    return-object p0
.end method

.method public static values()[Lkd/o;
    .registers 1

    sget-object v0, Lkd/o;->c:[Lkd/o;

    invoke-virtual {v0}, [Lkd/o;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lkd/o;

    return-object v0
.end method

###### Class kd.o.a (kd.o$a)
.class public final Lkd/o$a;
.super Lkd/o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "DUAL_STACK"

    const/4 v1, 0x2

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

###### Class kd.o.b (kd.o$b)
.class public final Lkd/o$b;
.super Lkd/o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "b"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "IP_V4_ONLY"

    const/4 v1, 0x0

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

###### Class kd.o.c (kd.o$c)
.class public final Lkd/o$c;
.super Lkd/o;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "c"
.end annotation


# direct methods
.method public constructor <init>()V
    .registers 3

    const-string v0, "IP_V6_ONLY"

    const/4 v1, 0x1

    invoke-direct {p0, v0, v1}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method
