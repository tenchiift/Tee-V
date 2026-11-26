###### Class p5.b (p5.b)
.class public final Lp5/b;
.super Ljava/lang/Object;


# instance fields
.field public final a:J

.field public final b:Lq9/l0;


# direct methods
.method public constructor <init>(JLq9/l0;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-wide p1, p0, Lp5/b;->a:J

    iput-object p3, p0, Lp5/b;->b:Lq9/l0;

    return-void
.end method

###### Class p5.b.a (p5.b$a)
.class public final Lp5/b$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:J

.field public final c:J


# direct methods
.method public constructor <init>(Ljava/lang/String;JJ)V
    .registers 6

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lp5/b$a;->a:Ljava/lang/String;

    iput-wide p2, p0, Lp5/b$a;->b:J

    iput-wide p4, p0, Lp5/b$a;->c:J

    return-void
.end method
