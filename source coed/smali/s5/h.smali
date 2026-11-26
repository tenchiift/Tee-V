###### Class s5.h (s5.h)
.class public final Ls5/h;
.super Ljava/lang/Object;


# static fields
.field public static final d:Lp9/j;

.field public static final e:Lp9/j;


# instance fields
.field public final a:Ljava/util/ArrayList;

.field public b:I

.field public c:I


# direct methods
.method static constructor <clinit>()V
    .registers 3

    new-instance v0, Lp9/b$b;

    const/16 v1, 0x3a

    invoke-direct {v0, v1}, Lp9/b$b;-><init>(C)V

    new-instance v1, Lp9/j;

    new-instance v2, Lp9/i;

    invoke-direct {v2, v0}, Lp9/i;-><init>(Lp9/b$b;)V

    invoke-direct {v1, v2}, Lp9/j;-><init>(Lp9/i;)V

    sput-object v1, Ls5/h;->d:Lp9/j;

    new-instance v0, Lp9/b$b;

    const/16 v1, 0x2a

    invoke-direct {v0, v1}, Lp9/b$b;-><init>(C)V

    new-instance v1, Lp9/j;

    new-instance v2, Lp9/i;

    invoke-direct {v2, v0}, Lp9/i;-><init>(Lp9/b$b;)V

    invoke-direct {v1, v2}, Lp9/j;-><init>(Lp9/i;)V

    sput-object v1, Ls5/h;->e:Lp9/j;

    return-void
.end method

.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Ls5/h;->a:Ljava/util/ArrayList;

    const/4 v0, 0x0

    iput v0, p0, Ls5/h;->b:I

    return-void
.end method

###### Class s5.h.a (s5.h$a)
.class public final Ls5/h$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:J

.field public final b:I


# direct methods
.method public constructor <init>(IJ)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p2, p0, Ls5/h$a;->a:J

    iput p1, p0, Ls5/h$a;->b:I

    return-void
.end method
