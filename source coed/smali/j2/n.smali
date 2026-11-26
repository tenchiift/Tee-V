###### Class j2.n (j2.n)
.class public abstract Lj2/n;
.super Ljava/lang/Object;


# static fields
.field public static final a:Ljava/util/HashSet;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    sput-object v0, Lj2/n;->a:Ljava/util/HashSet;

    return-void
.end method

###### Class j2.n.a (j2.n$a)
.class public final Lj2/n$a;
.super Lj2/n;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = "a"
.end annotation
