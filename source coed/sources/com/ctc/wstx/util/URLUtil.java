package com.ctc.wstx.util;

import androidx.appcompat.app.r;
import java.io.File;
import java.io.FileInputStream;
import java.io.FileOutputStream;
import java.io.IOException;
import java.io.InputStream;
import java.io.OutputStream;
import java.net.MalformedURLException;
import java.net.URI;
import java.net.URISyntaxException;
import java.net.URL;
import java.net.URLDecoder;
import java.util.regex.Pattern;

/* JADX INFO: loaded from: classes.dex */
public final class URLUtil {
    private static final Pattern URI_WINDOWS_FILE_PATTERN = Pattern.compile("^file:///\\p{Alpha}|.*$");

    private URLUtil() {
    }

    private static String cleanSystemId(String str) {
        int iIndexOf = str.indexOf(124);
        if (iIndexOf <= 0 || !URI_WINDOWS_FILE_PATTERN.matcher(str).matches()) {
            return str;
        }
        StringBuilder sb2 = new StringBuilder(str);
        sb2.setCharAt(iIndexOf, ':');
        return sb2.toString();
    }

    public static InputStream inputStreamFromURL(URL url) throws IOException {
        String host;
        if (!"file".equals(url.getProtocol()) || ((host = url.getHost()) != null && host.length() != 0)) {
            return url.openStream();
        }
        String path = url.getPath();
        if (path.indexOf(37) >= 0) {
            path = URLDecoder.decode(path, "UTF-8");
        }
        return new FileInputStream(path);
    }

    public static OutputStream outputStreamFromURL(URL url) throws IOException {
        String host;
        return ("file".equals(url.getProtocol()) && ((host = url.getHost()) == null || host.length() == 0)) ? new FileOutputStream(url.getPath()) : url.openConnection().getOutputStream();
    }

    private static void throwIOException(Exception exc, String str) throws IOException {
        StringBuilder sbB = r.b("[resolving systemId '", str, "']: ");
        sbB.append(exc.toString());
        throw ExceptionUtil.constructIOException(sbB.toString(), exc);
    }

    public static URL toURL(File file) throws IOException {
        return file.toURI().toURL();
    }

    public static URI uriFromSystemId(String str) throws IOException {
        try {
            if (str.indexOf(124, 0) > 0 && URI_WINDOWS_FILE_PATTERN.matcher(str).matches()) {
                return new URI(str.replace('|', ':'));
            }
            int iIndexOf = str.indexOf(58, 0);
            if (iIndexOf >= 3 && iIndexOf <= 8) {
                return new URI(str);
            }
            String absolutePath = new File(str).getAbsolutePath();
            char c10 = File.separatorChar;
            if (c10 != '/') {
                absolutePath = absolutePath.replace(c10, '/');
            }
            if (absolutePath.length() > 0 && absolutePath.charAt(0) != '/') {
                absolutePath = "/".concat(absolutePath);
            }
            return new URI("file", absolutePath, null);
        } catch (URISyntaxException e10) {
            throwIOException(e10, str);
            return null;
        }
    }

    public static URL urlFromCurrentDir() throws IOException {
        return toURL(new File("a").getAbsoluteFile().getParentFile());
    }

    public static URL urlFromSystemId(String str) throws IOException {
        try {
            String strCleanSystemId = cleanSystemId(str);
            int iIndexOf = strCleanSystemId.indexOf(58, 0);
            if (iIndexOf >= 3 && iIndexOf <= 8) {
                return new URL(strCleanSystemId);
            }
            String absolutePath = new File(strCleanSystemId).getAbsolutePath();
            char c10 = File.separatorChar;
            if (c10 != '/') {
                absolutePath = absolutePath.replace(c10, '/');
            }
            if (absolutePath.length() > 0 && absolutePath.charAt(0) != '/') {
                absolutePath = "/".concat(absolutePath);
            }
            return new URL("file", "", absolutePath);
        } catch (MalformedURLException e10) {
            throwIOException(e10, str);
            return null;
        }
    }

    public static URL urlFromSystemId(String str, URL url) throws IOException {
        if (url == null) {
            return urlFromSystemId(str);
        }
        try {
            str = cleanSystemId(str);
            return new URL(url, str);
        } catch (MalformedURLException e10) {
            throwIOException(e10, str);
            return null;
        }
    }
}
