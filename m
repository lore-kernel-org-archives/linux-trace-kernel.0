Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797359657;
	b=k9GKxmliQS3tfjyvk7qyWnElkOPEzZXNJ5LcQiYZDMFe4NXDLl5ZOKuFCBfdeB7rEcyj
	 C23uMbPsysmigcdFLb9oTknfFl+Jg0LmIQ2Jq4Wkva6h1Z1X29NO2EjEMF1DYJBFJiqCf
	 jx2C0fr4iNLRQa//u5lkq9xXVjLvER5PYJOkFaQ1ZAhy9L4D/5QTOr48+gGF2tm7p3sQl
	 dUtHWdJvnHPcPXuoXXtoEOt5ZWez4BU43LvQOQkaRwEa88Y8ztwcSnfBDdwNhymC+v6sD
	 gzdWwEs027yq7MDF1MDMNvVbFEpbviLSo6FojWru1KJ0IUHFRt5TGwgOXZgk68uWIKA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359657;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rzsY09Z8oMg3AHrtaDgPpat5ETIg8JsVUNjtqeuYwCg=;
	b=OD3ctnXnRhVPW+z1Kk0EmY72d05oYqTl38vKt+7kQqSVZmfvs0CUb6aZtiya0kYK71yg
	 ypm/PslpvMP3kFC0okomQrcD0+FjLSFi/QWx/g3r/4kPL0tVUKafMA8V//da1/lm2AZY9
	 TH1VHu24F4HW3ILbRghvLv6OtL1L2yFIPt7D/kyC4NxeoNl5gTPes0fBktcGpWamiR+3P
	 iV1VEv4vc9WZnmafBWwwX1PkDtt894ox8bhujGYDemaKQZNWSjV3C19VYhbRQFywWEoQa
	 0KZZbHPFkip2FWuL2CUXUoKgXUepv8L+XvDONfogmACtrejGuPNCLbntlt8PRM40mTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emuqxNy3;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2C0E606A698;
	Tue, 15 Dec 2026 18:34:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=emuqxNy3
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797359656;
	b=xxcCGGx+Pqjy1N3oM+tjJEaYUO37Uxa2GKd/Z0gz4o3ccR+OU9KGuWytXUEZaytrd0bK
	 kcWT/6AEY31UW/zooab5o4Yhyrarx/Ec/zK5AIg4VEe0Fmh2HPNrvCiNK6wqW5qjqy6Ix
	 wANTNDU/dESNR8r/xY/2aEEpm0KwTIy2kNlkTMDJlJk8u134wNb0GSOV5pS44aWw40QIN
	 VmhjxA4AlOSvPqMMLejhBEJtC3IKKRFUWrgkXRdVDdQxUB3MPah9pOK7oUDZyAWaGRr+2
	 2S5fAceiQpcObah5qwrdpTlYzHb6XETrLp22Wryl0acoUuHAsI77KltMjP1L+Beqepg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797359656;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rzsY09Z8oMg3AHrtaDgPpat5ETIg8JsVUNjtqeuYwCg=;
	b=PwaeDme9Gav7/J1OGEk1phQNeljRXMB5kc0tBV+Fn1Kqc9Vi0ePNu5oo3xxMLUKO2qUQ
	 F+Htp4Pcd2nsY1sLbGT8UUALjZ+zeIgyDGgqSmlNFw7MSWoTJyEv6hQry3L73rW6ZxqPc
	 h8ADrVyhZ6pvXtAcFSx/HPTNoK7l9J53WjLzXgnlsiCWtkpQ3KTMPAhEbFENVWZimQVIR
	 Fx0VgohW3+6eWJ0XCW/q1GpAdAqP5yp+k4IpuKwwqp9fIDdN29NE3LfLC7xWmnYe3eDwV
	 mif1fNnKraUGkHl9Xc5Qwg1Vl2tm8m11wy+XNqtq2NqrrqL5rGEbtUqkCcFKJ37pyig==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B70261F00936;
	Tue, 15 Dec 2026 18:34:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797359656;
	bh=rzsY09Z8oMg3AHrtaDgPpat5ETIg8JsVUNjtqeuYwCg=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=emuqxNy30ZUxNYXdgx7bPei4IzcnVJzpABuGCKqbrTxZXHZ2AMFDBN/HxdEsl9RWP
	 FnmXYh5rx/Qd1ZED82UQdBT0vmMANGPAjSFKDiz8dUTDyXOCNK/NN6D+ChTgIzq4fW
	 9QP4gzibC5LtqpKIJNxTCOcv6JVmV4CMzRvBK/IGLDxs9ey9QcwUMMB3HqUV+KqMyU
	 ZDmwz4YImP1sP6RIcFqXYZFc7WDSoIkRlSa3//UqEB2rIrlLbrwpYOw+2unDww0kXX
	 VkImHcs+tcTFQdDrV/cIKRn4HKLoy7Qh7BDgP3p8oATu4yq8k69j2NqQ67+WPAK5BJ
	 tTMx8psqvxsTg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 458E6542E3;
	Tue, 15 Dec 2026 18:34:14 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 11:34:05 -0700
Subject: [PATCH RFC v2 6/6] selftests/ftrace: Add concurrent static_call
 and jump_label batch test
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Message-Id: <20261215-tracepoint-batch-v2-6-16398b5669ca@gmail.com>
References: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v2-0-16398b5669ca@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797359651; l=2502;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=SZTKar/rQQQQ5WBOw7fXiSBYRzsVDiGZbi/oA3t6f7Y=;
 b=NH0EDt5Scb3WXM0OCP/K1NUBXGhyhM8R/WWxHof5CeH5VQJ5f7npX3Cul6n8Q6gt8UAJQQjlq
 /jvkcVjjQxnAwDTSU+fmnJAses0wi8WF23NHCHW/K7B7gPpsfOT1eQF
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Add an ftrace selftest that concurrently toggles function_graph tracing
(static_call_update() under static_call_mutex) against dynamic_debug
pr_debug enabling/disabling (static_key_batch under jump_label_mutex),
plus mass set_event enable and truncate, to catch cross-subsystem races
on x86 text patching.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 .../ftrace/test.d/event/event-batch-race.tc        | 78 ++++++++++++++++++++++
 1 file changed, 78 insertions(+)

diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
new file mode 100644
index 000000000000..ed9f4e2b6ce8
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
@@ -0,0 +1,78 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: event tracing - concurrent static_call and jump_label batching
+# requires: set_event current_tracer available_tracers
+
+do_reset() {
+	echo nop > current_tracer
+	echo > set_event
+	clear_trace
+}
+
+fail() { #msg
+	echo "$1"
+	exit_fail
+}
+
+if ! grep -qw function_graph available_tracers; then
+	echo "function_graph tracer not available"
+	exit_unsupported
+fi
+
+DD_CTL="/proc/dynamic_debug/control"
+if [ ! -w "$DD_CTL" ]; then
+	echo "$DD_CTL not writable"
+	exit_unsupported
+fi
+
+# Stress concurrent static_call_update() (via function_graph) against
+# jump_label static_key_batch() (via dynamic_debug) on text_poke_array.
+cleanup() {
+	if [ -n "${pid_fg:-}" ]; then
+		kill "$pid_fg" 2>/dev/null || :
+		wait "$pid_fg" 2>/dev/null || :
+	fi
+	if [ -n "${pid_dd:-}" ]; then
+		kill "$pid_dd" 2>/dev/null || :
+		wait "$pid_dd" 2>/dev/null || :
+	fi
+	echo 'file drivers/acpi/* -p' > "$DD_CTL" 2>/dev/null || :
+	do_reset
+}
+trap cleanup EXIT
+
+(
+	i=0
+	while [ "$i" -lt 15 ]; do
+		echo function_graph > current_tracer
+		echo nop > current_tracer
+		i=$((i + 1))
+	done
+) &
+pid_fg=$!
+
+(
+	i=0
+	while [ "$i" -lt 6 ]; do
+		echo 'file drivers/acpi/* +p' > "$DD_CTL"
+		echo 'file drivers/acpi/* -p' > "$DD_CTL"
+		i=$((i + 1))
+	done
+) &
+pid_dd=$!
+
+wait "$pid_fg"
+pid_fg=
+wait "$pid_dd"
+pid_dd=
+
+# Also exercise sparse event enable/disable and clear_events batching.
+echo '*:*' > set_event
+echo > set_event
+
+count=$(cat set_event | wc -l)
+if [ "$count" -ne 0 ]; then
+	fail "set_event not empty after clear"
+fi
+
+exit 0

-- 
2.56.1


