###### Class ff.j (ff.j)
.class public final Lff/j;
.super Ljava/lang/Object;

# interfaces
.implements Ljava/io/Closeable;


# instance fields
.field public final a:I

.field public final b:Ljava/lang/String;

.field public final c:Lff/a;


# direct methods
.method public constructor <init>(ILjava/lang/String;Lff/a;)V
    .registers 4

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput p1, p0, Lff/j;->a:I

    iput-object p2, p0, Lff/j;->b:Ljava/lang/String;

    iput-object p3, p0, Lff/j;->c:Lff/a;

    return-void
.end method


# virtual methods
.method public final close()V
    .registers 1

    return-void
.end method
