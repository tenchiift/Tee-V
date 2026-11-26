###### Class q4.c (q4.c)
.class public final Lq4/c;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final a:Le4/o$a;


# direct methods
.method public constructor <init>()V
    .registers 2

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    new-instance v0, Le4/o$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    iput-object v0, p0, Lq4/c;->a:Le4/o$a;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .registers 4

    check-cast p1, Lq4/s;

    check-cast p2, Lq4/s;

    iget-object p1, p1, Lq4/s;->b:Le4/o;

    iget-object p2, p2, Lq4/s;->b:Le4/o;

    iget-object v0, p0, Lq4/c;->a:Le4/o$a;

    invoke-virtual {v0, p1, p2}, Le4/o$a;->compare(Ljava/lang/Object;Ljava/lang/Object;)I

    move-result p1

    return p1
.end method
