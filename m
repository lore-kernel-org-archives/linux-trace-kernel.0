Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796410203;
	b=stIIT8kt6HYBcKg/e2hEqIo8/WGfqqZF1MEolxoFQnZ/BphJ/n8/EB+t9qFDHFBdyb9R
	 gzj+0rKxKJngmqx1G/u7qOqPVwSVZCbOc/RI704MRqSDI4VVyQB1nt4dFpdhOG+xLUo2a
	 w8/B4LNNzvbg57CHzpIUFUHM4/PxMc6OFr161iHjlWdpUIl6WDbAs7/VDHoj5cdq8by8U
	 ooYsUv1+5ydWk/YiFWzwY7AoSQPOmEnsNZag1QOVy0sOFdu3YqXNh9spxOT9bHcGf0H2g
	 j5YxzPJV73iOp7RnqhtQ+XZ4sTJFrG9Yh/QGtuPpBrDPJkYSkVLHgc6vGt4opS3zCuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796410203;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
	b=e8kpctFI9wMX5GxnGaIx+j2hUzDVq7fib/MPhFRD4r90sykiwL6blPo+JzZVX0ZFlT3d
	 1oRnaTEIksWs/OByJ/k9+XuvdZOKsmA2dFWxZkMF96/yCXVgiySlJNLAatA7RPj9BH5q6
	 pOQFLI77vk0Ni5MdAhEpw4eTfgQHLFdVThjJypvqEsc/7nCa5L98eQZDoUGlQd0MR2xjA
	 XLPzdGUprRgyt8Bc83ydJsZS08mcD+TIjLihEe666g3fCFbfH+Wak/WtWPQW0STMduBf6
	 bMK0f9/fqUfahVnGVC3Mx9oeCduKzs2foLWPhAAeQlYnWNq/CdKZSRFO4jFR/fcvjYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM1103Ac;
	arc=none smtp.remote-ip=74.125.82.53
Received: from mail-dl1-f53.google.com (mail-dl1-f53.google.com [74.125.82.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A79B606A334
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 18:50:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0A79B606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wM1103Ac
Received: by mail-dl1-f53.google.com with SMTP id a92af1059eb24-1b5d60183f9so1476282c88.1
        for <linux-trace-kernel@vger.kernel.org>; Fri, 04 Dec 2026 10:50:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796410202; x=1797015002; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
        b=wM1103AcTs4WOnnIymrdYQGdiF3VKvvWExWD+1zd7C2TFZI/dgrBmp2NYt/I26d1zu
         9ClihOl5SwrP/4Cfa5xcgZR0pgbqiMvT3f2njrYKmRb+WR6skWD65+jp4gcPSZ15SxjY
         SBk1cyVow45A4d6t1/BInckUGLA3dHVbVJN+hx4XweGmPigE0SIYdJRNlUDyWC9cCxpN
         GgrftZZzF7nKpNuxJkFR49X51YiHAGBvLG3RC/qgE4AskyFceo/9wKM2z0vhEI6eaNkT
         Pe4c4wbhPjSCuILqY0WOYAk5VTRP2048SDyJt8G11eyJMF22LPdOTg8Q90bh2G+oCV8V
         ZUqg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796410202; x=1797015002;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZXNB91nBToHflRV0P5lKg+EB8dFaExCIcRvsumZCoUE=;
        b=ovT0YmX8PKvp9GNA9XppOn8gzunLoKDgOXjQSC7CTvbrDE+Tf2WrRqH6UDJsst/fQi
         FcaMZDLLIbSqSzzvwd28XmItyO7bowICCkH6U13NtRGkn7OYVBTdi+3fGoMUnZ2qySqi
         1svGxxBX1pf41+VqAEqlwf0Eo9x93Kj1M3tChoPL4kQYswIOFbILQIiqq+bEBMitVl0m
         JJlutPtJLlHIfTQf3pn8C2aF9YP+uLOuda+WCr1VIfAgGfcDjByuU1saJFpdwBIVgdDK
         TT+b0xyON/PAl7Zbi3FXwJ/kQHLCujzNj7TZFNVDTOXuKzszK3keKmn28EVU385tR0SG
         kMzg==
X-Forwarded-Encrypted: i=1; AL+hErHLE+GBbwlqWW+k+GcssBMU109WNVxfnjKuGENqtXjJo21c1g4zrPElbn6WrfawISEOV3L/90DEa+jjQuGQNs5FEKQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z/NlEINhKlNm9ke8y02WdcPHbj8Sm+VRn5X2IojO0fwEEjDhPcH
	kiHieAqS5Egn/81PPMtQp6yH8pqtWLX4kkhMwDpOa9W07XE6CJHpfhjV
X-Gm-Gg: AZFdTZf+HibzIUaO2A80Dn8/5jkqfVL79N6DwXuwJdudEMml6anCHO0ApbugNBeURqA
	gV9wBLK3yV4Ep9fw1d1ACsaTxpZuDzobVCbgpNUfKgwkgTM6aDvBMhRwmbYrD5kZa7gw+zbDtDA
	PMMjbBeTe4CnzkFrSLanTbnXTzeU+EDy/Lil6DywC6RhJZ8/KgCZiiAbjmhuSOmHMrsKOh01dBH
	tBZyN1mEwDSCEkXER3YCWudXDOdd5kmbTjPs/O9aGJv+pFfGU02H/XC4OlRwIa7ST3l0G3edbbJ
	DRCRvZG/hTIi2oE+QIEHVk3+8qr7rlVKAzDr4iGbonxcFnwtJ8I0b4x8rht3Shs0ZiRUp0fXRuJ
	jm5ePz/0zBT1Fh6aMq0AkvTKsPNV8wg8i3jqm5zW3zgAQzKZtpPr8UDUjQiC2nnYuqvaNSEEJUu
	y8AbJTpjdy+377fGu3Z0B7sqZVYZ4ff8ZhrwMSZicy5VWsvIABpgySoPQOQEd7mDaI/sZoNYfNu
	z9SDz2MPT3SA2slTuFyJ1XCTnb+7EFGG7qPtr6rZlMkSC+LcI2tDdSsyqvIiOs2D3ZSPVd3uh80
	Mm+RiLGuQQW2Rk9+xLIZLvRKqbN/Zefd7DJV/e/+NW1sRpPI6+C9CI6utFOn+d9GZ68=
X-Received: by 2002:a05:701a:cc95:20b0:1b5:8672:bf99 with SMTP id a92af1059eb24-1b5d7115deemr2478678c88.19.1796410202095;
        Fri, 04 Dec 2026 10:50:02 -0800 (PST)
Received: from localhost.localdomain (wood.seclab.cs.ucsb.edu. [128.111.49.37])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b5d642de41sm8412279c88.3.2026.12.04.10.50.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 10:50:01 -0800 (PST)
From: Praneeth Balasubramanian <praneethb2002@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Praneeth Balasubramanian <praneethb2002@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH 2/2] tracing: Hold trace_event_read_lock() in ftrace_dump() when possible
Date: Fri,  4 Dec 2026 10:49:58 -0800
Message-Id: <20261204184958.1687218-2-praneethb2002@gmail.com>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <20261204184958.1687218-1-praneethb2002@gmail.com>
References: <20261204184958.1687218-1-praneethb2002@gmail.com>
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

ftrace_dump_one() formats each entry with print_trace_line(), which
looks up the entry's event with ftrace_find_event(). The comment above
ftrace_find_event() says that it must be called with
trace_event_read_lock() held, and the trace and trace_pipe readers take
it, but the dump does not. If a dynamic event is removed during a dump,
for example by writing "-:group/event" to kprobe_events, the event is
unregistered under trace_event_sem and then freed while the dump may
still be using it.

ftrace_dump() runs from the oops, panic and SysRq paths and must not
sleep; SysRq handlers even run under rcu_read_lock(). So add
trace_event_read_trylock(), take the lock with it in task context only,
and dump without it, as before, when it is not available, for example
in NMI context or when the crashing task holds trace_event_sem.

The missing lock was found by a static check that turns the locking rule
in a function's comment into a Clang context-analysis requirement on its
callers.

Fixes: 4f5359685af6 ("tracing: add trace_event_read_lock()")
Cc: stable@vger.kernel.org
Signed-off-by: Praneeth Balasubramanian <praneethb2002@gmail.com>
---

Notes:
    This was found by a compiler-based check, part of research at UCSB SecLab.
    The locking rule stated in the kernel-doc comment of the called function
    was turned into a Clang context-analysis requirement (__must_hold) on that
    function, and Clang 23 with CONFIG_WARN_CONTEXT_ANALYSIS then checked every
    caller. An LLM was used only to turn the comment into a machine-readable
    rule; the report itself comes from the compiler. The patch and changelog
    were drafted with Claude Opus 5.5. I reviewed the patch and take
    responsibility for it.
    
    Testing: builds without new warnings with W=1 (x86_64, clang 23,
    allmodconfig). Not runtime-tested, and I have not observed the race
    myself.

 kernel/trace/trace.c        | 13 +++++++++++++
 kernel/trace/trace_output.c |  6 ++++++
 kernel/trace/trace_output.h |  1 +
 3 files changed, 20 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index faa17589df70..754bbe55666f 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -9495,6 +9495,7 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	static struct trace_iterator iter;
 	unsigned int old_userobj;
 	unsigned long flags;
+	bool event_locked;
 	int cnt = 0;
 
 	/*
@@ -9507,6 +9508,15 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 	 */
 	tracer_tracing_off(tr);
 
+	/*
+	 * print_trace_line() looks up the event of each entry, which needs
+	 * trace_event_read_lock() so that the event is not unregistered and
+	 * freed meanwhile. A dump must not sleep and can run in any context,
+	 * so only try the lock, and only in task context. If it is not
+	 * available, dump without it as before.
+	 */
+	event_locked = in_task() && trace_event_read_trylock();
+
 	local_irq_save(flags);
 
 	/* Simulate the iterator */
@@ -9574,6 +9584,9 @@ static void ftrace_dump_one(struct trace_array *tr, enum ftrace_dump_mode dump_m
 
 	tracer_tracing_enable(tr);
 	local_irq_restore(flags);
+
+	if (event_locked)
+		trace_event_read_unlock();
 }
 
 /*
diff --git a/kernel/trace/trace_output.c b/kernel/trace/trace_output.c
index a5ad76175d10..c9118f6d7be0 100644
--- a/kernel/trace/trace_output.c
+++ b/kernel/trace/trace_output.c
@@ -864,6 +864,12 @@ void trace_event_read_unlock(void)
 	up_read(&trace_event_sem);
 }
 
+/* Returns true if the lock was taken; release it with trace_event_read_unlock() */
+bool trace_event_read_trylock(void)
+{
+	return down_read_trylock(&trace_event_sem);
+}
+
 /**
  * register_trace_event - register output for an event type
  * @event: the event type to register
diff --git a/kernel/trace/trace_output.h b/kernel/trace/trace_output.h
index 99b676733d46..620c6d8f5015 100644
--- a/kernel/trace/trace_output.h
+++ b/kernel/trace/trace_output.h
@@ -35,6 +35,7 @@ extern enum print_line_t print_event_fields(struct trace_iterator *iter,
 
 extern void trace_event_read_lock(void);
 extern void trace_event_read_unlock(void);
+extern bool trace_event_read_trylock(void);
 extern struct trace_event *ftrace_find_event(int type);
 
 extern enum print_line_t trace_nop_print(struct trace_iterator *iter,
-- 
2.25.1

