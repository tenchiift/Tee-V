###### Class l5.j (l5.j)
.class public interface abstract Ll5/j;
.super Ljava/lang/Object;


# static fields
.field public static final Z8:Ll5/j$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ll5/j$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Ll5/j;->Z8:Ll5/j$a;

    return-void
.end method


# virtual methods
.method public abstract a(Ll5/u;)V
.end method

.method public abstract b(II)Ll5/w;
.end method

.method public abstract e()V
.end method

###### Class l5.j.a (l5.j$a)
.class public final Ll5/j$a;
.super Ljava/lang/Object;

# interfaces
.implements Ll5/j;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1
    name = null
.end annotation


# virtual methods
.method public final a(Ll5/u;)V
    .registers 2

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final b(II)Ll5/w;
    .registers 3

    new-instance p1, Ljava/lang/UnsupportedOperationException;

    invoke-direct {p1}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw p1
.end method

.method public final e()V
    .registers 2

    new-instance v0, Ljava/lang/UnsupportedOperationException;

    invoke-direct {v0}, Ljava/lang/UnsupportedOperationException;-><init>()V

    throw v0
.end method
