###### Class i3.f (i3.f)
.class public final enum Li3/f;
.super Ljava/lang/Enum;


# static fields
.field public static final enum a:Li3/f;

.field public static final enum b:Li3/f;

.field public static final synthetic c:[Li3/f;


# direct methods
.method static constructor <clinit>()V
    .registers 5

    new-instance v0, Li3/f;

    const-string v1, "FILL"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v0, Li3/f;->a:Li3/f;

    new-instance v1, Li3/f;

    const-string v3, "FIT"

    const/4 v4, 0x1

    invoke-direct {v1, v3, v4}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    sput-object v1, Li3/f;->b:Li3/f;

    const/4 v3, 0x2

    new-array v3, v3, [Li3/f;

    aput-object v0, v3, v2

    aput-object v1, v3, v4

    sput-object v3, Li3/f;->c:[Li3/f;

    return-void
.end method

.method public constructor <init>()V
    .registers 1

    const/4 p0, 0x0

    throw p0
.end method

.method public static valueOf(Ljava/lang/String;)Li3/f;
    .registers 2

    const-class v0, Li3/f;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Li3/f;

    return-object p0
.end method

.method public static values()[Li3/f;
    .registers 1

    sget-object v0, Li3/f;->c:[Li3/f;

    invoke-virtual {v0}, Ljava/lang/Object;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Li3/f;

    return-object v0
.end method
