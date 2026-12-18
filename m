Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797617068;
	b=asqrRwOIlMChISu1DlbBDc1PttUzVf/tXIpRnnvtzK8j1JSsFy281Njm6Tu8aMTuGm76
	 6DdfjvA57xhgtcfo2kqHUT5qrifZzcXMkXLLBfJkN1woj66FZtK3eTnFI9nKSrekjo90p
	 2ALJTBt7jQOC5N9Cpx57wiUK3bszx+nCh47JVPEsCDvNx1pTKpoJnJuWzX4RvrzSJc3Xy
	 qZW33SFzPCrkCY8X2UvSXDNQn/R62bueqRyibxcWjrU0l2ReUcooWvlJi9ojUCL9ZWGp+
	 +TWg7QxFk5Zzbmod1gWeaETn+GT+JDkuVcVMjodT3n8Uiq7OPCA+C5r7bNzC79Lzaag==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797617068;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rORI2z8BMMl5jXSZui8RGm8jx1OWaBPxpA2C+FAvTkQ=;
	b=vOj55uczE+3TN/VSh9QaUn4lgMd0ITGCmZ995ulpEs9q6sAMnlcmlO50KwU+JDG6rIsn
	 JnB5+VcZfTkpyMzSFpPTLKGTkQp3saYFOtEQsVGcIUIB2jcxlwylBiFq2RjoSnCZ+75LA
	 O9oCRuUkhDP/p8Pv3XqLsh/TSJ12URS9FjCXje/vkq2pNXmhzS38r0BXFRAzKLAT4lqkU
	 pCmEKW2Gv3MUzB8oV41YcrVEnjZiP1GrXKjsZpLt/Lc1J3Hhav+mAE4w3hpDPdAWqXixV
	 bcX56Eo5PmxBshfM3vsaK/iobAr4zxb7fNuULd5ZG1S2bcw6Aft++MQqJHmjeMv0rpg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRr1Uq1;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 822DB606A33F;
	Fri, 18 Dec 2026 18:04:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ExRr1Uq1
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797617068;
	b=WZlC7VH9rlRm120OuB1ifYvlCXU8lVIn55nJfUHzNLSkZUOFUUUV7UJBo1h3eQzi9D4v
	 cqQPt838odFLEb/dr8gmsRWuZM3wSc5t0Ol1RwdnfxF6+jEMl+cwwnn7P5wEsvZqduXt2
	 uqHj0i/EPXaZduWHNL3k54Rgm3c7HqcLaqhdyS1E4WbG8EVht5vO3dvlPD+OMVXUgPjjH
	 AyYmUipyi+FXQbvNGtEsOlmU9JpMNlDRBReBOnsujZan+gWq0M1IMQ9NjJ0yo4fhnLkQc
	 kSs4ae65r9iLBrYvr/qJlUMxrOez9WIdP+lTib1a29t5gL5u+3d/Z4fXlZhM0rEHZRg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797617068;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=rORI2z8BMMl5jXSZui8RGm8jx1OWaBPxpA2C+FAvTkQ=;
	b=JVPaBxymD+h9KwvvNh49ZmGihFau+cR3PxbiN378k2cKI2eO0y2yuAsEPv0EkVI6HLPu
	 76uuoK/aGx8aXr5ACr3l3dGvlyPFL1GLsfpNJC+N463LPFwCI7CNDUxrK2e64/wOcIvUl
	 iGfB1Rt7kSWiFhpKLC81qRVL5qH0bz7ofDvJAzkqAeGW49Nvus0i5iUbaNfKK3KsMNkad
	 QeQHvm/X2zyNNY2ocnFfShlxgxapGxISIiswkUL5JJPc6MsrKskt6GdTwcpYph/ONu20M
	 dnlgXimv+4ncCjbkh3T9JBeA5XUcsnVimjo2D7QDEJk4lEZKSN2rNtUE2gxITy81X3g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 052F61F000E4;
	Fri, 18 Dec 2026 18:04:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797617068;
	bh=rORI2z8BMMl5jXSZui8RGm8jx1OWaBPxpA2C+FAvTkQ=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=ExRr1Uq1Mt8oCCo+0m0dDiKlzy803PqEWRUb/tE/4VNf2jUNSAu/Ij5kNTotMJxtN
	 VAOeiHt5C5OgiZTS3GsftzlWCvQIaj8KntRFofAum5XYvZV0xP9Pmob336dVgnxoV9
	 FVvNdi513GPyzGnTCI9bdDYnTUS4LJ0T7Q5TXbrCfc0k6ykZLMl+ISRElHSD5RYIVp
	 kLz8pXDb1FJX0hzdskzpONGv8GUBRP23UNxOynJR63UWgvNMooj9WN026PA1Dprt1G
	 ZLmXsrnpZgjg19dGWTlMRDBOw2ILK6HUSw7qDTc41EdoMVzI0KFWoWGTscq3Hu9M/Q
	 Kh+FIHXd31jDA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 752705544E;
	Fri, 18 Dec 2026 18:04:25 +0000 (UTC)
From: Jim Cromie via B4 Relay <devnull+jim.cromie.gmail.com@kernel.org>
Date: Fri, 18 Dec 2026 11:04:27 -0700
Subject: [PATCH v4 6/7] tracing: Batch tracepoint updates in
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
Message-Id: <20261218-tracepoint-batch-v4-6-332f72c47853@gmail.com>
References: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
In-Reply-To: <20261218-tracepoint-batch-v4-0-332f72c47853@gmail.com>
To: Peter Zijlstra <peterz@infradead.org>, 
 Josh Poimboeuf <jpoimboe@kernel.org>, Jason Baron <jbaron@akamai.com>, 
 Alice Ryhl <aliceryhl@google.com>, Steven Rostedt <rostedt@goodmis.org>, 
 Ard Biesheuvel <ardb@kernel.org>, Thomas Gleixner <tglx@kernel.org>, 
 Ingo Molnar <mingo@redhat.com>, Borislav Petkov <bp@alien8.de>, 
 Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org, 
 "H. Peter Anvin" <hpa@zytor.com>, Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Shuah Khan <shuah@kernel.org>, Paul Walmsley <pjw@kernel.org>, 
 Palmer Dabbelt <palmer@dabbelt.com>, Albert Ou <aou@eecs.berkeley.edu>, 
 Alexandre Ghiti <alex@ghiti.fr>
Cc: linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, 
 linux-kselftest@vger.kernel.org, linux-riscv@lists.infradead.org, 
 Jim Cromie <jim.cromie@gmail.com>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797617063; l=4622;
 i=jim.cromie@gmail.com; s=20260203; h=from:subject:message-id;
 bh=OVLaXHrkGJ0PJu4jNSAhetCkbU3dLhW0QYuLmFd6hz8=;
 b=026wuvG3VdAh5JDSLYREKRyfsMjzlPu5oIQiyvdMYYxhZqKv9ZuEop0+EgmSrvemOMxY/3ymG
 1QnTfaBnM0EBxv/qWXY24IH10Mk02MkwxVWDKPSWfBzmdgTV34qGSA5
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
index dc43a482dff7..7f35e8d9bd2d 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -1069,6 +1069,42 @@ static int ftrace_event_enable_disable_batch(struct trace_array *tr,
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
@@ -1193,12 +1229,16 @@ static int cache_mod(struct trace_array *tr, const char *mod, int set,
 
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
@@ -1497,7 +1537,8 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 			      const char *mod, char *filter)
 {
 	struct trace_event_file *file;
-	struct trace_event_file **batch __free(kfree) = NULL;
+	struct trace_event_file **batch __free(kfree) =
+		kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
 	struct trace_event_call *call;
 	char *module __free(kfree) = NULL;
 	const char *name;
@@ -1505,8 +1546,6 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
 	int ret = -EINVAL;
 	int eret = 0;
 
-	batch = kmalloc_array(EVENT_TP_BATCH_SIZE, sizeof(*batch), GFP_KERNEL);
-
 	if (mod) {
 		char *p;
 
@@ -1551,20 +1590,9 @@ __ftrace_set_clr_event_nolock(struct trace_array *tr, const char *match,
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


