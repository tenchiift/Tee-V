###### Class m4.d (m4.d)
.class public final Lm4/d;
.super Ljava/lang/Object;


# instance fields
.field public final a:Lm4/e$b;

.field public final b:Lb5/m;

.field public c:J

.field public d:J


# direct methods
.method public constructor <init>()V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Lm4/e$b;

    invoke-direct {v0}, Lm4/e$b;-><init>()V

    iput-object v0, p0, Lm4/d;->a:Lm4/e$b;

    new-instance v0, Lb5/m;

    const/16 v1, 0x11a

    invoke-direct {v0, v1}, Lb5/m;-><init>(I)V

    iput-object v0, p0, Lm4/d;->b:Lb5/m;

    const-wide/16 v0, -0x1

    iput-wide v0, p0, Lm4/d;->c:J

    return-void
.end method
