Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797419130;
	b=bM7jxaohnjz5aX/C4x3Q0SrnVgZZ/wUzmz3LHl364/eIi0BsSme9Hsvoa4vyIWQ62wPo
	 dzucAWlCg/ROCHVOpC22TgNtP2+KC0y1Lj2CBl0AQlKJrbfu+TvMSa6yKZEPEfUzLpxWp
	 MPITTzbk9Dn7Onc9lvEP5ud1g4KM77niBvkOK9ODcVRav5BDT7vWm4ADOxwzGOhMkuFmp
	 THoCqjXU1AVJXzTf/FmwXZOnOTu4BcCJA2uxZ5DdUTCUVHmQUVbWb89W0DmyHvDWOgRzO
	 jc17D98cA0nqkpya3ncTafcOVCmuEQN1Qs9QCP6/6GJ0VdZZXstwCL28TD/VRRdD6Lg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797419130;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-Rspam-Score:X-Rspam-Report;
	bh=UND+ZMnIwonhsUULm2TfctzvM95wyaBsG4zgI9qB9ak=;
	b=abcV67CZdWBxlH/kwicIk8orcGOQG8q10Z4zksCRUcIA593HvQ1KlhgRfUNBghK7cAXi
	 Qj9r6VqMS2mRV8NucSMDiZwg9gF/nIdIEqeJqy852OQilTMmLGEzWMEhuHL5fmexHUnUi
	 EjHzwLxlqMhpMYflSSzdXOS0CGmBMs749VwT2FSjrbpFaZwuTdy3r+jjvkonqdvrY2R7o
	 Oyhx4gbjTZkK13tarbq0/66fjTGdEHZytYt6InwQSCyvvgaCrA5d89ncKBoDmZwi4IBIz
	 KBW9IJ6j+m9FGDYmo7tS+t1vdOJvfeuy4C5CIRvtNBIDnG3R1v1NjuzXsw0f7+mdYRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=rUN4H3lN;
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8FD0606A320
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8FD0606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=rUN4H3lN
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:References:In-Reply-To:
	Message-ID:Date:Subject:To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:
	Content-Description:Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc
	:Resent-Message-ID:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=UND+ZMnIwonhsUULm2TfctzvM95wyaBsG4zgI9qB9ak=; b=rUN4H3lN4JmXfkr/dCb2owROwO
	dmoWMO5fmp8EACvpz+bbtQw8n71Jhb24C5egHfwnbQ5EO9TpSuLhzz0auR3Mr/A/nnko1uf9R8gNF
	Rr2xE5CBCBNR1f0ejF5siM65j/fMy5MvjxsDc58I/ZBaOmjqK94idK5WCVSjWG8uoW3mLAe9nNeAD
	tr3BAgekTOunvJpY9O4341lTrNTKfuntEttJDESTwnKHvyCIdvTokksJaaLn5neWV2VclRX6pJUWl
	PcKaR4sa72+rIQrQ5Qa6izJHfY2Iw4kpTEaftOzpu7zpMh6itvrYfUf/y6/tlV9m4A5HyaDwoT88C
	uw7G1p8A==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmp2-0000000BFTK-0ZJb
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:05:28 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 39/41] storage: Create user dir and save files with user perms in multiuser
Date: Wed, 16 Dec 2026 12:59:11 +0200
Message-ID: <20261216105953.1634433-40-jussi.laakkonen@jolla.com>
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
 Symbol: TEXT_WORDS_TRUNCATED(0.00)
 Symbol: FROM_HAS_DN(0.00)
 Symbol: FROM_EQ_ENVFROM(0.00)
 Symbol: RCVD_TLS_ALL(0.00)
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
 X-Symbol: TEXT_WORDS_TRUNCATED(0.00); A text part has more words than are processed [sampled=1]
 X-Symbol: FROM_HAS_DN(0.00); From header has a display name
 X-Symbol: FROM_EQ_ENVFROM(0.00); From address is the same as the envelope
 X-Symbol: RCVD_TLS_ALL(0.00); All hops used encrypted transports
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
 Message-ID: 20261216105953.1634433-40-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

Change uid and gid if creating dirs or saving files that belong to the
current user. This ensures that the contents is available for the user
as well.
---
 src/storage.c | 195 ++++++++++++++++++++++++++++++++++++++++++++------
 1 file changed, 172 insertions(+), 23 deletions(-)

diff --git a/src/storage.c b/src/storage.c
index 610f035a..9d56b556 100644
--- a/src/storage.c
+++ b/src/storage.c
@@ -326,6 +326,70 @@ static const char *storagedir_for(const char *name)
 	return NULL;
 }
 
+static struct passwd *check_user(uid_t uid, int *err, bool *system_user);
+
+static int storage_change_effective_user(uid_t new, uid_t *old)
+{
+	int err;
+	struct passwd *pwd;
+	uid_t old_euid;
+	gid_t old_egid;
+	gid_t new_egid;
+
+	old_euid = geteuid();
+	old_egid = getegid();
+
+	/* Get the user's group id with getpwuid(). */
+	pwd = check_user(new, &err, NULL);
+	if (!pwd) {
+		DBG("user %u not found: %d", new, err);
+		return err ? -err : -EINVAL;
+	}
+
+	new_egid = pwd->pw_gid;
+
+	/* When changing from root to user first change gid, then uid. */
+	if (old) {
+		if (setegid(new_egid) < 0) {
+			connman_warn("setegid() to %u failed %d",
+							new_egid, -errno);
+			return -errno;
+		}
+
+		if (seteuid(new) < 0) {
+			connman_warn("seteuid() to %u failed %d, rollback to "
+							"gid %u",
+							new, -errno, old_euid);
+			err = -errno;
+
+			if (setegid(old_egid) < 0) {
+				connman_warn("revert back to gid %u failed",
+							old_egid);
+				return -errno;
+			}
+
+			return err;
+		}
+
+		*old = old_euid;
+	/* When changing to root, first set uid to make gid change possible. */
+	} else {
+		if (seteuid(new) < 0) {
+			connman_warn("seteuid() failed %d, cannot change to %u",
+							-errno, new);
+			return -errno;
+		}
+
+		if (setegid(new_egid) < 0) {
+			connman_warn("setegid() failed %d, cannot change to %u",
+							-errno, new_egid);
+			return -errno;
+		}
+	}
+
+	return 0;
+}
+
 static gint storage_subdir_cmp(gconstpointer a, gconstpointer b)
 {
 	const struct storage_subdir *d1 = a;
@@ -956,6 +1020,7 @@ int __connman_storage_save_global(GKeyFile *keyfile)
 {
 	gchar *pathname;
 	int ret;
+	uid_t old_euid = 0;
 
 	if (!keyfile)
 		return -EINVAL;
@@ -965,10 +1030,27 @@ int __connman_storage_save_global(GKeyFile *keyfile)
 	if (!pathname)
 		return -ENOMEM;
 
+	if (USER_STORAGEDIR && storage.current_uid) {
+		old_euid = geteuid();
+		ret = storage_change_effective_user(storage.current_uid,
+							&old_euid);
+		if (ret) {
+			connman_error("failed to change to uid %u",
+						storage.current_uid);
+			return ret;
+		}
+	}
+
 	ret = storage_save(keyfile, pathname);
 
 	g_free(pathname);
 
+	if (USER_STORAGEDIR && storage.current_uid) {
+		if (storage_change_effective_user(old_euid, NULL) < 0)
+			connman_error("failed to change back to uid %u",
+						old_euid);
+	}
+
 	return ret;
 }
 
@@ -1187,6 +1269,8 @@ int __connman_storage_save_service(GKeyFile *keyfile, const char *service_id)
 	gchar *pathname;
 	gchar *dirname;
 	const char *storagedir;
+	bool user_service;
+	uid_t old_euid = 0;
 
 	if (!keyfile || !service_id_is_valid(service_id))
 		return -EINVAL;
@@ -1205,12 +1289,24 @@ int __connman_storage_save_service(GKeyFile *keyfile, const char *service_id)
 		return -ENOMEM;
 	}
 
+	user_service = is_user_wifi(service_id) && storage.current_uid;
+	if (user_service) {
+		err = storage_change_effective_user(storage.current_uid,
+							&old_euid);
+		if (err) {
+			connman_error("failed to change to uid %u",
+							storage.current_uid);
+			return err;
+		}
+	}
+
 	/* Returns 0 on both dir exists or is created */
-	if (g_mkdir_with_parents(dirname, STORAGE_DIR_MODE)) {
+	if (__connman_storage_create_dir(dirname, STORAGE_DIR_MODE)) {
 		connman_error("Cannot create dir for service %s, error %s",
 						dirname, strerror(errno));
 		g_free(dirname);
-		return -errno;
+		err = -errno;
+		goto out;
 	}
 
 	DBG("Created dir %s", dirname);
@@ -1223,6 +1319,13 @@ int __connman_storage_save_service(GKeyFile *keyfile, const char *service_id)
 
 	g_free(pathname);
 
+out:
+	if (user_service) {
+		if (storage_change_effective_user(old_euid, NULL) < 0)
+			connman_error("failed to change back to uid %u",
+							old_euid);
+	}
+
 	return err;
 }
 
@@ -1399,6 +1502,8 @@ int __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier)
 	gchar *id;
 	const char *storagedir;
 	int err;
+	bool user_service;
+	uid_t old_euid = 0;
 
 	if (!keyfile || !identifier || !*identifier)
 		return -EINVAL;
@@ -1415,18 +1520,33 @@ int __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier)
 	}
 
 	dirname = g_build_filename(storagedir, id, NULL);
-	g_free(id);
-
 	if (!dirname) {
 		connman_error("provider is not saved, no dirname");
+		g_free(id);
 		return -ENOMEM;
 	}
 
+	user_service = is_user_vpn(id) && storage.current_uid;
+	if (user_service) {
+		err = storage_change_effective_user(storage.current_uid,
+							&old_euid);
+		if (err) {
+			connman_error("failed to change to uid %u",
+							storage.current_uid);
+			g_free(dirname);
+			g_free(id);
+			return err;
+		}
+	}
+
+	g_free(id);
+
 	/* Returns 0 on both dir created or the dir already existed */
-	if (g_mkdir_with_parents(dirname, MODE)) {
+	if (__connman_storage_create_dir(dirname, MODE)) {
 		connman_error("Cannot create %s: %s", dirname, strerror(errno));
 		g_free(dirname);
-		return -errno;
+		err = -errno;
+		goto out;
 	}
 
 	DBG("Created dir %s", dirname);
@@ -1438,6 +1558,13 @@ int __connman_storage_save_provider(GKeyFile *keyfile, const char *identifier)
 
 	g_free(pathname);
 
+out:
+	if (user_service) {
+		if (storage_change_effective_user(old_euid, NULL) < 0)
+			connman_error("failed to change back to uid %u",
+							old_euid);
+	}
+
 	return err;
 }
 
@@ -1952,8 +2079,7 @@ mode_t __connman_storage_file_mode(void)
 	return storage_file_mode;
 }
 
-static struct passwd *check_user(uid_t uid, int *err,
-							bool *system_user)
+static struct passwd *check_user(uid_t uid, int *err, bool *system_user)
 {
 	const char *shell;
 	struct passwd *pwd;
@@ -1970,7 +2096,9 @@ static struct passwd *check_user(uid_t uid, int *err,
 		if (!errno)
 			DBG("uid \"%d\" does not exist", uid);
 
-		*system_user = false;
+		if (system_user)
+			*system_user = false;
+
 		goto out;
 	}
 
@@ -1990,14 +2118,18 @@ static struct passwd *check_user(uid_t uid, int *err,
 		DBG("invalid user %d:%s login shell %s", uid, pwd->pw_name,
 					pwd->pw_shell);
 		pwd = NULL;
-		*system_user = false;
+
+		if (system_user)
+			*system_user = false;
+
 		goto out;
 	}
 
-	*system_user = pwd->pw_uid == 0 || pwd->pw_uid == geteuid();
-
-	DBG("\"%d:%s\" is %s user", uid, pwd->pw_name,
-				*system_user ? "system" : "regular");
+	if (system_user) {
+		*system_user = pwd->pw_uid == 0 || pwd->pw_uid == geteuid();
+		DBG("\"%d:%s\" is %s user", uid, pwd->pw_name,
+					*system_user ? "system" : "regular");
+	}
 
 out:
 	*err = errno;
@@ -2006,10 +2138,11 @@ out:
 }
 
 static int set_user_dir(const char *root, enum connman_storage_dir_type type,
-			bool prepare_only)
+			uid_t euid, bool prepare_only)
 {
 	const char *dir;
 	int err;
+	uid_t old_euid = 0;
 
 	DBG("");
 
@@ -2036,6 +2169,14 @@ static int set_user_dir(const char *root, enum connman_storage_dir_type type,
 		return -EINVAL;
 	}
 
+	if (euid) {
+		err = storage_change_effective_user(euid, &old_euid);
+		if (err) {
+			connman_error("failed to change to uid %u", euid);
+			return err;
+		}
+	}
+
 	err = __connman_storage_create_dir(dir, storage_dir_mode);
 	if (err) {
 		DBG("cannot create connman user storage dir in %s error %s",
@@ -2055,6 +2196,12 @@ static int set_user_dir(const char *root, enum connman_storage_dir_type type,
 	}
 
 out:
+	if (euid) {
+		if (storage_change_effective_user(old_euid, NULL) < 0)
+			connman_error("failed to change back to uid %u",
+								old_euid);
+	}
+
 	if (err)
 		change_storage_dir(NULL, type, prepare_only);
 
@@ -2301,7 +2448,7 @@ static void change_user_reply(DBusPendingCall *call, void *user_data)
 	/* Preparations are done prior to D-Bus message to vpnd */
 	if (!data->prepare_only) {
 		err = set_user_dir(data->path, STORAGE_DIR_TYPE_MAIN,
-					data->prepare_only);
+					data->uid, data->prepare_only);
 		if (err)
 			goto err;
 	}
@@ -2322,8 +2469,8 @@ static void change_user_reply(DBusPendingCall *call, void *user_data)
 err:
 	/* When preparing revert to root user if vpnd fails to change user. */
 	if (data->prepare_only) {
-		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
 		data->uid = geteuid();
+		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, data->uid, false);
 		storage_change_uid(data->uid);
 	}
 
@@ -2521,7 +2668,7 @@ static DBusMessage *change_user_vpn(DBusConnection *conn,
 
 	DBG("path \"%s\"", path);
 
-	err = set_user_dir(path, STORAGE_DIR_TYPE_VPN, false);
+	err = set_user_dir(path, STORAGE_DIR_TYPE_VPN, uid, false);
 	switch (err) {
 	case 0:
 		break;
@@ -2596,7 +2743,7 @@ int __connman_storage_change_user(uid_t uid,
 	 */
 	if (user_data->prepare_only) {
 		err = set_user_dir(user_data->path, STORAGE_DIR_TYPE_MAIN,
-					user_data->prepare_only);
+					uid, user_data->prepare_only);
 		if (err)
 			goto out;
 	}
@@ -2609,8 +2756,9 @@ out:
 		 * is not successful revert back to root user in connmand.
 		 */
 		if (err != -EINPROGRESS) {
-			set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
 			user_data->uid = geteuid();
+			set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN,
+							user_data->uid, false);
 		}
 
 		/* Inform the caller twice when preparing */
@@ -2646,10 +2794,11 @@ static void result_cb(uid_t uid, int err, void *user_data)
 		DBG("user change to %u is in progress", uid);
 		break;
 	default:
+		uid_t euid = geteuid();
 		connman_error("changing uid %u to vpnd failed (err: %d), "
-				"reset to uid %u", uid, err, geteuid());
-		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, false);
-		storage_change_uid(geteuid());
+				"reset to uid %u", uid, err, euid);
+		set_user_dir(NULL, STORAGE_DIR_TYPE_MAIN, euid, false);
+		storage_change_uid(euid);
 		break;
 	}
 }
-- 
2.47.3

