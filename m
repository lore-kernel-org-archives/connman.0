Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=vIix1xYjwCiBTgdhuIQBzpqlwFGTXpqGME/biDt5iSnApyvzXxayAZC2n6OItDRDzxHv
	 k1cYCf1GpAUa7boOLq3f4sRNXRkWlvx3XVDT8UZkIDGqIly5cvuJxaFXIgvqsQQlabwE5
	 RF7kgOmvDjBOJhMDe+wpgeAPLvbyuLaZu/sfaPK2yPJxrYKDiIFT0AzEYFwnqzRig/Ijc
	 M9XJULEVAzmslLCtqAJ9zrl1mlKyBNlfZmLREYY715CG1MFbhRBhv5hjAPhSW0rWfggzP
	 rtzvl5t7YhmmAcCOl3nY9VRsqYFnk4NH+XXLa3Nx98NDXcBRLmi8CSgaSFDyn8/YmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=O3hXxizGyu5Hv7IaHdXBGR/QVmoy7LeJ2DVoTrFNmrQ=;
	b=jdqPu2rATXOzwOdmkrT4tJX5yoY3CrpxTr1lsTOK4JRQxOFrhU7APnBAU7xDRuXJcrJ3
	 JwIukZIK9tKpNVAYd8ktTPRPeO0QGykuxNz2IQYxKBkAo3OfQI3VKOR+ScC+HPVsjVQe/
	 WnKyLD2I8Xa4S2ZSMczxFNptlX2DGV0oK+b+OUhLqesPHiEn3BCsWh+QZuHVx4jj5njvk
	 Kv7djnswv8Y1G+BjhTgTXKD8KaEP7ScEafxgXWWQ+TYeuNnXoDXFg6zWfxeReDpKw4pmJ
	 lS2r44d3EA63Id5GO3zFCRuE51V5XQpka3gpLpK42un5p5PtGaVnDj7Ko1pMPdWIDOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=rUsItWPS;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D2A8606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9D2A8606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=rUsItWPS
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=O3hXxizGyu5Hv7IaHdXBGR/QVmoy7LeJ2DVoTrFNmrQ=; b=rUsItWPS5stcABIWJ1l2lyXCw6
	V+Iziq98bNk58z4xY+/E1HeQ9mZcQOHt0DkFlpfRrIdgvjR/nvtNxsbw6ImSkasWHyECRqca2HDhi
	cKGO16SI68KSDsceMYcKDZ/90gLs4t2uRn9Pub8F+llbf7hP81H2k2OoKmm4WxnMTNiUcDY5A7vQI
	MlDvWkeKgDWWwoFnEAcGOf8be43mFtVyBK3eo7Da0BLMHhgRT++dh/Ox9+LrEtDlMqQGnTjGMzHXd
	xB9fyn88G5CEiBUXPq5EBnmPjqS3mrgwIkaKJPVrcI7KbfRNd+smf7FkR8h/MoxsH68T5y1RNUINp
	Icii6P2Q==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmon-0000000BFTK-46TY
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:14 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 28/41] main: Add StorageRoot perms and default to 755.
Date: Wed, 16 Dec 2026 12:59:00 +0200
Message-ID: <20261216105953.1634433-29-jussi.laakkonen@jolla.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
References: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
X-Mailing-List: connman@lists.linux.dev
List-Id: <connman.lists.linux.dev>
List-Post: <mailto:connman@lists.linux.dev>
List-Help: <mailto:connman+help@lists.linux.dev>
List-Subscribe: <mailto:connman+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:connman+unsubscribe@lists.linux.dev>
List-Owner: <mailto:connman+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Rspam-Score: -1.5 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-2.93)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: RCPT_COUNT_ONE(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_DN_NONE(0.00); None of the recipients have display names
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: BAYES_HAM(-2.93); Message probably ham, probability:  [99.70%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-29-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Add a StorageRootPermissions configuration variable to be used to define
the permissions for the main StorageRoot dir. The StorageRoot is now
created with the set permissions, which defaults to 755. For other
content below the StorageRoot the StorageDirPermissions are used.

This directory is attempted to be created at startup.
__connman_storage_create_dir() will return error only when the dir
cannot be created, no error is returned with EEXIST.
---
 src/main.c | 26 +++++++++++++++++++++++---
 1 file changed, 23 insertions(+), 3 deletions(-)

diff --git a/src/main.c b/src/main.c
index 7978ca9d..f8ab4ecf 100644
--- a/src/main.c
+++ b/src/main.c
@@ -43,6 +43,7 @@
 
 #define DEFAULT_INPUT_REQUEST_TIMEOUT (120 * 1000)
 #define DEFAULT_BROWSER_LAUNCH_TIMEOUT (300 * 1000)
+#define DEFAULT_STOGAGE_ROOT_PERMISSIONS (0755)
 #define DEFAULT_STORAGE_DIR_PERMISSIONS (0700)
 #define DEFAULT_STORAGE_FILE_PERMISSIONS (0600)
 #define DEFAULT_UMASK (0077)
@@ -121,6 +122,7 @@ static struct {
 	char **tethering_technologies;
 	bool persistent_tethering_mode;
 	char *storage_root;
+	mode_t storage_root_permissions;
 	mode_t storage_dir_permissions;
 	mode_t storage_file_permissions;
 	mode_t umask;
@@ -161,6 +163,7 @@ static struct {
 	.single_tech = false,
 	.tethering_technologies = NULL,
 	.persistent_tethering_mode = false,
+	.storage_root_permissions = DEFAULT_STOGAGE_ROOT_PERMISSIONS,
 	.storage_dir_permissions = DEFAULT_STORAGE_DIR_PERMISSIONS,
 	.storage_file_permissions = DEFAULT_STORAGE_FILE_PERMISSIONS,
 	.umask = DEFAULT_UMASK,
@@ -204,6 +207,7 @@ static struct {
 #define CONF_TETHERING_TECHNOLOGIES      "TetheringTechnologies"
 #define CONF_PERSISTENT_TETHERING_MODE  "PersistentTetheringMode"
 #define CONF_STORAGE_ROOT               "StorageRoot"
+#define CONF_STORAGE_ROOT_PERMISSIONS   "StorageRootPermissions"
 #define CONF_STORAGE_DIR_PERMISSIONS    "StorageDirPermissions"
 #define CONF_STORAGE_FILE_PERMISSIONS   "StorageFilePermissions"
 #define CONF_UMASK                      "Umask"
@@ -246,6 +250,7 @@ static const char *supported_options[] = {
 	CONF_TETHERING_TECHNOLOGIES,
 	CONF_PERSISTENT_TETHERING_MODE,
 	CONF_STORAGE_ROOT,
+	CONF_STORAGE_ROOT_PERMISSIONS,
 	CONF_STORAGE_DIR_PERMISSIONS,
 	CONF_STORAGE_FILE_PERMISSIONS,
 	CONF_UMASK,
@@ -669,6 +674,9 @@ static void parse_config(GKeyFile *config, const char *file)
 	connman_settings.storage_root = __connman_config_get_string(config,
 				GENERAL_GROUP, CONF_STORAGE_ROOT, NULL);
 
+	parse_perm(config, GENERAL_GROUP, CONF_STORAGE_ROOT_PERMISSIONS,
+				&connman_settings.storage_root_permissions);
+
 	parse_perm(config, GENERAL_GROUP, CONF_STORAGE_DIR_PERMISSIONS,
 				&connman_settings.storage_dir_permissions);
 
@@ -1246,6 +1254,7 @@ int main(int argc, char *argv[])
 	DBusConnection *conn;
 	DBusError err;
 	guint signal;
+	int fs_err;
 
 	context = g_option_context_new(NULL);
 	g_option_context_add_main_entries(context, options, NULL);
@@ -1306,9 +1315,20 @@ int main(int argc, char *argv[])
 				connman_settings.storage_dir_permissions,
 				connman_settings.storage_file_permissions);
 
-	if (__connman_storage_create_dir(STORAGEDIR,
-				connman_settings.storage_dir_permissions)) {
-		connman_error("failed to create storage directory");
+	fs_err = __connman_storage_create_dir(connman_settings.storage_root,
+				connman_settings.storage_root_permissions);
+	if (fs_err)
+		connman_error("failed to create storage root %s: %s "
+					"settings cannot be saved.",
+					connman_settings.storage_root,
+					strerror(-fs_err));
+
+	fs_err = __connman_storage_create_dir(STORAGEDIR,
+				connman_settings.storage_dir_permissions);
+	if (fs_err) {
+		connman_error("failed to create storage directory %s: %s "
+					"settings cannot be saved",
+					STORAGEDIR, strerror(-fs_err));
 	} else {
 		if (__connman_storage_register_dbus(STORAGE_DIR_TYPE_MAIN,
 					&storage_callbacks))
-- 
2.47.3

