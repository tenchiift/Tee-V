###### Class vh.g (vh.g)
.class public final Lvh/g;
.super Ljava/lang/Object;


# static fields
.field public static volatile a:Ljava/lang/Object;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    sget-object v0, Ldc/u;->a:Ldc/u;

    sput-object v0, Lvh/g;->a:Ljava/lang/Object;

    return-void
.end method

###### Class vh.g.a (vh.g$a)
.class public final Lvh/g$a;
.super Ljava/lang/Object;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x19
    name = "a"
.end annotation


# instance fields
.field public final a:Ljava/lang/String;

.field public final b:Ljava/lang/String;


# direct methods
.method public constructor <init>(Ljava/lang/String;Ljava/lang/String;)V
    .registers 3

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lvh/g$a;->a:Ljava/lang/String;

    iput-object p2, p0, Lvh/g$a;->b:Ljava/lang/String;

    return-void
.end method
