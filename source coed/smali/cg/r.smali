###### Class cg.r (cg.r)
.class public abstract Lcg/r;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lcg/r$a;


# direct methods
.method public constructor <init>(Lcg/r$a;)V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lcg/r;->a:Lcg/r$a;

    return-void
.end method


# virtual methods
.method public abstract a(Loe/a;)V
.end method

###### Class cg.r.a (cg.r$a)
.class public final enum Lcg/r$a;
.super Ljava/lang/Enum;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4019
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lcg/r$a;",
        ">;"
    }
.end annotation


# static fields
.field public static final c:Lcc/n;

.field public static final enum d:Lcg/r$a;

.field public static final enum e:Lcg/r$a;

.field public static final enum f:Lcg/r$a;

.field public static final enum g:Lcg/r$a;

.field public static final synthetic h:[Lcg/r$a;


# instance fields
.field public final a:S

.field public final b:Lpc/p;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Lpc/p<",
            "Loe/m;",
            "Ljava/lang/Byte;",
            "Lcg/r;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .registers 12

    new-instance v0, Lcg/r$a;

    new-instance v1, Lcg/m;

    const/4 v2, 0x0

    invoke-direct {v1, v2}, Lcg/m;-><init>(I)V

    const-string v3, "None"

    invoke-direct {v0, v3, v2, v2, v1}, Lcg/r$a;-><init>(Ljava/lang/String;ISLpc/p;)V

    new-instance v1, Lcg/r$a;

    new-instance v3, Lcg/n;

    invoke-direct {v3, v2}, Lcg/n;-><init>(I)V

    const-string v4, "Epgs"

    const/4 v5, 0x1

    invoke-direct {v1, v4, v5, v5, v3}, Lcg/r$a;-><init>(Ljava/lang/String;ISLpc/p;)V

    sput-object v1, Lcg/r$a;->d:Lcg/r$a;

    new-instance v3, Lcg/r$a;

    new-instance v4, Lcg/o;

    invoke-direct {v4, v2}, Lcg/o;-><init>(I)V

    const-string v6, "Watched"

    const/4 v7, 0x2

    invoke-direct {v3, v6, v7, v7, v4}, Lcg/r$a;-><init>(Ljava/lang/String;ISLpc/p;)V

    sput-object v3, Lcg/r$a;->e:Lcg/r$a;

    new-instance v4, Lcg/r$a;

    new-instance v6, Lcg/p;

    invoke-direct {v6, v2}, Lcg/p;-><init>(I)V

    const-string v8, "Profile"

    const/4 v9, 0x3

    invoke-direct {v4, v8, v9, v9, v6}, Lcg/r$a;-><init>(Ljava/lang/String;ISLpc/p;)V

    sput-object v4, Lcg/r$a;->f:Lcg/r$a;

    new-instance v6, Lcg/r$a;

    new-instance v8, Lcg/q;

    invoke-direct {v8, v2}, Lcg/q;-><init>(I)V

    const-string v10, "Bytes"

    const/4 v11, 0x4

    invoke-direct {v6, v10, v11, v11, v8}, Lcg/r$a;-><init>(Ljava/lang/String;ISLpc/p;)V

    sput-object v6, Lcg/r$a;->g:Lcg/r$a;

    const/4 v8, 0x5

    new-array v8, v8, [Lcg/r$a;

    aput-object v0, v8, v2

    aput-object v1, v8, v5

    aput-object v3, v8, v7

    aput-object v4, v8, v9

    aput-object v6, v8, v11

    sput-object v8, Lcg/r$a;->h:[Lcg/r$a;

    new-instance v0, Lah/s3;

    invoke-direct {v0, v5}, Lah/s3;-><init>(I)V

    new-instance v1, Lcc/n;

    invoke-direct {v1, v0}, Lcc/n;-><init>(Lpc/a;)V

    sput-object v1, Lcg/r$a;->c:Lcc/n;

    return-void
.end method

.method public constructor <init>(Ljava/lang/String;ISLpc/p;)V
    .registers 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(S",
            "Lpc/p<",
            "-",
            "Loe/m;",
            "-",
            "Ljava/lang/Byte;",
            "+",
            "Lcg/r;",
            ">;)V"
        }
    .end annotation

    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    iput-short p3, p0, Lcg/r$a;->a:S

    iput-object p4, p0, Lcg/r$a;->b:Lpc/p;

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lcg/r$a;
    .registers 2

    const-class v0, Lcg/r$a;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lcg/r$a;

    return-object p0
.end method

.method public static values()[Lcg/r$a;
    .registers 1

    sget-object v0, Lcg/r$a;->h:[Lcg/r$a;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lcg/r$a;

    return-object v0
.end method
