Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797452401;
	b=dK5oa60Et6M3Vq+jZgaC8uLJmFtQql+2sl+k/08klnmtiHoUodcMkMJCeIQyuW59YIrQ
	 YfgY1GX2PTtzDzhkMhRGzBiYV6HSp5U3naayAjwnOSmAXJnJT07DombkpzGa4l9HqPL0k
	 X7QRSf206GMPF43xMttyvoybMdAhn6RdQ8hOwE9MKNHQBkWuOYPFTisJwksEtMGjTR6PH
	 OE3WTMdaTrxecT5/XJYHJPUOzoDyH3x6lcMHKq3Evuk3HI4Iaiy1Jc3t0eRkvDTzAkyOz
	 lkuX57/VB+0iMWr7YLNRaPB3hhRK1eHhVgH+SuOOwHuE6p0k2VVlW+/zofSvtGg9OMA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797452401;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nAbdmJ7GFMEDQnYw6dxYPJQeq6S2HEbR+em9aovo4+U=;
	b=TY3o/FpkOr9cSe1/5zOeYuHA14qS4B2e854iLJTsH/WApaikjHSkeSp1RtAJLuA+8nx1
	 3dptseKl8C54SPwsE6VlH0Uk9lkFKye9TBz836hKi4AfaUQAsBfDLQ2Z0YyMo+KOMuW9g
	 mi8HP2YL8NPFV8jRe/R5qYhamAM4OdUrdsdf0ZBJZh0lZA8p8k7UjTuqq+WeoVF6Sp4yI
	 ENWdehN0NlWtmb9uKOTPCIYPZEQT3LHgydrpAQuYRNRqYnvMKObeRcb7N31JDC7ck0yUB
	 qwLWkj++IVhRbBJ5Ysk4M4yvhnijfcP976YBdKkdgFS8jj0cLZ2X17FteuJ5H7OKG2w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATt1aNQ2;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 747B5606A6BB;
	Wed, 16 Dec 2026 20:20:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ATt1aNQ2
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797452401;
	b=D+nQL+GOSuDwxt0sxCJAorOQ9qgn1VbHCQZ/ba1tU9iVDJpVSd0t88lnpt0eWkADIbPA
	 K5qDgKJXXynyUHebp9n5lbT38imI8xNiIhEdNsjhBdF1Vpkqsf+Lsz8BYlyc7ep6DGf/L
	 bC89K9RBiF7b8Wq7udTe6c5uQTXEz18j/z1FG/CO00MDkzCC6kOPf9xRdW/if4xZm09f7
	 gqRFx5I04cDfFwuKjUVDIxK5owkW5sPbzNz89fNILKyHxJksLFrmSs2S/DLc76J1PieVi
	 LGLLHAtznsJitRATLG7uQFwUeJwz1229aK4Kpxmslrm2dpOTyrNyY2HQ/ACErODTDAw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797452401;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=nAbdmJ7GFMEDQnYw6dxYPJQeq6S2HEbR+em9aovo4+U=;
	b=QqFjZ09KwFONBV8t3bVNA+kqE+lJphDG2uma2PV65rCJWP9Yl1kxJoLrvxdQeHoqHZrB
	 WPvcaCwmbrQMONnybajZVOvpTO05MWpbhTOwm0e8r5Aj/4VEEMDSPtAk5wpHstvw5fNvC
	 /IWabSvZxiLZHlzZXVaGyxEk6gsNigS3RqFEWxw7L2m/MBMGfc1V/o2wu7obkzrd2xLjk
	 TwTY1s72St7JtyGsXO+JdKG+Gsc3QuCP6EQ67ThUsNbLKhIbztYs+ophLk/WB6T45CmEx
	 Xa14I5FJCYXxPOXglGkR/O1Yhmo3Upr5CiXL7LoT89gVcIn+ADLWI1xEA49wsVVSVnA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E16E31F01568;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797452401;
	bh=nAbdmJ7GFMEDQnYw6dxYPJQeq6S2HEbR+em9aovo4+U=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ATt1aNQ2+CYxJf8B1GeLDJE/lbP/WP4OWeJt4XjniPcPfzTFUFxMz6ETxWUs9GgqB
	 vs7qx7m/LsD5gNVbJwkJ6uSTFqHMd1dcbBgkTf3x6Pam8H/jG4k8LiWpT8ukyX8n7A
	 pGhrGsqgkJ+CjY/+SIOM7Kl7zHddvwxIvbv2L4g/SSC4oG2fix+HJHbgw9M0ofhBOV
	 ED8rQkipZBL69E+0A2iJqtOsG/I9OECPTGTi2LioYiBD0Z9xX0wvQ4pcx79NbZ0Gix
	 rJ+uWlpbskI0KYebvd5vc7OyStdnxSboH7WRwbsjlsLgN7zLV51oY6Rz1FN9DmsMC+
	 0hsfQ4C4GwQ8w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6E952548D4;
	Wed, 16 Dec 2026 20:19:58 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Wed, 16 Dec 2026 13:19:55 -0700
Subject: [PATCH RFC v3 5/6] tracing: Batch tracepoint updates in
 ftrace_clear_events()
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
Message-Id: <20261216-tracepoint-batch-v3-5-ec68132b0a41@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797452396; l=4622;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=Eofp2qSgIJsLSBngzSzuF7PC8+qa+rKWwo0JHoTrNMs=;
 b=8JX5ickAKe5lG7DHEEvG5u3XwWaVLRl5hh+oSH/YZ6e5z1v7uqDdzOfLQzZWL7VdQkDy1sh+I
 8J7LNufXuDKAGK4BHP1zmweIPywqNmXhxeXEbRZCgENuqT9oOeqZPvl
X-Developer-Key: i=jim.cromie@gmail.com; a=ed25519;
 pk=C6E5ODlPQo7ZBynATXH9wg7K6HxP0pIXyf4s38Qw0XE=
X-Endpoint-Received: by B4 Relay for jim.cromie@gmail.com/20260203 with
 auth_id=958
X-Original-From: Jim Cromie <jim.cromie@gmail.com>
Reply-To: jim.cromie@gmail.com
Content-Transfer-Encoding: 7bit

From: Jim Cromie <jim.cromie@gmail.com>

Truncating set_event (such as "echo > set_event") invokes
ftrace_clear_events() on open, which walks the trace array's event list
and disables every event one at a time. When many events are armed,
this triggers per-event static_call and jump_label text-poke IPIs
even though mass enable/disable via events/enable is already batched.

On a 4-CPU virtme-ng VM with 1,533 events enabled, truncating set_event
drops from 14,638 CAL IPIs (29,539 on master) to 413 CAL IPIs, and
ftracetest's toplevel-enable.tc drops from 63,477 to 6,553 CAL IPIs.

Move the 256-entry queue/flush/fallback logic out of
__ftrace_set_clr_event_nolock() into a shared ftrace_event_batch_add()
helper that filters no-ops and updates soft-disabled state before
queueing, and use it in ftrace_clear_events() with the batch array
allocated before taking event_mutex.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 kernel/trace/trace_events.c | 68 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 48 insertions(+), 20 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 9ef7f3a392fd..9ac722fb3abe 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1065,6 +1065,42 @@ static int ftrace_event_enable_disable_batch(struct trace_array *tr,
 	return ret;
 }
 
+static int ftrace_event_batch_add(struct trace_array *tr,
+				  struct trace_event_file **batch,
+				  unsigned int *nr_batch,
+				  struct trace_event_file *file, int set)
+{
+	struct trace_event_call *call = file->event_call;
+
+	if (!batch || !call->class || call->class->reg != trace_event_reg)
+		return ftrace_event_enable_disable(file, set);
+
+	if (!set) {
+		bool soft_mode = atomic_read(&file->sm_ref) != 0;
+
+		if (soft_mode) {
+			set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+			return 0;
+		}
+		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+		if (!test_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags))
+			return 0;
+	} else {
+		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &file->flags);
+		if (test_bit(EVENT_FILE_FL_ENABLED_BIT, &file->flags))
+			return 0;
+	}
+
+	batch[(*nr_batch)++] = file;
+	if (*nr_batch == EVENT_TP_BATCH_SIZE) {
+		int ret = ftrace_event_enable_disable_batch(tr, batch,
+							    *nr_batch, set);
+		*nr_batch = 0;
+		return ret;
+	}
+	return 0;
+}
+
 #ifdef CONFIG_MODULES
 struct event_mod_load {
 	struct list_head	list;
@@ -1189,12 +1225,16 @@ static int cache_mod(struct trace_array *tr, const char *mod, int set,
 
 static void ftrace_clear_events(struct trace_array *tr)
 {
+	struct trace_event_file **batch __free(kfree) =
+		kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 	struct trace_event_file *file;
+	unsigned int nr_batch = 0;
 
 	mutex_lock(&event_mutex);
-	list_for_each_entry(file, &tr->events, list) {
-		ftrace_event_enable_disable(file, 0);
-	}
+	list_for_each_entry(file, &tr->events, list)
+		ftrace_event_batch_add(tr, batch, &nr_batch, file, 0);
+	if (nr_batch)
+		ftrace_event_enable_disable_batch(tr, batch, nr_batch, 0);
 	clear_mod_events(tr);
 	mutex_unlock(&event_mutex);
 }
@@ -1493,7 +1533,8 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 			      const char *mod, char *filter)
 {
 	struct trace_event_file *file;
-	struct trace_event_file **batch __free(kfree) = NULL;
+	struct trace_event_file **batch __free(kfree) =
+		kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 	struct trace_event_call *call;
 	char *module __free(kfree) = NULL;
 	const char *name;
@@ -1501,8 +1542,6 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 	int ret = -EINVAL;
 	int eret = 0;
 
-	batch = kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
-
 	if (mod) {
 		char *p;
 
@@ -1547,20 +1586,9 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 		if (filter)
 			ret = apply_event_filter(file, filter);
 
-		if (!filter || !ret) {
-			if (batch && call->class->reg == trace_event_reg) {
-				batch[nr_batch++] = file;
-				if (nr_batch == EVENT_TP_BATCH_SIZE) {
-					ret = ftrace_event_enable_disable_batch(tr, batch,
-										nr_batch, set);
-					nr_batch = 0;
-				} else {
-					ret = 0;
-				}
-			} else {
-				ret = ftrace_event_enable_disable(file, set);
-			}
-		}
+		if (!filter || !ret)
+			ret = ftrace_event_batch_add(tr, batch, &nr_batch,
+						     file, set);
 
 		/*
 		 * Save the first error and return that. Some events

-- 
2.56.1


