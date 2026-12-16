Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418817;
	b=rGBsldILNBQ20SULURiuTgbSE5Oh/UG7UMGvsvmOCFocJzzvRMbXgJ+sJWJiWvuthUFh
	 7elWtaGB0vCG2wVjGakqVSLx6lNe7GU5QbUalmrdV1Fh55xZ8ExMiVoQThGaOPIF8qMcz
	 4F8wp7qgb0fBM2poIm7l2+WE6Y4BetbZasQ42x3E+sCHjwNqqTAiYBxfQIRGPQeKiRTqg
	 qngaGNjT0fPj14zMxwClqoy0QLSF1MtQYIctECyV4u6ZBTAwdPfqxQxyOHKfQPP1t1fy1
	 9hDVldSfOGscyAiVYe2QrEVKlu9cjEsQzHmAaI2crrZcPMP1g/Vh9jidBCYfvB8TShA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418817;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=aW+km8be2wdI+4Vw61vNuuANSaqz7fg/FEkThU/WPJg=;
	b=Gp1ghyBgbZeI+7qZLXOBtOzjezEQsFzjUELqfyrAPG3EeFDyHFX8wW84xCw4UKSoe5SO
	 ju8GviigdFPRiPByadGmNSs7uwkho6f88RFmI9fV/RCjytr0vR3nHSjJqaEw7sjMdFzVR
	 x060dBmb86qkTdpYyVf3l0WFpxp88fOCqiicf3cSg9v+/dERUoxuQ9zvoGRH79QDjEHMb
	 +6LFWA+4lMv0AbUUUeIfer4Wt7hNZPJVMpSgxBKFzVdhYrYb3DX4KvICe0P9Pu8ZnoIl+
	 +D5hlSXY2Px9YrijgnqGzdUuZEVKsAUMrjgiLvYPce3ddlY3U4Gy7TxRS2Xm7tVf3bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=JNA7BUar;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A9C0606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A9C0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=JNA7BUar
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=aW+km8be2wdI+4Vw61vNuuANSaqz7fg/FEkThU/WPJg=; b=JNA7BUarSDV7ZaTHr0k0UBPxm5
	f5a/TN0f8qEgl51iqJnxZK1z6y+fTTw62eRdrAisAL5nnTqCeAu1tqSglDY1jp6cI6XclgEf1J+9h
	h/BYZ3Y5VXHaAnZZdl/VPGZaJJuOzEkEU6vuKYXJZ1Q5gH3kUxphXtqmPdEuOH7E2dpHnTSf3LnlB
	1SpbXSOuEE616w9/jh4Pj+gHPHSFe7oPkItD8eP1/Gp0Pln6as275tqGdwI3p6NGl/Tz8t9YIUGSz
	YPzJRUR8EqXmOA9Auqvieh8uFjFwK6RIxXnltys6LZo8dQOvmh3z5TdyOPJIYCzH9H5z1IFkxyPi5
	Nu7Qr3Mg==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmjz-0000000BFTK-0R6l;
	Wed, 16 Dec 2026 13:00:15 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Cc: Hannu Mallat <hannu.mallat@jollamobile.com>
Subject: [PATCH 02/41] storage: Add inotify debug routines, don't ignore inotify reg failures
Date: Wed, 16 Dec 2026 12:58:34 +0200
Message-ID: <20261216105953.1634433-3-jussi.laakkonen@jolla.com>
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
 Symbol: TO_MATCH_ENVRCPT_ALL(0.00)
 Symbol: BAYES_HAM(-3.00)
 Symbol: MIME_GOOD(-0.10)
 Symbol: RCPT_COUNT_TWO(0.00)
 Symbol: RCVD_VIA_SMTP_AUTH(0.00)
 Symbol: ARC_NA(0.00)
 Symbol: ASN(0.00)
 Symbol: RCVD_COUNT_ONE(0.00)
 Symbol: MIME_TRACE(0.00)
 Symbol: TO_DN_SOME(0.00)
 Symbol: KAPSI_OUTBOUND(0.00)
 Symbol: R_MISSING_CHARSET(0.50)
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: MID_CONTAINS_FROM(1.00); Message-ID contains From address
 X-Symbol: LOCAL_OUTBOUND(0.00); Mail from local to external domain
 X-Symbol: TO_MATCH_ENVRCPT_ALL(0.00); All of the recipients match the envelope
 X-Symbol: BAYES_HAM(-3.00); Message probably ham, probability:  [100.00%]
 X-Symbol: MIME_GOOD(-0.10); Known content-type [text/plain]
 X-Symbol: RCPT_COUNT_TWO(0.00); Two recipients [2]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: TO_DN_SOME(0.00); Some of the recipients have display names
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-3-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

From: Hannu Mallat <hannu.mallat@jollamobile.com>

Added debug functions to print out inotify events and
current service list contents.

If cleanup is required on unregister, ignoring the registration failures
may cause infinite loop in storage_dir_cleanup() if registration actually
fails.

---
 src/storage.c | 108 +++++++++++++++++++++++++++++++++++++++++++++++---
 1 file changed, 103 insertions(+), 5 deletions(-)

diff --git a/src/storage.c b/src/storage.c
index eda7baea..d3241874 100644
--- a/src/storage.c
+++ b/src/storage.c
@@ -39,6 +39,10 @@
 #define MODE		(S_IRUSR | S_IWUSR | S_IXUSR | S_IRGRP | \
 			S_IXGRP | S_IROTH | S_IXOTH)
 
+#define NAME_MASK (IN_ACCESS | IN_ATTRIB | IN_CLOSE_WRITE | IN_CLOSE_NOWRITE | \
+			IN_CREATE | IN_DELETE | IN_MODIFY | IN_MOVED_FROM | \
+			IN_MOVED_TO | IN_OPEN)
+
 struct storage_subdir {
 	gchar *name;
 	gboolean has_settings;
@@ -71,6 +75,86 @@ static void keyfile_inotify_cb(struct inotify_event *event,
 				const char *ident,
 				gpointer user_data);
 
+gboolean is_service_dir_name(const char *name);
+
+gboolean is_provider_dir_name(const char *name);
+
+static void debug_subdirs(void)
+{
+	GList *l;
+
+	if (!storage.initialized) {
+		DBG("Storage subdirs not initialized.");
+		return;
+	}
+
+	DBG("Storage subdirs: {");
+	for (l = storage.subdirs; l; l = l->next) {
+		struct storage_subdir *subdir = l->data;
+		DBG("\t%s[%s]", subdir->name,
+			subdir->has_settings ? (
+				is_service_dir_name(subdir->name) ? "S" :
+				is_provider_dir_name(subdir->name) ? "P" :
+				"X") : "-");
+	}
+	DBG("}");
+}
+
+static void debug_inotify_event(struct inotify_event *event)
+{
+	static const char *flags[] = {
+		"IN_ACCESS", 		// 1
+		"IN_MODIFY", 		// 2
+		"IN_ATTRIB", 		// 4
+		"IN_CLOSE_WRITE",	// 8
+
+		"IN_CLOSE_NOWRITE",	// 10
+		"IN_OPEN",		// 20
+		"IN_MOVED_FROM",	// 40
+		"IN_MOVED_TO",		// 80
+
+		"IN_CREATE",		// 100
+		"IN_DELETE",		// 200
+		"IN_DELETE_SELF",	// 400
+		"IN_MOVE_SELF",		// 800
+
+		"UNDEFINED_1000",
+		"IN_UNMOUNT",		// 2000
+		"IN_Q_OVERFLOW",	// 4000
+		"IN_IGNORED",		// 8000
+
+		"UNDEFINED_10000",
+		"UNDEFINED_20000",
+		"UNDEFINED_40000",
+		"UNDEFINED_80000",
+
+		"UNDEFINED_100000",
+		"UNDEFINED_200000",
+		"UNDEFINED_400000",
+		"UNDEFINED_800000",
+
+		"IN_ONLYDIR",           // 1000000
+		"IN_DONT_FOLLOW",	// 2000000
+		"IN_EXCL_UNLINK",	// 4000000
+		"UNDEFINED_800000",
+
+		"UNDEFINED_1000000",
+		"IN_MASK_ADD",		// 20000000
+		"IN_ISDIR",		// 40000000
+		"IN_ONESHOT",		// 80000000
+	};
+	int i;
+
+	DBG("Event flags: ");
+	for (i = 0; i < 32; i++) {
+		if (event->mask & (1 << i))
+			DBG("\t%s", flags[i]);
+	}
+
+	if (event->mask & NAME_MASK)
+		DBG("Event name: %s", event->name);
+}
+
 bool service_id_is_valid(const char *id)
 {
 	char *check = g_strdup_printf("%s/service/%s", CONNMAN_PATH, id);
@@ -152,8 +236,11 @@ static void storage_subdir_append(const char *name)
 	storage.subdirs = g_list_prepend(storage.subdirs, subdir);
 
 	str = g_strdup_printf("%s/%s", STORAGEDIR, subdir->name);
-	connman_inotify_register(str, storage_inotify_subdir_cb, subdir,
-				storage_subdir_free);
+
+	if (connman_inotify_register(str, storage_inotify_subdir_cb, subdir,
+				storage_subdir_free) != 0)
+		storage_subdir_free(subdir);
+
 	g_free(str);
 }
 
@@ -164,6 +251,7 @@ static void storage_inotify_subdir_cb(struct inotify_event *event,
 	struct storage_subdir *subdir = user_data;
 
 	DBG("name %s", subdir->name);
+	debug_inotify_event(event);
 
 	/* Only interested in files here */
 	if (event->mask & IN_ISDIR)
@@ -196,6 +284,7 @@ static void storage_inotify_cb(struct inotify_event *event, const char *ident,
 				gpointer user_data)
 {
 	DBG("");
+	debug_inotify_event(event);
 
 	if (event->mask & IN_DELETE_SELF) {
 		DBG("delete self");
@@ -214,8 +303,10 @@ static void storage_inotify_cb(struct inotify_event *event, const char *ident,
 		DBG("delete/move-from %s", event->name);
 		pos = g_list_find_custom(storage.subdirs, &key,
 					storage_subdir_cmp);
-		if (pos)
+		if (pos) {
 			storage_subdir_unregister(pos->data);
+			debug_subdirs();
+		}
 
 		return;
 	}
@@ -223,6 +314,7 @@ static void storage_inotify_cb(struct inotify_event *event, const char *ident,
 	if ((event->mask & IN_CREATE) || (event->mask & IN_MOVED_TO)) {
 		DBG("create %s", event->name);
 		storage_subdir_append(event->name);
+		debug_subdirs();
 		return;
 	}
 }
@@ -250,6 +342,7 @@ static void storage_dir_init(void)
 		case DT_DIR:
 		case DT_UNKNOWN:
 			storage_subdir_append(d->d_name);
+			debug_subdirs();
 			break;
 		}
 	}
@@ -305,8 +398,10 @@ static void keyfile_insert(const char *pathname, GKeyFile *keyfile)
 	record->pathname = g_strdup(pathname);
 	record->keyfile = g_key_file_ref(keyfile);
 	g_hash_table_insert(keyfile_hash, record->pathname, record);
-	connman_inotify_register(pathname, keyfile_inotify_cb, record,
-				keyfile_free);
+
+	if (connman_inotify_register(pathname, keyfile_inotify_cb, record,
+				keyfile_free) != 0)
+		keyfile_free(record);
 }
 
 static void keyfile_inotify_cb(struct inotify_event *event,
@@ -315,6 +410,9 @@ static void keyfile_inotify_cb(struct inotify_event *event,
 {
 	struct keyfile_record *record = user_data;
 
+	DBG("name %s", record->pathname);
+	debug_inotify_event(event);
+
 	if ((event->mask & IN_DELETE_SELF) || (event->mask & IN_MOVE_SELF) ||
 		(event->mask & IN_MODIFY) || (event->mask & IN_IGNORED)) {
 		DBG("File for record %p path %s changed, dropping from cache.",
-- 
2.47.3

