###### Class q4.s (q4.s)
.class public final Lq4/s;
.super Ljava/lang/Object;

# interfaces
.implements Le4/q;


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Le4/o;


# direct methods
.method public constructor <init>(Ljava/lang/String;Le4/o;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lq4/s;->a:Ljava/lang/String;

    iput-object p2, p0, Lq4/s;->b:Le4/o;

    return-void
.end method


# virtual methods
.method public final getFormat()Le4/o;
    .registers 2

    iget-object v0, p0, Lq4/s;->b:Le4/o;

    return-object v0
.end method
