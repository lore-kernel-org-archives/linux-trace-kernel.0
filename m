Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796854951;
	b=dyT2CvlH7O96YuThA9Aqxyl9Ca9CFvGkEAdjwWIX36je4DUAS4nH2+dsLuYLsfY+YRUj
	 a1ZgsYaaBG51/lr9eeiu/LrYTehxPjU5ZdF2Eorvuwzu64a8G0CcqLCdGAxpfJiK3V4rB
	 xCBcrdv6RtQjtLuhydBAIMms8xaIRElJuSICNwKGiNG+DRdTANHpld0Bjb6k4a00zHCTR
	 0+7fD1KRyOHKmsLi5LFWFiWNE8e9NoIEJyFtLux14uk925Lmcl1H8PqSH1Y+Mk/GlrB9t
	 uuxT61Ayf6Pf2VVBgACpdsJ1zN1+660OBTiO9m76/vMIeKLUidtpIp+NI/gmJOjpNqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796854951;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=zf/Fs8gBBUZGeMf8AIiG3ZbNxLc9SVNkHgvhXbgRmCE=;
	b=JWFR6fVESOCA0h6Az7mfzbekZGd7cXgqVvn3LVL2ykSje9CNb6SL1b/nXuRtYWQ3y7zU
	 AXs61fMbxqBzz0eJufiRoL1z3o5P7BEbhBtigWPMJGLbGKyfOrCEk+lXJUgfIbc67mIeE
	 tNo3UYVDvirW7w/ZrXXw+I5V9O3v00d+5xRqTkdtKZuzDie224uOzi4h+FplaX8cO/tWn
	 wwyq0HmqSWblZr/F1ldn1OGLjUa6PbGtOMfGxa6lSUtQd0kshyYruVlatneGPmzXEsyx0
	 /dsTXC4IX+/xmVJ2vNwSdvpn6y15bpyNgKQ1jbYS/DMTNn4ILxeDljvxVXZ+dl2YU/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b="LMac/nUU";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wjnOO3MF;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 806A0606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 22:22:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 806A0606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=LMac/nUU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wjnOO3MF
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 96CFBEC035E
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:22:29 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-05.internal (MEProxy); Wed, 09 Dec 2026 17:22:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1796854949; x=1796941349; bh=zf/Fs8gBBUZGeMf8AIiG3
	ZbNxLc9SVNkHgvhXbgRmCE=; b=LMac/nUUHmwPCGBUGf1l0QMXethM4zXMR5x8D
	w8CQK3NiP8aAiZHCkex+uRxbL6iYlhEbitI1OZhi1Rs1JDO/1qv+TGAm9arktGw1
	cru54yKIcDR2Ng4teB3x100NUy+57bMNnT5iAhPeSyTJB/wOXtWVKY0+vvCz8rm7
	Tjq+bO3Eu1110Nfn22SX/E67n0arDdk94uV/CYLfs+nX7aDRYLIah/z9Zpug6fl1
	7Enxnw+81fwP7+8OXd1VqVsmGXuVo/uJrx+6BM9unrootwauC181FYrMBUSlbtpT
	SfMTb9gIbMeKF0fpFjpwanpztMHFpvTsqq3JFLd6WabomZpjw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796854949; x=1796941349; bh=zf/Fs8gBBUZGeMf8AIiG3ZbNxLc9SVNkHgv
	hXbgRmCE=; b=wjnOO3MFTD6rFlMgyA5LEi6UGGtISx4tBLtOJMW4cYUDjU+1+H5
	x9rMFPsFCLk4gcdUZ9Mjwach5Pwsi6sbepc44rs9R98fuup4Q8ryDX//xmwmwlaH
	jHTIEFtWsiBh1SoHTJLqYYu80TR8vIo6W9XCgcrgLv1nEbNtmRhMPE2MbamA+Ewt
	BrCRi/U3yqV1a5yql9h9z+41t9ff5BbbF14WyMGO7zBrVKpm7JKkNzQ24VHP0sYU
	ZLQlP6kO+0fny+ee7FOgs0BEGpzmt9KaYjm64+xqPGOa/4YEUJeOwJ+hl1uxu6mt
	TuHrcosphXjP28ulWrIN9+stOLCCBHyoSgQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796854949; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:loEsG2l5Oni+swUTrZeueAdaRjDGgfq01RRGaCGQJKSPv34
	GWCIxfjcFbASNW6fnqsKKrJTMbFceUO0Js0eVb1zR8FxS5WtZqs48KjzFWeFmxT6
	ifEAmecDaN7UAPMkmzqnSA3S8jmM9fMTqw7/5O2MDiCh3B0vgZP0wQv2Bqfy4JOQ
	kr4+tszIFfhvBCULnT2MhESfj9dgA4nJF6oXUpWMzH+SyhPNAcmG4pg+l4HCqSTT
	X9JZh/Xd0TIpp+UblPTJQOhMsX6UPWzyi8h4A/CGJc4mFD8zK+nlcVLbAENB9ahg
	KSr3k3yEgGledNNDOjn2fZON1BrkMCJOTtco3mA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:qaxC1N/atr3xEScXqLL3FIpHKOhe3wtSHPo2l90VP/g=:UlBBeY8xbbUyL8OqYbeXeLKoOq5ujBy2lCPy+RFlnq0=;
X-ME-Sender: <xms:pNQZa_w_eQJR77vzONc9-im0fZW_KY7bH5p2Btg_x5Vuy9xok__g4Q>
    <xme:pNQZa8c0q6lHnd08OZJlUku2-er7Ec1JaHoSDSwFTsN-qo6IJ7M7KbeLrj1lkkW2E
    tSdkWmEE4j8xPAX1-zUJxatjyYxWPMoYPVAjFC4_0SU1e8O7jaacg>
X-ME-Received: <xmr:pNQZa6NAfCmNzNCch7n8id1Xwm0RTBAeQClCOQLqwVw3rSHmxsjK4siap42I>
X-ME-Proxy-Cause: dmFkZTGVTEE27+3XSwATsoNaH+kiQyGZI5UBY/6qkG8h4+SReND35FFlxHLGhAj6XcdfS9
    kQRU5+vQtOr8bGi5fizOBR2r+rwFR3VvETYqF1AmWlWHGvaMrg70BU77t9fjq+UmBMNRsm
    TTe9iVcNGh2cktfm5xPi9igOBfNtY5TC4kz8xMlG7loXevk5N7719oUFUA1KUOqFW5kirC
    023d8q/0GQSQ/FHYhJI8tkqEIXdErbIcTDH4aTPIT+qOC2RLeEy1pU2ZXODDtylFQTZRm8
    ZizoMKGXxJhS8LZ9APdLAHvQQzmzI1c05o1sp49DCYRugKI8yadiZWvg10eEJudmlB98pz
    37N0X8TvzaSnk7gsXYhdX3x3RjdpY5AW0tvruC79rl4Y9/mDw6OTSRvXMWHz9R5p9NpRsy
    Jw2ElVCTjPE1TZddDv2hk3uv//C0hPuaEB0/aa0t5D0qdAZ5GboKWCqwHGVJi1QxwrFgCW
    tHZEzqIKG1Q9nGrehmpptbEdDnT8w2KgBlcIkMiS9u29eQauhAUMGIjFcC9kT+NTh7Q2H+
    oTY+7+H2EETsVU1U/Bwv+ZY+fZia6WiN+8crLWrNwaQ9sE5lQGcdaB5sFLDzYTtdSLM1P9
    U+FjhH6LIMhorC7t+eql4FRxL9NunG3ygUec3uvjKcfIrs5kC88ocaizxnjA
X-ME-Proxy: <xmx:pNQZa_tHAb9bCQQXJ2QUNBEqOArtNrIvt8C4CZgVApOnJxclmdxiEA>
    <xmx:pNQZazAIT7LKIxZ82cv0yGy8jescSpy-ry7U7NMydUmrkKQ7ZymHyQ>
    <xmx:pNQZa2ZxX6AnEQ_gZtuH_DCIItFToPuMfR9rFS-jrQU69BslqkZVjA>
    <xmx:pNQZa-WhGRQ-sZ1k826dR_BoFJYruVDbNxGOoIyvtPSca4NjWKByRA>
    <xmx:pdQZaxH9-de6ifWAfPmcJDXlYvv7_lCF6JWfqTDQ9gpMESRj1MahzM7m>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 17:22:27 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Tingmao Wang <m@maowtm.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	linux-security-module@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] landlock: Add "flags" to landlock_add_rule_{path_beneath,net_port} trace entry
Date: Wed,  9 Dec 2026 22:21:57 +0000
Message-ID: <20261209222158.105039-1-m@maowtm.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Currently, when landlock_add_rule() is used to add quiet rules, we get a
trace that has an access_rights field consisting of only unhandled
accesses:

root@7-4-0-rc5 ~# echo 1 > /sys/kernel/tracing/events/landlock/enable
root@7-4-0-rc5 ~# cat /sys/kernel/tracing/trace_pipe &
root@7-4-0-rc5 ~# LL_FS_RO=/usr LL_FS_RW= LL_TCP_CONNECT= LL_QUIET_ACCESS=write:tcp_connect LL_FS_QUIET=/tmp LL_NET_QUIET=443 /sandboxer true
.. : landlock_create_ruleset: ruleset=1cc2e2927.0 handled_fs=execute|write_file|read_file|read_dir|remove_dir|remove_file|make_char|make_dir|make_reg|make_sock|make_fifo|make_block|make_sym|refer|truncate|ioctl_dev|resolve_unix handled_net=connect_tcp scoped= handled_permissions=
.. : landlock_add_rule_path_beneath: ruleset=1cc2e2927.1 access_rights=execute|read_file|read_dir dev=0:21 ino=843 path=/usr
.. : landlock_add_rule_path_beneath: ruleset=1cc2e2927.2 access_rights= dev=0:24 ino=1 path=/tmp
                                                         ^^^^^^^^^^^^^^
.. : landlock_add_rule_net_port: ruleset=1cc2e2927.3 access_rights=bind_tcp|bind_udp|connect_send_udp port=443
                                                                   ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^

Note that these are not handled, so while this looks like it's trying to
grant these access bits to port 443, it's actually not granting anything
and just adding the quiet flag.

Currently, because the only way an effectively empty access_rights in an
add_rule() call can happen is because of the use of the quiet flag, it can be
inferred that this request is done with LANDLOCK_ADD_RULE_QUIET.  However,
this is implicit and future flags could make this assumption no longer
reliable.

This patch adds a "flags" field to landlock_add_rule_path_beneath and
..._net_port, so that it's like below:

.. : landlock_create_ruleset: ruleset=159229136.0 handled_fs=execute|write_file|read_file|read_dir|remove_dir|remove_file|make_char|make_dir|make_reg|make_sock|make_fifo|make_block|make_sym|refer|truncate|ioctl_dev|resolve_unix handled_net=connect_tcp scoped= handled_permissions=
.. : landlock_add_rule_path_beneath: ruleset=159229136.1 access_rights=execute|read_file|read_dir dev=0:21 ino=843 flags= path=/usr
.. : landlock_add_rule_path_beneath: ruleset=159229136.2 access_rights= dev=0:24 ino=1 flags=quiet path=/tmp
.. : landlock_add_rule_net_port: ruleset=159229136.3 access_rights=bind_tcp|bind_udp|connect_send_udp port=443 flags=quiet

For landlock_add_rule_net_port, the flags field is added before the port
field in TP_STRUCT__entry to avoid holes.

For the selftests, add _VERSION variants of REGEX_ADD_RULE_PATH_BENEATH and
..._NET_PORT that will assert the ruleset version being traced too, like
the existing REGEX_ADD_RULE_{CAPABILITY,NAMESPACE}_VERSION.

Signed-off-by: Tingmao Wang <m@maowtm.org>
---

Actually, I'm not sure that having the access_rights in traces be the
absolute rights (i.e. including unhandled accesses) is the best approach in
the first place, would you consider changing this?

In fact, I think given that we're initializing all the unhandled access
bits to 0 in landlock_init_layer_masks(), it shouldn't matter even if the
unhandled access bits are 0 in the rules, since they won't be clearing
anything in the first place.

This would be a useful change to simplify LANDLOCK_ADD_RULE_INTERSECT, let
me know what you think.

 include/trace/events/landlock.h               | 16 +++-
 tools/testing/selftests/landlock/trace.h      | 34 ++++---
 .../selftests/landlock/trace_fs_test.c        | 89 ++++++++++++++++---
 tools/testing/selftests/landlock/trace_test.c | 35 ++++++--
 4 files changed, 138 insertions(+), 36 deletions(-)

diff --git a/include/trace/events/landlock.h b/include/trace/events/landlock.h
index 09e90e4a9cd7..5892fa384264 100644
--- a/include/trace/events/landlock.h
+++ b/include/trace/events/landlock.h
@@ -201,6 +201,9 @@ static inline const char *__trace_landlock_print_layers(
 #define _LANDLOCK_FS_BLOCKER_TYPE_NAMES \
 	{ LANDLOCK_REQUEST_FS_CHANGE_TOPOLOGY, "change_topology" }
 
+#define _LANDLOCK_ADD_RULE_FLAG_NAMES \
+	{ LANDLOCK_ADD_RULE_QUIET, "quiet" }
+
 /**
  * DOC: Landlock trace events
  *
@@ -438,6 +441,7 @@ TRACE_EVENT(landlock_add_rule_path_beneath,
 		__field(	access_mask_t,	access_rights	)
 		__field(	dev_t,		dev		)
 		__field(	ino_t,		ino		)
+		__field(	u32,		flags		)
 		__string(	pathname,	pathname	)
 	),
 
@@ -452,13 +456,15 @@ TRACE_EVENT(landlock_add_rule_path_beneath,
 		 * but it will be the same used by audit.
 		 */
 		__entry->ino		= d_backing_inode(path->dentry)->i_ino;
+		__entry->flags		= flags;
 		__assign_str(pathname);
 	),
 
-	TP_printk("ruleset=%llx.%llu access_rights=%s dev=%u:%u ino=%lu path=%s",
+	TP_printk("ruleset=%llx.%llu access_rights=%s dev=%u:%u ino=%lu flags=%s path=%s",
 		__entry->ruleset_id, __entry->ruleset_version,
 		__print_flags(__entry->access_rights, "|", _LANDLOCK_ACCESS_FS_NAMES),
 		MAJOR(__entry->dev), MINOR(__entry->dev), __entry->ino,
+		__print_flags(__entry->flags, "|", _LANDLOCK_ADD_RULE_FLAG_NAMES),
 		__trace_print_untrusted_str(p, __get_str(pathname),
 					    __get_dynamic_array_len(pathname) - 1))
 );
@@ -490,6 +496,7 @@ TRACE_EVENT(landlock_add_rule_net_port,
 		__field(	u64,		ruleset_id	)
 		__field(	u64,		ruleset_version	)
 		__field(	access_mask_t,	access_rights	)
+		__field(	u32,		flags		)
 		__field(	u64,		port		)
 	),
 
@@ -498,13 +505,15 @@ TRACE_EVENT(landlock_add_rule_net_port,
 		__entry->ruleset_id	= ruleset->id;
 		__entry->ruleset_version = ruleset->version;
 		__entry->access_rights	= access_rights;
+		__entry->flags		= flags;
 		__entry->port		= port;
 	),
 
-	TP_printk("ruleset=%llx.%llu access_rights=%s port=%llu",
+	TP_printk("ruleset=%llx.%llu access_rights=%s port=%llu flags=%s",
 		__entry->ruleset_id, __entry->ruleset_version,
 		__print_flags(__entry->access_rights, "|", _LANDLOCK_ACCESS_NET_NAMES),
-		__entry->port)
+		__entry->port,
+		__print_flags(__entry->flags, "|", _LANDLOCK_ADD_RULE_FLAG_NAMES))
 );
 
 /**
@@ -1268,6 +1277,7 @@ TRACE_EVENT(landlock_deny_scope_abstract_unix_socket,
 					    __get_dynamic_array_len(sun_path) - 1))
 );
 
+#undef _LANDLOCK_ADD_RULE_FLAG_NAMES
 #undef _LANDLOCK_FS_BLOCKER_TYPE_NAMES
 #undef _LANDLOCK_NAME_ENTRY
 
diff --git a/tools/testing/selftests/landlock/trace.h b/tools/testing/selftests/landlock/trace.h
index e67f239a8507..0e2ec2eb36d6 100644
--- a/tools/testing/selftests/landlock/trace.h
+++ b/tools/testing/selftests/landlock/trace.h
@@ -87,21 +87,29 @@
  */
 #define KWORKER_TASK "kworker/[0-9]\\+:[0-9]\\+"
 
-#define REGEX_ADD_RULE_PATH_BENEATH(task)  \
-	TRACE_PREFIX(task)                 \
-	"landlock_add_rule_path_beneath: " \
-	"ruleset=[0-9a-f]\\+\\.[0-9]\\+ "  \
-	"access_rights=[a-z_|]* "          \
-	"dev=[0-9]\\+:[0-9]\\+ "           \
-	"ino=[0-9]\\+ "                    \
+#define REGEX_ADD_RULE_PATH_BENEATH_VERSION(task, version) \
+	TRACE_PREFIX(task)                                 \
+	"landlock_add_rule_path_beneath: "                 \
+	"ruleset=[0-9a-f]\\+\\." version " "               \
+	"access_rights=[a-z_|]* "                          \
+	"dev=[0-9]\\+:[0-9]\\+ "                           \
+	"ino=[0-9]\\+ "                                    \
+	"flags=[a-z_|]* "                                  \
 	"path=[^ ]\\+$"
 
-#define REGEX_ADD_RULE_NET_PORT(task)     \
-	TRACE_PREFIX(task)                \
-	"landlock_add_rule_net_port: "    \
-	"ruleset=[0-9a-f]\\+\\.[0-9]\\+ " \
-	"access_rights=[a-z_|]* "         \
-	"port=[0-9]\\+$"
+#define REGEX_ADD_RULE_PATH_BENEATH(task) \
+	REGEX_ADD_RULE_PATH_BENEATH_VERSION(task, "[0-9]\\+")
+
+#define REGEX_ADD_RULE_NET_PORT_VERSION(task, version) \
+	TRACE_PREFIX(task)                             \
+	"landlock_add_rule_net_port: "                 \
+	"ruleset=[0-9a-f]\\+\\." version " "           \
+	"access_rights=[a-z_|]* "                      \
+	"port=[0-9]\\+ "                               \
+	"flags=[a-z_|]*$"
+
+#define REGEX_ADD_RULE_NET_PORT(task) \
+	REGEX_ADD_RULE_NET_PORT_VERSION(task, "[0-9]\\+")
 
 #define REGEX_ADD_RULE_NAMESPACE_VERSION(task, version) \
 	TRACE_PREFIX(task)                              \
diff --git a/tools/testing/selftests/landlock/trace_fs_test.c b/tools/testing/selftests/landlock/trace_fs_test.c
index 64014ade3a0e..4a521f25e4a7 100644
--- a/tools/testing/selftests/landlock/trace_fs_test.c
+++ b/tools/testing/selftests/landlock/trace_fs_test.c
@@ -198,8 +198,10 @@ TEST_F(trace_fs, add_rule_path_beneath)
 	struct landlock_path_beneath_attr path_beneath = {
 		.allowed_access = LANDLOCK_ACCESS_FS_READ_FILE,
 	};
-	char *buf, field_buf[64];
+	char *buf, field_buf[256];
 	int ruleset_fd, count;
+	const char *version_1 =
+		REGEX_ADD_RULE_PATH_BENEATH_VERSION(TRACE_TASK, "1");
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
@@ -216,8 +218,7 @@ TEST_F(trace_fs, add_rule_path_beneath)
 	buf = tracefs_read_buf();
 	ASSERT_NE(NULL, buf);
 
-	count = tracefs_count_matches(buf,
-				      REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK));
+	count = tracefs_count_matches(buf, version_1);
 	EXPECT_EQ(1, count)
 	{
 		TH_LOG("Expected 1 add_rule_path_beneath event, got %d\n%s",
@@ -225,21 +226,85 @@ TEST_F(trace_fs, add_rule_path_beneath)
 	}
 
 	/* Ruleset ID should be non-zero. */
-	ASSERT_EQ(0, tracefs_extract_field(
-			     buf, REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK),
-			     "ruleset", field_buf, sizeof(field_buf)));
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
+					   sizeof(field_buf)));
 	EXPECT_STRNE("0", field_buf);
 
 	/* Access rights should be non-zero. */
-	ASSERT_EQ(0, tracefs_extract_field(
-			     buf, REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK),
-			     "access_rights", field_buf, sizeof(field_buf)));
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "access_rights",
+					   field_buf, sizeof(field_buf)));
 	EXPECT_STRNE("", field_buf);
 
+	/* No flags were passed. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STREQ("", field_buf);
+
 	/* Path should be /usr. */
-	ASSERT_EQ(0, tracefs_extract_field(
-			     buf, REGEX_ADD_RULE_PATH_BENEATH(TRACE_TASK),
-			     "path", field_buf, sizeof(field_buf)));
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "path", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STREQ("/usr", field_buf);
+
+	free(buf);
+}
+
+TEST_F(trace_fs, add_rule_path_beneath_flags)
+{
+	const struct landlock_ruleset_attr ruleset_attr = {
+		.handled_access_fs = LANDLOCK_ACCESS_FS_READ_FILE |
+				     LANDLOCK_ACCESS_FS_WRITE_FILE,
+		.quiet_access_fs = LANDLOCK_ACCESS_FS_WRITE_FILE,
+	};
+	struct landlock_path_beneath_attr path_beneath = {
+		.allowed_access = LANDLOCK_ACCESS_FS_READ_FILE,
+	};
+	char *buf, field_buf[256];
+	int ruleset_fd, count;
+	const char *version_1 =
+		REGEX_ADD_RULE_PATH_BENEATH_VERSION(TRACE_TASK, "1");
+
+	ruleset_fd =
+		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
+	ASSERT_LE(0, ruleset_fd);
+
+	path_beneath.parent_fd = open("/usr", O_PATH | O_DIRECTORY | O_CLOEXEC);
+	ASSERT_LE(0, path_beneath.parent_fd);
+
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_PATH_BENEATH,
+				       &path_beneath, LANDLOCK_ADD_RULE_QUIET));
+	ASSERT_EQ(0, close(path_beneath.parent_fd));
+	ASSERT_EQ(0, close(ruleset_fd));
+
+	buf = tracefs_read_buf();
+	ASSERT_NE(NULL, buf);
+
+	count = tracefs_count_matches(buf, version_1);
+	ASSERT_EQ(1, count)
+	{
+		TH_LOG("Expected 1 add_rule_path_beneath event, got %d\n%s",
+		       count, buf);
+	}
+
+	/* Ruleset ID should be non-zero. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STRNE("0", field_buf);
+
+	/* Access rights should contain READ_FILE. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "access_rights",
+					   field_buf, sizeof(field_buf)));
+	EXPECT_NE(NULL, strstr(field_buf, "read_file"));
+	/* And it should not contain the quieted WRITE_FILE. */
+	EXPECT_EQ(NULL, strstr(field_buf, "write_file"));
+
+	/* Flags should contain quiet. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STREQ("quiet", field_buf);
+
+	/* Path should be /usr. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "path", field_buf,
+					   sizeof(field_buf)));
 	EXPECT_STREQ("/usr", field_buf);
 
 	free(buf);
diff --git a/tools/testing/selftests/landlock/trace_test.c b/tools/testing/selftests/landlock/trace_test.c
index 1795d41b779f..2ad4c457fca4 100644
--- a/tools/testing/selftests/landlock/trace_test.c
+++ b/tools/testing/selftests/landlock/trace_test.c
@@ -922,6 +922,7 @@ TEST_F(trace, add_rule_net_port_fields)
 {
 	struct landlock_ruleset_attr ruleset_attr = {
 		.handled_access_net = LANDLOCK_ACCESS_NET_BIND_TCP,
+		.quiet_access_net = LANDLOCK_ACCESS_NET_BIND_TCP,
 	};
 	struct landlock_net_port_attr net_port = {
 		.allowed_access = LANDLOCK_ACCESS_NET_BIND_TCP,
@@ -930,6 +931,10 @@ TEST_F(trace, add_rule_net_port_fields)
 	int ruleset_fd;
 	char *buf;
 	char field[64];
+	const char *version_1 =
+		REGEX_ADD_RULE_NET_PORT_VERSION(TRACE_TASK, "1");
+	const char *version_2 =
+		REGEX_ADD_RULE_NET_PORT_VERSION(TRACE_TASK, "2");
 
 	ruleset_fd =
 		landlock_create_ruleset(&ruleset_attr, sizeof(ruleset_attr), 0);
@@ -937,17 +942,20 @@ TEST_F(trace, add_rule_net_port_fields)
 
 	ASSERT_EQ(0, tracefs_clear_buf());
 
+	/* Do one add without quiet, then one with quiet, to test both traces. */
 	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
 				       &net_port, 0));
+	ASSERT_EQ(0, landlock_add_rule(ruleset_fd, LANDLOCK_RULE_NET_PORT,
+				       &net_port, LANDLOCK_ADD_RULE_QUIET));
 	close(ruleset_fd);
 
 	buf = tracefs_read_buf();
 	ASSERT_NE(NULL, buf);
 
-	EXPECT_EQ(1, tracefs_count_matches(buf,
+	EXPECT_EQ(2, tracefs_count_matches(buf,
 					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK)))
 	{
-		TH_LOG("Expected 1 add_rule_net_port event\n%s", buf);
+		TH_LOG("Expected 2 add_rule_net_port events\n%s", buf);
 	}
 
 	/*
@@ -955,9 +963,8 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * (landlock_net_port_attr.port).  On little-endian, htons(8080) is
 	 * 36895, so this comparison catches byte-order bugs.
 	 */
-	ASSERT_EQ(0, tracefs_extract_field(buf,
-					   REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
-					   "port", field, sizeof(field)));
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "port", field,
+					   sizeof(field)));
 	EXPECT_STREQ("8080", field);
 	/*
 	 * The allowed mask is the absolute value after transformation: the
@@ -965,11 +972,23 @@ TEST_F(trace, add_rule_net_port_fields)
 	 * net access bits are unhandled because the ruleset only handles
 	 * BIND_TCP).
 	 */
-	ASSERT_EQ(0, tracefs_extract_field(
-			     buf, REGEX_ADD_RULE_NET_PORT(TRACE_TASK),
-			     "access_rights", field, sizeof(field)));
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "access_rights",
+					   field, sizeof(field)));
+	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);
+	/* No flags. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("", field);
+
+	/* Second add has correct access rights and quiet flag. */
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_2, "access_rights",
+					   field, sizeof(field)));
 	EXPECT_STREQ("bind_tcp|connect_tcp|bind_udp|connect_send_udp", field);
 
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_2, "flags", field,
+					   sizeof(field)));
+	EXPECT_STREQ("quiet", field);
+
 	free(buf);
 }
 

base-commit: 9a4cba6130875374ce702a6f14f8e1c59a54df8e
-- 
2.56.1
