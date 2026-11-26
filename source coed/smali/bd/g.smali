###### Class bd.g (bd.g)
.class public interface abstract Lbd/g;
.super Ljava/lang/Object;

# interfaces
.implements Lbd/x;
.implements Lbd/w;


# annotations
.annotation system Ldalvik/annotation/Signature;
    value = {
        "<E:",
        "Ljava/lang/Object;",
        ">",
        "Ljava/lang/Object;",
        "Lbd/x<",
        "TE;>;",
        "Lbd/w<",
        "TE;>;"
    }
.end annotation


# static fields
.field public static final X8:Lbd/g$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Lbd/g$a;->a:Lbd/g$a;

    sput-object v0, Lbd/g;->X8:Lbd/g$a;

    return-void
.end method

###### Class bd.g.a (bd.g$a)
.class public final Lbd/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# static fields
.field public static final synthetic a:Lbd/g$a;

.field public static final b:I


# direct methods
.method static constructor <clinit>()V
    .registers 8

    new-instance v0, Lbd/g$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lbd/g$a;->a:Lbd/g$a;

    const/16 v0, 0x40

    int-to-long v2, v0

    const/4 v0, 0x1

    int-to-long v4, v0

    const v0, 0x7ffffffe

    int-to-long v6, v0

    const-string v1, "kotlinx.coroutines.channels.defaultBuffer"

    invoke-static/range {v1 .. v7}, Lcom/google/android/gms/common/api/internal/n;->h(Ljava/lang/String;JJJ)J

    move-result-wide v0

    long-to-int v1, v0

    sput v1, Lbd/g$a;->b:I

    return-void
.end method
