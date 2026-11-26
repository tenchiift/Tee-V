###### Class zc.l2 (zc.l2)
.class public final Lzc/l2;
.super Lgc/a;


# static fields
.field public static final b:Lzc/l2$a;


# instance fields
.field public a:Z


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lzc/l2$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lzc/l2;->b:Lzc/l2$a;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    sget-object v0, Lzc/l2;->b:Lzc/l2$a;

    invoke-direct {p0, v0}, Lgc/a;-><init>(Lgc/f$c;)V

    return-void
.end method

###### Class zc.l2.a (zc.l2$a)
.class public final Lzc/l2$a;
.super Ljava/lang/Object;

# interfaces
.implements Lgc/f$c;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Object;",
        "Lgc/f$c<",
        "Lzc/l2;",
        ">;"
    }
.end annotation
