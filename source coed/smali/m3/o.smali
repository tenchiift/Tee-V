###### Class m3.o (m3.o)
.class public final Lm3/o;
.super Ljava/lang/Object;


# instance fields
.field public final a:Z

.field public final b:Z

.field public final c:Z

.field public final d:I

.field public final e:Lz2/i;


# direct methods
.method public constructor <init>(ZZZILz2/i;)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lm3/o;->a:Z

    iput-boolean p2, p0, Lm3/o;->b:Z

    iput-boolean p3, p0, Lm3/o;->c:Z

    iput p4, p0, Lm3/o;->d:I

    iput-object p5, p0, Lm3/o;->e:Lz2/i;

    return-void
.end method
