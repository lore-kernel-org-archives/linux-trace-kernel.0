Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797348124;
	b=YsQWVttJe6dHv06W8f8Z1wE4EPdey8bS8T0mGb7HlbjC09gO/ZtDo/m16JIriKyh21tm
	 I2BdjRqF3UjRBUopSEyFl4QN6eyfFpJRzSqqp8+dgWTk4NTFzjYnBJ37YWMKSqmhLIety
	 LdaTMjhLIIW9GDnQGaKQmyszWu/YFp2C7HZohFwQ9CxyTq/7rdOfmf+05ioYr9u8JJnJb
	 tktkuUdIjBsT5ynmyU++cmdGEoRWwIWoSZs9HfVrGxnj/m8gNRccfaoVIl92OxNUbcuki
	 Gq7jKQCMMJKeE7raiGlAepbJx+TibQLmOUpxyekqwHbhpf5Cl6rV8z5Ru6nM4DLObAw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348124;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CxRwDusn7xDEw2ynVKAhnVAnOnwD5b9B5fa7H8cdWjo=;
	b=ema2NOa/Oy43CgKp0i6d+3B1ZFNtkQYffa5U7O9ZOaS5fLD+PUbkrpOsGCSjIqLQSifG
	 DkjQYy+wnK1nEW3Dwvg0dv2xAMo4YL3zOlKGa2puXI1ZNvlt9MUvlG2v238tdmPyVpwy+
	 hf+IPL5yMUbItEjbHJgklZyCcMFyVF/PtIrnwkZrKcWx1akxi6pHaH01eq300Zh56NwqR
	 7PFpGYA5WV4l/V+27U9l2MUDiVxDtnSF1kA2YzaNPLm+oI6Sa6lZst84FNCJtQKj73FUx
	 n9EFa+sPfmYNAoSghGYA2+hL0SXn2wiSk4tFxT2yW8T7DihI9WUTOQCUT4zBuL54t0A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Odj2gQ40;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E6A6606A682;
	Tue, 15 Dec 2026 15:22:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Odj2gQ40
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797348124;
	b=TymaaYPNqEycPo26J+mXYg2l4hB0Mx783X/gtanmhQdXOgQ/Jie15svm8MmXLb+wfP50
	 F3fqIu86d4GuXXBsDDafXQaT7ggR6P5Bh68IXN683FuyAs7DPqDRBiPzedKkDTBz3djrV
	 KPkJr9OnQFw5Zh+7kRf+v5l0ub3OS9wLBIBXEtyQEp/ou94mU2kSyMe/c8i4MjKo1Wg6V
	 2p1NahlT2Ljzd9S/8OE73ms2KTNcerTLhjudzxNX8MbaWr3CKDtbQNkEegJ5mwtc5fUT4
	 rrCBQtXuiFt7XLvPLqVTeXNcDvv4pChI+t52x7sr7d+l15Pzvw68UbFKHMCdLqfRiOQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797348124;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=CxRwDusn7xDEw2ynVKAhnVAnOnwD5b9B5fa7H8cdWjo=;
	b=H7IPoCMtwVyOB2kZX3A79+GU4alh+XotjnavXcmB+EkuRapa2dz4mfjbT3QA601eTUVA
	 4s/SUTBh7XTIROKzttmx7v/LRDd8XdVgQZHFIVgR1dwmZVY8K5EyGBwfMNLSl6WXQds2M
	 CwQLb3akBDeP7ymO4gM88aVAuIO7+12jKc5ZbTfqfbeqkVEt7jxCUUYCgoEF4JJbcfQFp
	 vDxau7NHTe1XPdjWQim2hbfw9HCHWbG5Q0Q35MmlwoHt0GedLgmqDZzJsHR2pD2jmd6tz
	 J2Pi17FalErRh5qF0WlMJmu1xBPCSsAWglY/znfrabaaFcGZVwepKwaG5x6g9yKkBjA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 41F491F01565;
	Tue, 15 Dec 2026 15:22:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797348124;
	bh=CxRwDusn7xDEw2ynVKAhnVAnOnwD5b9B5fa7H8cdWjo=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Odj2gQ40+48ri2GE9ttfGJDIi/GxM0mKrJuaBvt+ZV+OTNETFalTY2n8+zPYLr+1J
	 l6U0tj0hM3hBSFMF3jtcB89T/bBK+8LytrWK7YLVwCmrpoBRo+ltIuLYBzThDBquVV
	 P/q3Xxrg/36QfZSUjyJ/ni7WfoMVoQq5CQ01xfQUKHuFK1v0uuI7qgSk4iXtmMsW0n
	 yBhguM/TBiS3UbKvuq0LCN+Hvv2btx25y9JDMa722K5en6Ol2sCiif+ksq2CEckVNg
	 xSE6Dulmv/fwlCR+1WH/ypg6O78d1EksoisgD/1qAfb6g63aH1iFhVHOU0r1iklasy
	 U5pDPNq4zkk6A==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9468B54240;
	Tue, 15 Dec 2026 15:22:02 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Tue, 15 Dec 2026 08:22:02 -0700
Subject: [PATCH RFC 5/5] tracing: Batch tracepoint updates in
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
Message-Id: <20261215-tracepoint-batch-v1-5-ba652060c3f6@gmail.com>
References: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
In-Reply-To: <20261215-tracepoint-batch-v1-0-ba652060c3f6@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797348121; l=3410;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=L+Wke+ZI2GpgrLL5j2idosUHHg7xDrmlG/acSShf1z0=;
 b=exFDhW0YmMQcixH2XJrfB2Yxi1NzlN/Ni1ecMF1Uf3zvUzsDAJsoXZ/NHabxyxa2XgFy0x/zV
 uW2SJOYYgN0AObgk66wBBHyYQghKSHAx/fXrEbtXfRPkJSsDp22vwzZ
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
helper, and use it in ftrace_clear_events() with the batch array
allocated before taking event_mutex.

Signed-off-by: Jim Cromie <jim.cromie@gmail.com>
---
 kernel/trace/trace_events.c | 48 +++++++++++++++++++++++++++++----------------
 1 file changed, 31 insertions(+), 17 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 9ef7f3a392fd..15033e2699f8 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1065,6 +1065,26 @@ static int ftrace_event_enable_disable_batch(struct trace_array *tr,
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
@@ -1189,12 +1209,17 @@ static int cache_mod(struct trace_array *tr, const char *mod, int set,
 
 static void ftrace_clear_events(struct trace_array *tr)
 {
+	struct trace_event_file **batch __free(kfree) = NULL;
 	struct trace_event_file *file;
+	unsigned int nr_batch = 0;
+
+	batch = kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 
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
@@ -1547,20 +1572,9 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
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


