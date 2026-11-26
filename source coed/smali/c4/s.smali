###### Class c4.s (c4.s)
.class public interface abstract Lc4/s;
.super Ljava/lang/Object;


# static fields
.field public static final a:Lc4/s$a;


# direct methods
.method static constructor <clinit>()V
    .registers 1

    new-instance v0, Lc4/s$a;

    invoke-direct {v0}, Ljava/lang/Object;-><init>()V

    sput-object v0, Lc4/s;->a:Lc4/s$a;

    return-void
.end method

###### Class c4.s.a (c4.s$a)
.class public final Lc4/s$a;
.super Ljava/lang/Object;

# interfaces
.implements Lc4/s;


# annotations
.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x9
    name = null
.end annotation
