###### Class m3.s (m3.s)
.class public final Lm3/s;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lm3/s$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lm3/s$a;->a:Lm3/s$a;

    sput-object v0, Lm3/s;->a:Lm3/s$a;

    return-void
.end method

###### Class m3.s.a (m3.s$a)
.class public final synthetic Lm3/s$a;
.super Lkotlin/jvm/internal/k;

# interfaces
.implements Lpc/a;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1001
    name = null
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Lkotlin/jvm/internal/k;",
        "Lpc/a<",
        "Ljava/lang/Long;",
        ">;"
    }
.end annotation


# static fields
.field public static final a:Lm3/s$a;


# direct methods
.method static constructor <clinit>()V
    .registers 6

    new-instance v0, Lm3/s$a;

    const-string v4, "currentTimeMillis()J"

    const/4 v5, 0x0

    const/4 v1, 0x0

    const-class v2, Ljava/lang/System;

    const-string v3, "currentTimeMillis"

    invoke-direct/range {v0 .. v5}, Lkotlin/jvm/internal/k;-><init>(ILjava/lang/Class;Ljava/lang/String;Ljava/lang/String;I)V

    sput-object v0, Lm3/s$a;->a:Lm3/s$a;

    return-void
.end method


# virtual methods
.method public final invoke()Ljava/lang/Object;
    .registers 3

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    invoke-static {v0, v1}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v0

    return-object v0
.end method
