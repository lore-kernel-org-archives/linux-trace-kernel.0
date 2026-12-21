Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797864639;
	b=Bvt9F2RsbxVUZXwIF+n1Uq1qUldgVAfxx6bIYAtUB6wpVFck8i1ywKJR1rIx+tWVolB3
	 Y+TsP4K/Q3S6Z8zcSNgbmdK1UENbT8Kqi8skCLNuv2D4PEKpO9H8xhamp6KKs/nLczTEP
	 E90c6vDNyH8iVZ7IqMtqpivr91m7kyCB1ZOiVbg+rzAQtc/8HYgl7Us0NhDeptAJshVTq
	 /4r08oZGNZocK70XSr80AnKFB0NhmuvT+N/M5Bjb9ZoCfqc3D46TkGjMa8JU5P0apnbem
	 TElj+DldRhPsh2AwC85KMi0yE0nriPqG2eNP4+ecbJFtEvLRiArdjnasPZ+Xhabz/mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797864639;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=v0viH3QuGpkCN+cxhqEtTj9qicq0OlQZKiVtmr7FL5k=;
	b=rxz9hu6S7ZwDFmhOURr7NKr5Q7T0i3Ktq4TvhSrOzGxJzX5Wl7IJo701d/MzwjCzLIIx
	 z76f3zGvHPV68vvMaTjteYQep6B4UwEEifi/zjSPokkXsc62cPUv4mQIqnUYNH3lVe1rn
	 7pAMjhJlwOdrYssS/jiVpWjnAfuLaguv/9pzZtI53GR273C2x319RdV0dufNoVChEH8t4
	 BJyxQEOfH0SUM/sd7SFgaNK2ikWP6WyauSme4YemYxm3WMC40nq5iOwsO7HBIG+Ra1VwA
	 wyLkcQdR//zob9O6N1tMmlRVvM5oB2MfsbVLgCgMLm0BBGMmRwnWLOhi2KbJB4PULjQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=maowtm.org;
	spf=pass smtp.mailfrom=maowtm.org;
	dkim=pass header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=TkhVlcv9;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="oJ5Z4Y5/";
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69724606A334
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 14:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69724606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=maowtm.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=maowtm.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=maowtm.org header.i=@maowtm.org header.a=rsa-sha256 header.s=fm1 header.b=TkhVlcv9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oJ5Z4Y5/
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfout.phl.internal (Postfix) with ESMTP id AC985EC022D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 21 Dec 2026 09:50:37 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 21 Dec 2026 09:50:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=maowtm.org; h=cc
	:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to; s=fm1; t=1797864637; x=1797951037; bh=v0viH3QuGpkCN+cxhqEtT
	j9qicq0OlQZKiVtmr7FL5k=; b=TkhVlcv9VznYlQGzmkG6YszE4YaVQii564Ln4
	CF6ru2lgZNFsty0Qrq2mRDpsAHLqMqpd8eyO0Ojn/52yT4uIrclxD/OFpoMrOt0X
	to8Kn3BGlRsBWJaAa38BI/Qeu+c8W9rtT/GXBqgeeUshdsqvnlAGtCMtx5tbniW0
	3G/RQ4pUJHtr+VX1HwBLDDf8PBODGUfNA/oadBUStplO+TMmiZgwx7uFnvlNsj7z
	5313fC/brBpGBztKA33ZS9lmSEfLo9YzxLF77tuLbrQRkb9X2nyM3taizRPeg/Ub
	dxV46JYIcjyaBmIRRTw2J4fooMqy8zU4nEMX7rh9yjDH/SUOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797864637; x=1797951037; bh=v0viH3QuGpkCN+cxhqEtTj9qicq0OlQZKiV
	tmr7FL5k=; b=oJ5Z4Y5/Z16lZSa4ZXQANV0HMnU6gdPV2ZaBfPo3LJOmu7WldfU
	+xKwyg1xp0hHI/F5tyBdO1vDELT4/2R3yKa715SoLOxzGoHaT+LOSzLpb+6Qk1mN
	JPBdMhSUdAxQjB/FpdFSHMSzFvONlgmRUdfLhTEa4Vb4nzXAyESI587/gDMW3nrv
	ajRYQGxsvrsgnGOw/CKOy8n/vdtQed8HyW8pyGoVILorb30uV5Y3gz1p1AHJLD5q
	51WIFmvJI1+nYue5Utk1QSUdlwR9UiXeLSoWmRNJgDhOUSGjAR6qlNg6ClJpnJry
	H0bWM3uRjeOdxD4pmwU4QVCWfSecNbdKjeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=maowtm.org a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797864637; d=maowtm.org;
	mf=PG1AbWFvd3RtLm9yZz4=;
	rt=PGxpbnV4LXRyYWNlLWtlcm5lbEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Vy7jVVnuvmmADH0aGDryBcJYVngbRtyiDkWoK2C9ZMxeWEy
	SDJLG3PxuKWzTdukOpRYF+C9Xo/Di8CzIukGT5ig0y0+wk6xZmiTUz2aNPnWBCyT
	klkdriDbi1tvNynjCc7D3lgNfijhVkvxa6M5m+tkuKdCuQcn3SrEAI0LaTADy5xK
	y7KcFbpfb0yOV4eJH7M7v1584hiS01uVGorWSaBXmfqu2bIXLf7k/639R/4mB/BN
	pRuEaolqDv4ba9T//BfDCUbj8R8ULCn6ejwyZApr1Fl5eG5MSnDXanBaMokC2wvb
	qP/eUEHzoP4NUF9BWl1JRad2loxajLA/BeCbH3g==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:vVG+IcLUq8NkKogQ+Wb5nrchREV+CYWs5OQLDdeEhbw=:wyKbY/BkxCAH03JCiRgWzO82CffLLiDtUTjyA7Oc0do=;
X-ME-Sender: <xms:vTwpazjBLaGA2oFKnJgaIb4O5uSiFqpaKu_Ow0E89WYI0Ws1SVdh9Q>
    <xme:vTwpa6CynOBOfrBdL-7uUV-WsQnI-PqL9lskSr51f1tD2STK_r9n1CRsajz4zAYjm
    BSFzBHzvZ1latOtKwpPUXWqYzdouwx8bFXxME5C0uRg9g2VEo2_aC10>
X-ME-Received: <xmr:vTwpa5tc8v5Hib1Hs0BimRB_G-qgMy3GuYADYu3e3iTWhucKiv41F8vVb6TY6SipXQd_1nV7f8Srw3B7cB8c42va>
X-ME-Proxy-Cause: dmFkZTF94dGF6HjkoUD5lG0rhPKVbG+T9+dDW20GDDYeiM6tc7LXzMy7d7S0jgaMMX/neJ
    Qkqah4xn5LJJA6ymlTmfxiEBND1oFxOnoSIikR89nAksJu9SECDk0Za9RjEYGk0zqkQnt4
    InWP3FxRPXdT9WHIl23prEaZt6iVVI2NBYc9haNq6DNCOnAhmqmpOYUAj8ytVFf42c6Xia
    LQENYAKubb8MyhzAWTklsck0uwbwSVvzCg/qATw86xpnXTpkpDmNbZv69U6u7bzzZodZ2j
    P04GprnsRBdSkc5HOKy/Hc2WKPHk+a7lZuJprfDH9eb0Ygc39LdaKsAe6YKOR2Whgcwkdz
    BJENgC8ZghUH1NcThgQICX5+VscK8WO9mn7J8IaJ7IgelIZhWB3IoQyTYJ2/beN4hwwCpd
    t+ITOEq6tWhlzfqEtDT/QGJqzGpY8G5PCj3Ok0tSSgocGbEw15KPhThVnKH/N3wFuopqDQ
    ALawXmLwBztGYBHOZ7cL+DLHp8HydVqbgu787mjW6QAu+fr6r3TBBUGiyW7UgHoSa4t53B
    pqBJq2XRAT4HYUJJzBsEMcghpSQTNiiIYzS5qV+ScY5ZpGyVrNN0aChEE8Lq2bI/bl6Cqo
    tThOoQLhGE+eBSTyfeHzlW9uTvdhV5GJTyNU1dPAQiWuBjsXD5NFmTF7aYYA
X-ME-Proxy: <xmx:vTwpa-etAPYdhG9wyTWn38VXVx1MZoiIyA1aBj35WPu5EVHe6Pw_ow>
    <xmx:vTwpa-_lPoBIvAx1_5O44GDJzqq_GbNjA3fuPAxnhyaKIn8II4fbBg>
    <xmx:vTwpaxSBZIrpe9Xi6E7AzOKqoFlRmLFLBItzpFX0sgMV-uZ1aMezVA>
    <xmx:vTwpa3rCUBbrZRXTuU_tsFKb34ATYCim8_dmkcVZwCwX6Twp30y7uw>
    <xmx:vTwpa3b7GkT0LRTcpuj4RqtKPlO2MGdM5zEvDiWPoQrVfjB-FAdjjmWw>
Feedback-ID: i580e4893:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 09:50:35 -0500 (EST)
From: Tingmao Wang <m@maowtm.org>
To: =?UTF-8?q?Micka=C3=ABl=20Sala=C3=BCn?= <mic@digikod.net>
Cc: Tingmao Wang <m@maowtm.org>,
	=?UTF-8?q?G=C3=BCnther=20Noack?= <gnoack3000@gmail.com>,
	linux-security-module@vger.kernel.org,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2] landlock: Add "flags" to landlock_add_rule_{path_beneath,net_port} trace entry
Date: Mon, 21 Dec 2026 14:47:10 +0000
Message-ID: <20261221144714.842853-1-m@maowtm.org>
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
 .../selftests/landlock/trace_fs_test.c        | 91 ++++++++++++++++---
 tools/testing/selftests/landlock/trace_test.c | 35 +++++--
 4 files changed, 139 insertions(+), 37 deletions(-)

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
index 64014ade3a0e..e4e9f76ef47b 100644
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
-	EXPECT_STRNE("0", field_buf);
+	ASSERT_EQ(0, tracefs_extract_field(buf, version_1, "ruleset", field_buf,
+					   sizeof(field_buf)));
+	EXPECT_STRNE("0.1", field_buf);
 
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
+	EXPECT_STRNE("0.1", field_buf);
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
 

base-commit: 72f1b2f6248c1dad29624e0eee904310fce09adf
-- 
2.56.1
