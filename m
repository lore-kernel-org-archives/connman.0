Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419116;
	b=lXYejTydYCgqlWcbLdVCfvH2Bqm7u5HhwZgHVKBVxT6fY8ZPUNhykDPEH+0F1sLmhN74
	 0z9HkAfn55279DN27lcyx/RnkyysHP72spybgpcxjghnIwXzcmCG2BezwMbO/Le4oWNlJ
	 HZSDEg3NRf9f38RJoFMGnfyz+L/I/g5z4MN4wi6KTWAFE/8kjBeCys4n6iU+F2xS9xDyH
	 b/fnXIWsUP4MOuEkM7jiK4qyodv0d+R3zxSvuSfESZc3l0LRKuuW8gyErSoHRhiWb6g/R
	 b2hz79iGPAgJo1zd1bXfjJ4GuSUeGZdPU1ojkdv4GzVBfuSGAayJf4JYykfQ7MbGd6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419116;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=BJFy6sTVZpIYvVygXkaj4wNswr8f2tEGo6aFBq3BDtE=;
	b=XUJ+FKRZDl6zX+w1wex/Iz8EsFweyt3QAVyy1nsPl7SLC4xbwG1605HdW6pO6VzQyVz8
	 zHexKkheHyn9mypSo2evONIYJuy6SqBy7UG016RwIlvdaIEhaA8QFQMnfapAq73/476FZ
	 RnG94HtPoPejp9rE3FyA8D6Hd3+2yLL+WnDGoKH+bWPmtWC97RMkETjw1NII5X1v3jX+O
	 7Lo4Yc0h54dHEt9cFCZourF9xB5Erj8rn9Nzk/CtFXBkl01OmaWkGB2Qpokg61j1OJ8d0
	 Iwp8OGCVvvhzq6kG0Y8U1QnakVeYT0Kj9NIpgS/g0g+trlhPC+AwUaWGFnWso6FIeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=fFuSw7DM;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F94E606A327
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F94E606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=fFuSw7DM
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=BJFy6sTVZpIYvVygXkaj4wNswr8f2tEGo6aFBq3BDtE=; b=fFuSw7DMiJjyy5siz8aKwkIoDz
	QSMkL5JQ1ksxtMRP5K18WQ0otO0hoiHutw9xifId6tURDf7mwj+neiu/l+Ht/2NbVVpKhpcu7khh9
	awBYrWykhotKU1jH1ST6zkXFqkzW78o8mxlEXKbTtF4ysH4laAn4so2c3f7c4XH8g+J0g4rtJ2YQM
	5Fgv41uAUgisU49dgFYzRysKsP8B1Ah3CZpiDh6yqzo/9/p5sIBNQ4R9Mi/JV4z9pDSqVhP5+9ji6
	qEi7T+29FbUBECvnQnRE2uR5gSWdGrGUfCJsr3Wp5849Gggqz4AqpU/0712tyAYDXdpzD2Iy2XhiY
	WBfkd0VQ==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmot-0000000BFTK-0QVQ
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:15 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 34/41] vpn-settings: Add support for UserStorage path configuration
Date: Wed, 16 Dec 2026 12:59:06 +0200
Message-ID: <20261216105953.1634433-35-jussi.laakkonen@jolla.com>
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
X-Rspam-Score: -1.6 (-)
X-Rspam-Report: Action: no action
 Symbol: RCVD_TLS_ALL(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: MID_CONTAINS_FROM(1.00)
 Symbol: LOCAL_OUTBOUND(0.00)
 Symbol: TO_DN_NONE(0.00)
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: BAYES_HAM(-3.00)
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
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-35-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Read "UserStorage" from the configuration file. Use the default build
time path for both storage root and user storage when omitted from
configuration file.
---
 vpn/main.c         |  1 +
 vpn/vpn-settings.c | 19 +++++++++++++++++--
 vpn/vpn.h          |  1 +
 3 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/vpn/main.c b/vpn/main.c
index 0cdf8192..7cb49195 100644
--- a/vpn/main.c
+++ b/vpn/main.c
@@ -241,6 +241,7 @@ int main(int argc, char *argv[])
 
 	__connman_inotify_init();
 	__connman_storage_init(__vpn_settings_get_storage_root(),
+			__vpn_settings_get_user_storage_dir(),
 			__vpn_settings_get_storage_dir_permissions(),
 			__vpn_settings_get_storage_file_permissions());
 
diff --git a/vpn/vpn-settings.c b/vpn/vpn-settings.c
index 22e179f9..ff96f52b 100644
--- a/vpn/vpn-settings.c
+++ b/vpn/vpn-settings.c
@@ -43,6 +43,7 @@ static struct {
 	unsigned int timeout_inputreq;
 	char *storage_root;
 	char *state_dir;
+	char *user_storage_dir;
 	mode_t storage_dir_permissions;
 	mode_t storage_file_permissions;
 	mode_t umask;
@@ -55,6 +56,7 @@ static struct {
 	.timeout_inputreq		= DEFAULT_INPUT_REQUEST_TIMEOUT,
 	.storage_root			= NULL,
 	.state_dir			= NULL,
+	.user_storage_dir		= NULL,
 	.storage_dir_permissions	= DEFAULT_STORAGE_DIR_PERMISSIONS,
 	.storage_file_permissions	= DEFAULT_STORAGE_FILE_PERMISSIONS,
 	.umask				= DEFAULT_UMASK,
@@ -88,6 +90,13 @@ const char *__vpn_settings_get_storage_root()
 				DEFAULT_STORAGE_ROOT;
 }
 
+const char *__vpn_settings_get_user_storage_dir()
+{
+	return connman_vpn_settings.user_storage_dir ?
+				connman_vpn_settings.user_storage_dir :
+				DEFAULT_USER_STORAGE;
+}
+
 mode_t __vpn_settings_get_storage_dir_permissions()
 {
 	return connman_vpn_settings.storage_dir_permissions;
@@ -297,6 +306,8 @@ static void parse_config(GKeyFile *config, const char *file)
 						"StorageRoot");
 	connman_vpn_settings.state_dir = get_string(config, group,
 						"StateDirectory");
+	connman_vpn_settings.user_storage_dir = get_string(config, group,
+						"UserStorage");
 
 	get_perm(config, group, "StorageDirPermissions",
 				&connman_vpn_settings.storage_dir_permissions);
@@ -405,11 +416,12 @@ GKeyFile *__vpn_settings_load_config(const char *file)
 								err->message);
 		}
 
-		g_error_free(err);
 		g_key_file_unref(keyfile);
-		return NULL;
+		keyfile = NULL;
 	}
 
+	g_clear_error(&err);
+
 	return keyfile;
 }
 
@@ -442,6 +454,9 @@ void __vpn_settings_cleanup()
 	g_free(connman_vpn_settings.storage_root);
 	connman_vpn_settings.storage_root = NULL;
 
+	g_free(connman_vpn_settings.user_storage_dir);
+	connman_vpn_settings.user_storage_dir = NULL;
+
 	g_free(connman_vpn_settings.state_dir);
 	connman_vpn_settings.state_dir = NULL;
 
diff --git a/vpn/vpn.h b/vpn/vpn.h
index 29c40825..94cf42a8 100644
--- a/vpn/vpn.h
+++ b/vpn/vpn.h
@@ -127,6 +127,7 @@ GKeyFile *__vpn_settings_load_config(const char *file);
 unsigned int __vpn_settings_get_timeout_inputreq(void);
 
 const char *__vpn_settings_get_storage_root(void);
+const char *__vpn_settings_get_user_storage_dir(void);
 mode_t __vpn_settings_get_storage_dir_permissions(void);
 mode_t __vpn_settings_get_storage_file_permissions(void);
 mode_t __vpn_settings_get_umask(void);
-- 
2.47.3

