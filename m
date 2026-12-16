Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452401;
	b=ZeB1gMGr39Zrhu+lp/1jBtmYw/XoxtLVw78K4eUkXGmQkTHvQ3ElQWBhzzv/Dcjo/otH
	 liADwHPbHbx3i0dCXK732+QMym8froPten+WU6TGFt2PnNQmWmzd1bwCZhkYWvYmsxGnt
	 zjvt2Su+o9DD7xzCYJT/+YyMsRnzwN8RDB6OkFcEG+pRaeliYDCe6q+ZydojS4EDezxE+
	 e2MF4cx/XpW4Mo7FIiLamHUgyU+sd4BOFkJG0jTuf2irL+34uciPRxM15d5KTgB0yF097
	 xNyCO5ArMJ9l7zLeIX3zaslMVBGJ3fpVY2E4XK5HuHXHo97FFtH351Rtecuf+tr4ASA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fuvJbk6Cy5qdxCRXvPO8Tun6ESplqb5UWNW0izyVmo4=;
	b=FFQ2ECqkEaZ4x97x91Uf1lO5WqmbtgX528jbSzn4/XfUVOEm8N+PNFRHs98Cvu2Yahh0
	 acP9Z7yxJhPxtb9CxoGsqm20ClNEWviGpbCv91JFHg0w2gUqzZkTof+RpXmzm067N+x8O
	 mo9Xf64gKBRyXA4QorNz+K53rkbOHcapF/2CLRp38CyRINJGPelpTnGBmWNDJI9cbjDX0
	 2hrzEyFdMT6r9pxWkVUDmHVja7YbpwhcKyrPVPvIAa0WnbHLbOw1owBM6SojT60dNfnpE
	 VhMUIjIhj2QwhAB0BmwfpN4R3z/wArpM1gr8kTp6es7VcW34gnrVSIU7IAGB4bf4b0Q==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfsnNc6T;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9D48260A2606;
	Wed, 16 Dec 2026 20:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OfsnNc6T
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797452401;
	b=Tc2L2C8nWrz0wUMr2fsPrIx2EtEUaQjOo7fGJQUA2GjpPbtNBPL1yfnpiiKGdeDcjpKw
	 bD5aia0wTRHyPCuDXfxL682e9eUn1RbY+28Fi8iwVVAdPns0P7NbTTAMH/bvN7ruA6c+T
	 QZl+n1r7KblOinY4j/VSHAxiP6x72oJJKVcdeKIDMNU6FJJN1yY9m6xD38epY+PBQ3tmf
	 f39bBA7GrQFmJFrForQE50BB+FQz8+vQKyVRCTjAJPXZ20wz9VBmQ8XM4lYWiwXzBc9cA
	 fx1AL2+MdGRWQvSZ2LA4fBPU0M/Fvql9ZU0gX+g0znQKSpcJVtNrmvszllGLx/Ot/RA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797452401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=fuvJbk6Cy5qdxCRXvPO8Tun6ESplqb5UWNW0izyVmo4=;
	b=O/Yt+ZHaJ2Yyz9PVFf5ykuSZp7TMVQLy5NXSlKJbdXJHE2FUCSPrr/vUIuhowxh/a4/e
	 kpcaIJR6w1cHLAsWLKdGg+XD+YNNqV1JM/L7YfxqrdXFFbeV1NVltvfRtf1AwTNOrBvoY
	 vtgUQEf5XRKjOIo9mnnqGxa0VzqmGd8cjb1nwwJMYxq+LyCf904kCCxM9i5hlDC0vztAI
	 Yb+4lGMPVTHS3eWXxyrvdtZaIGzDENvXm9ff5NvzEQ3oITM0LghqYKAXy99xTcjHTbOd9
	 Suf0M1bIyr/cTjZE1U/NpCI2vYyZAW20rMIdjxk12a+L/FIPvKLQxKumr9+S4GWHK/Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 3A9261F0156A;
	Wed, 16 Dec 2026 20:19:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452401;
	bh=fuvJbk6Cy5qdxCRXvPO8Tun6ESplqb5UWNW0izyVmo4=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=OfsnNc6TOVxxBdNpHXBK40cjZYf97kVCxXTmxrutyS0WIqEibFIK5C3oSKyr+ao0m
	 hse9mh64COtIYre+BvzUIF7ZxQe8AwdfwB7AYg+itkTOhdKxOqYk8Bzv0bMnyEHpRq
	 63z/xk6RrW2H7fAhq6vVYxwOBpqPzTG6fzXFoLLLazUO9nYcgryJmnlA/FORVGAgKt
	 Uxe1S5XF0qQsi/NKlmIDNCQNJf1rggQmZC8uzL5ncaFt5DyQieoI8leG6keHNfu4Zo
	 v3f0pc0GNdCBTH/0M1GidaRdTIYBEOhhHK4p9P7Y0Mq0nr85rrdEqNvp2vIGB+qyJ8
	 cMmlf2gxBNetg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B63A9548D7;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 13:19:56 -0700
Subject: [PATCH RFC v3 6/6] selftests/ftrace: Add concurrent static_call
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
Message-Id: <20261216-tracepoint-batch-v3-6-ec68132b0a41@gmail.com>
References: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
In-Reply-To: <20261216-tracepoint-batch-v3-0-ec68132b0a41@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797452396; l=2881;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=wuSoooS9Bxj4Kh3USZyHNKxIcqU/KCnKeAeeJ8oWwHQ=;
 b=vtVCqtSqTQe/iMKK79cI0OkwaYy7/0RGPhOnB1U9CMPTx13KXZa3UPdyCshBBksS+nN060NOB
 kXKV3MTZ4XiCouPCPDcc1Hmnc6Sn/oZIGBfaZdYYtTo4FPkUDzG3LDa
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
 .../ftrace/test.d/event/event-batch-race.tc        | 91 ++++++++++++++++++++++
 1 file changed, 91 insertions(+)

diff --git a/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
new file mode 100644
index 000000000000..8abe75234e62
--- /dev/null
+++ b/tools/testing/selftests/ftrace/test.d/event/event-batch-race.tc
@@ -0,0 +1,91 @@
+#!/bin/sh
+# SPDX-License-Identifier: GPL-2.0
+# description: event tracing - concurrent static_call and jump_label batching
+# requires: set_event function_graph:tracer
+
+do_reset() {
+	reset_tracer || :
+	echo > set_event || :
+	clear_trace || :
+}
+
+fail() { #msg
+	echo "$1"
+	exit_fail
+}
+
+DD_CTL="/proc/dynamic_debug/control"
+if [ ! -w "$DD_CTL" ]; then
+	echo "$DD_CTL not writable"
+	exit_unsupported
+fi
+
+if ! grep -q '^drivers/acpi/' "$DD_CTL"; then
+	echo "no drivers/acpi/* dynamic_debug callsites"
+	exit_unsupported
+fi
+
+saved_dd=$(awk '$1 ~ /^drivers\/acpi\// && $3 ~ /p/ {
+	sub(/:.*/, "", $1); print "file " $1 " +p"
+}' "$DD_CTL" | sort -u)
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
+	if [ -n "$saved_dd" ]; then
+		printf '%s\n' "$saved_dd" | while IFS= read -r q; do
+			echo "$q" > "$DD_CTL" 2>/dev/null || :
+		done
+	fi
+	do_reset
+}
+trap cleanup EXIT INT TERM HUP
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
+rc=0
+wait "$pid_fg" || rc=$?
+pid_fg=
+wait "$pid_dd" || rc=$?
+pid_dd=
+if [ "$rc" -ne 0 ]; then
+	fail "background worker failed ($rc)"
+fi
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


