###### Class xa.i (xa.i)
.class public final Lxa/i;
.super Ljava/lang/Object;


# static fields
.field public static final a:[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .registers 3

    const/4 v0, 0x1

    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lxa/i;->a:[Ljava/lang/String;

    const/4 v1, 0x0

    const-string v2, "\u0003ctx\u000clibvlcjni.so\u0002on\u0003tmp\u0006so.zip\u0006libvlc\u000bgetDir(...)\u000csupportedABI\u000cgetName(...)\u000esubstring(...)\u0014VLC codec loading...#VLC codec loaded. Restart playback.\u0008pathList\u0018nativeLibraryDirectories\u0008pathList\u0018nativeLibraryDirectories\u001esystemNativeLibraryDirectories\u0010makePathElements\u0019nativeLibraryPathElements\u0007Method \u0011 with parameters \u000e not found in \u0006Field \u000e not found in \u0008pathList\u0018nativeLibraryDirectories\u001esystemNativeLibraryDirectories\u0010makePathElements\u0019nativeLibraryPathElements"

    aput-object v2, v0, v1

    return-void
.end method
