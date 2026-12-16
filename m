Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.232.154.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797418814;
	b=nJ7vcuf4izoYUHXf/KsCLby2hpXOWcDZjAeo5gSRWG92L/1ZaO2Ms8icpaOGEu3DUiz/
	 E5o8ma2fmh2mu6lS0bdAKoSxSn/KW47hQuXOZenJInOzgkO/i2Jtw//4Jp37CW4fLvI2c
	 ZKzYZhqBIHtKAW6l4OrsxAPf32ybTdhxrElC68o/1ZeWbQRQ6ULyvsq+KsoCoiVhs3d0s
	 SQB/KWAXxATxoa1qM9BzBA2PQNlOmXoiNyzKDmfVCo56vporDEVPqBSzemHctNojoaa57
	 DM4sVe7XGVnHeg8Gy3lZJVu9ajr3Y/CcCZ3cSzqlO+s1j9yoHCb8ZxFee4QNzr3gS3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797418814;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Subject:Date:Message-ID:
	 X-Mailer:MIME-Version:Content-Transfer-Encoding:X-Rspam-Score:
	 X-Rspam-Report;
	bh=eAfjjdSJpINyuUmrXtzcoCkYAJ1DGIqVvm/owU63bb8=;
	b=UODjZ8I4jBfOG0FCfnH9CEiv2/gHo8Z8sr6xMX/xZ1MlTCsk+op9h0nmD6DPYtCRCLsP
	 i+lSWUvZHlVONCbNORydump4s2MyPyaMFy9b0rtbY3b+Maj5geYTnYUWoaipvM/t+j857
	 CL1Uee0/gJaOdNXYsszoq6DISoGDrwnPVidhnAVJPlBage8ZcXkkkHmY/R2NTTGiMiU8H
	 sL6hCY96zM5OMh77RLuKOlZfuO7y1uvW24d1QvGEeczeW5kJsBblJrtpbmRChDUTJpkBi
	 UijYXR64RDvxhCMarTF+65YCYEouTBTJTWYPYEPIsbg2UorRcU9l+cZqxDw9r9FIdGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=fail header.from=jolla.com;
	spf=pass smtp.mailfrom=kapsi.fi;
	dkim=pass header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b="pBE/GgwY";
	arc=none smtp.remote-ip=91.232.154.24
Received: from mail.kapsi.fi (mail-auth.kapsi.fi [91.232.154.24])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73272606A321
	for <connman@lists.linux.dev>; Wed, 16 Dec 2026 11:00:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73272606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=fail (p=none dis=none) header.from=jolla.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kapsi.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kapsi.fi header.i=@kapsi.fi header.a=rsa-sha256 header.s=20161220 header.b=pBE/GgwY
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=kapsi.fi;
	s=20161220; h=Content-Transfer-Encoding:MIME-Version:Message-ID:Date:Subject:
	To:From:Sender:Reply-To:Cc:Content-Type:Content-ID:Content-Description:
	Resent-Date:Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:
	In-Reply-To:References:List-Id:List-Help:List-Unsubscribe:List-Subscribe:
	List-Post:List-Owner:List-Archive;
	bh=eAfjjdSJpINyuUmrXtzcoCkYAJ1DGIqVvm/owU63bb8=; b=pBE/GgwYEeFoBL8zkNDEtgYKkv
	OJmoaGVxwl+ymxBQ2S4uvgBgjiDsOTtgbDcuEd44vtJOXu+a3EuuUTFFmV8v6FbOEZwMEBS0xwCxO
	Ftxd/mBYrkg4/99DpoHfqQvjBpBL7LgEZvPpI/wTYZrLXN1sn7nvIAcVkpS3YRjpvPhC34+92HlrH
	AiEEtLFvnUBYrZgSjBwoBEiCDPp0A558fEwgh9lXofQpBQCPhvVZnFEBgW0pbKuRGSWKaZoCqq4Ia
	73hZ0Jczf3eJovf+qvy25lZBSpfOuXEXa5MlWo568vvXWehX/VoX2kwr4jF3hFK8gpzen/TYx8QfS
	ireyMIBA==;
Received: from [2a10:a5c0:37:6500:92b5:fdaa:cfcb:1d21] (helo=jl-x230.local)
	by mail.kapsi.fi with esmtpsa (Exim 4.98.2)
	(envelope-from <jussi.laakkonen@jolla.com>)
		id 1xdmjo-0000000BFTK-0FJZ
	for connman@lists.linux.dev;
	Wed, 16 Dec 2026 13:00:04 +0200
From: Jussi Laakkonen <jussi.laakkonen@jolla.com>
To: connman@lists.linux.dev
Subject: [PATCH 00/41] Multi-user support and systemd-logind plugin
Date: Wed, 16 Dec 2026 12:58:32 +0200
Message-ID: <20261216105953.1634433-1-jussi.laakkonen@jolla.com>
X-Mailer: git-send-email 2.47.3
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
X-Rspam-Score: -1.3 (-)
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
 Symbol: BAYES_HAM(-2.68)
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
 X-Symbol: BAYES_HAM(-2.68); Message probably ham, probability:  [98.60%]
 X-Symbol: RCVD_VIA_SMTP_AUTH(0.00); Authenticated hand-off was seen in Received headers
 X-Symbol: ARC_NA(0.00); ARC signature absent
 X-Symbol: ASN(0.00) [asn:202246, ipnet:2a10:a5c0::/36, country:FI]
 X-Symbol: RCVD_COUNT_ONE(0.00); Message has one Received header [1]
 X-Symbol: MIME_TRACE(0.00) [0:+]
 X-Symbol: RCPT_COUNT_ONE(0.00); One recipient [1]
 X-Symbol: KAPSI_OUTBOUND(0.00); Sent by a member with SMTP AUTH; the sending host is not judged
 X-Symbol: R_MISSING_CHARSET(0.50); Charset header is missing
 Message-ID: 20261216105953.1634433-1-jussi.laakkonen@jolla.com
 X-Milter-Del: X-Spam

This patch set adds multi-user support to ConnMan, allowing it to handle
network services and configuration separately for different users. The storage
implementation provides per-user storage directories and handles changing the
effective UID and GID when creating directories and saving files. StorageRoot
and UserStorage can be configured to define where the data is stored. The
storage permissions can also be configured. For now, the user storage contains
only WLAN services and VPN provider data, since both of these can contain
personal information (username and password), unless a VPN agent is used with
the VPNs.

When the active user changes, ConnMan unloads the WLAN services and VPN
providers belonging to the previous user, changes the storage context and loads
the services and configuration of the new user. Technologies are disabled
during the transition and their state is restored based on the new user's
configuration. This also ensures that services and their configuration,
including saved network credentials, are not exposed to the next user.

The user change process is coordinated between connmand and connman-vpnd
through D-Bus. Both daemons switch their user-specific storage and
configuration directories as part of the process. The VPN daemon also verifies
that user change requests originate from its trusted connmand peer. If the
user change does not succeed, both daemons revert to using the original
effective UID and GID they were started with, most commonly those of the root
user.

A ChangeUser D-Bus method is provided through the Storage interface to allow
external components to initiate user changes. Additionally, an optional
systemd-logind integration monitors session changes and automatically
switches to the active user. The login manager can be enabled at build time
with --enable-systemd and at runtime through the EnableLoginManager
configuration option.

The changes also include support for user-specific configuration loading,
technology state handling during user changes, configurable storage paths and
permissions, and unit tests for the storage and user change functionality.

This is an extensive change to the storage subsystem of ConnMan. The caching
and inotify related parts have been in Sailfish OS for over a decade, and
multi-user support with systemd-logind integration has been in production use
for 6 years. This patch set combines work from many contributors into a
comprehensive and contained set of changes. The main difference is that in
Sailfish OS the effective UID and GID are not changed when saving user-specific
data due to design decisions. In this patch set, that particular feature is
the newest addition and has not been field-tested.

These changes were tested on a recent Debian 13, logs of which are attached in
the pull request of my personal fork (see link below). To also demonstrate the
functionality and correctness of the changes, a unit test simulating the
interaction between the two daemons in various possible scenarios is included.

This set of patches requires the previously sent patch set titled "Change
inotify to single instance mode and add cb data" before applying:
https://lore.kernel.org/connman/20261017163501.480955-1-jussi.laakkonen@jolla.com/T/#t

These changes are also available at my connman_ng repository located at:
https://github.com/LaakkonenJussi/connman_ng/pull/7 - I will keep adding these
NLnet project works on top of next branch, and sync from upstream when there
are changes pulled in.

The work for making these patches available for ConnMan upstream has been
funded by NLnet foundation grant NGI0 Commons Fund:
https://nlnet.nl/commonsfund.

The NLnet project website is available at:
https://nlnet.nl/project/ConnMan/.


Boleslaw Tokarski (1):
  vpn: Limit user change requests to connman dbus

Hannu Mallat (2):
  storage: Add init and cleanup routines, cache service and provider
    info
  storage: Add inotify debug routines, don't ignore inotify reg failures

Jussi Laakkonen (37):
  vpn-settings: add storage root, state dir, fs perms and umask to
    settings
  vpn: Expose state dir func to plugins and fix storage dir return
  storage: Add multi-user storage and user changing functionality
  service: Implement service unload and load functionality for
    multi-user
  technology: Add pre and post setup functions for user change
  vpn-provider: Add functions to load and unload providers for
    multi-user
  vpn-settings: Implement user override for running a VPN
  vpn-settings: Make VPN plugin dir configurable
  vpn: Add support for setting user dirs via D-Bus
  main: Add support for setting user dirs via D-Bus
  doc: Document net.connman.Storage ChangeUser D-Bus API
  vpn: Use get_connections() as connmand finalize func.
  technology: Delay enabling if tech is rfkill enabled or busy.
  technology: Add a generic rfkill-agnostic state changed func.
  technology: Disable all techs regardless of the keyfile
  vpn-config: Return correct VPN dir in get_dir() and constify it.
  stats: Replace use of STORAGEDIR with connman_storage_dir_for()
  config: Use user storagedir in load/read
  notifier: Add storage uid changed notify functionality
  main: Add uid changed notifier use to storage callbacks.
  login manager: Implement login manager stub and config option
  systemd login: Implement systemd login manager
  config: Register to storage notifications for config inotify
  main: Add StorageRoot perms and default to 755.
  technology: Create settings file in user change post command
  vpn-provider: Report if saving of provider fails.
  build: Fix tools test after multiuser changes
  session-test: use DEFAULT_STORAGE_ROOT for the policy dir path
  main: Add support for UserStorage path configuration
  vpn-settings: Add support for UserStorage path configuration
  doc: Document Storage related conf options incl. permissions
  configure: Add --enable-systemd to enable systemd login manager
  build: Fix VPN plugin builds after multiuser changes
  unit: Add multi-user tests for storage with user changing simulation
  storage: Create user dir and save files with user perms in multiuser
  systemd: Add set uid/gid and dac override caps, drop ProtectHome
  unit: Add euid and egid to storage unit tests

Slava Monich (1):
  storage: Add use filesystem permissions read from config

 Makefile.am                    |   64 +-
 Makefile.plugins               |   11 +-
 configure.ac                   |   12 +
 doc/connman-vpn.conf.5.in      |   32 +
 doc/connman.conf.5.in          |   33 +
 doc/storage-api.txt            |   39 +
 include/dbus.h                 |    3 +
 include/notifier.h             |    1 +
 include/storage.h              |   12 +
 include/vpn-dbus.h             |    4 +
 plugins/neard.c                |    2 +-
 plugins/session_policy_local.c |    4 +-
 plugins/vpn.c                  |   11 +-
 plugins/wifi.c                 |   16 +-
 src/clock.c                    |    4 +-
 src/config.c                   |   41 +-
 src/connman.h                  |   75 +-
 src/connman.service.in         |    4 +-
 src/dhcpv6.c                   |    8 +-
 src/login_manager.c            |   59 +
 src/main.c                     |  149 +-
 src/notifier.c                 |   15 +
 src/service.c                  |  212 +-
 src/stats.c                    |   13 +-
 src/storage.c                  | 3132 +++++++++++++++--
 src/systemd_login.c            | 1145 ++++++
 src/technology.c               |  443 ++-
 src/timeserver.c               |    4 +-
 tools/session-test.c           |    4 +-
 unit/test-storage.c            | 5980 ++++++++++++++++++++++++++++++++
 unit/test-storage_helper.h     |   31 +
 vpn/connman-vpn.service.in     |    6 +-
 vpn/main.c                     |   57 +-
 vpn/plugins/vpnc.c             |    2 +-
 vpn/vpn-config.c               |   25 +-
 vpn/vpn-provider.c             |   99 +-
 vpn/vpn-provider.h             |    5 +-
 vpn/vpn-settings.c             |  225 +-
 vpn/vpn.h                      |   26 +-
 39 files changed, 11526 insertions(+), 482 deletions(-)
 create mode 100644 doc/storage-api.txt
 create mode 100644 src/login_manager.c
 create mode 100644 src/systemd_login.c
 create mode 100644 unit/test-storage.c
 create mode 100644 unit/test-storage_helper.h

-- 
2.47.3

