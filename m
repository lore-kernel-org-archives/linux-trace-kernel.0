Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796303697;
	b=T3qLscgqIl9QWdPjdkDtd94coIgbd6MCCkBtJRfsfBP9uQpXnOyGRWo7ADlBtR83i9hi
	 wJAh5jF5bbhDiss1Mi3lGAWG9QgAVXmwxP//CfTBvl+Vq4cPMuZd59+IdsEDn76VQ4ddu
	 IaZR0HMsqOu6T12RowrIWbZtpkaVgtkuD0gFWImKyRjbtQEJvt3arcAj2FQmXTE0itP+t
	 WHSVPIP9q4YKKDXOAefMxPirRZmXXZAt6QYuQEDaysxllRqovIdHdxfR4GJOEQn/Y9rtV
	 kIw8BTF7CH38m6r4Zq9FoGloIR+SWoWfGSzVGFsqGIvNVjFDilGMRPnbDpXDOj4ZOQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796303697;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
	b=Fd+h8GHKqm8p0VD/MdVmxw6YkmpKGt7d2TYBSONdHpfPP/GLzEd117FG68aqJ4ndRBuF
	 S/gRHDRvoaFEJAhvV+7ynuJYkTFRJ8UuiUOgcOeukg8vTK07zwmfTM9Ab+n0/rgv67rOF
	 BRd6zTKwsfm6xZWh0mbnarsVBrJFZImcjTyQ9nOIoVneJdWGjWZ6/HDqz4tl92rgAZbVw
	 pJQUcao9pgNnTCu8fXzMTDuFohYJQ3g4MvCOKcgdkxVZsFsoDJsJSr1QUoCLob5elIxU6
	 JqoCzNe9XpK4jiZBkcdeHHNHrC43jn6u6c6GkDbKHa9OyEI42sYCFYvvcch2z9/SePg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snGsMGK0;
	arc=none smtp.remote-ip=209.85.215.182
Received: from mail-pg1-f182.google.com (mail-pg1-f182.google.com [209.85.215.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88710606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 13:14:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88710606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=snGsMGK0
Received: by mail-pg1-f182.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso6296426a12.3
        for <linux-trace-kernel@vger.kernel.org>; Thu, 03 Dec 2026 05:14:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796303697; x=1796908497; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
        b=snGsMGK0W8ClKd0eOmnpXVXFdaFGXCubsLefGWsiGhfDS0A/zQ5ez9jbDX3pKY1Zdt
         OOGSPnO3l4kHGljn3BnomxOkXlAOsurA38BiQisNU0+c1Rphm8ohZ+IeQ3CENu4nYjlK
         HcNPRZC3z0RCcsx2YxBHR/lW8RCBJI/f9lS7YvBCUINBCN7EwfFY1RyK/vJL/FuhnNg+
         xLpgiV41F8/2oWm9EsbKCJUbMwVruMIKSlm0EsPH9RQL3shKH4A7ax3UQMOA1cxGjbM+
         iR9LfXRHIOVQFAol5rEa3QOCuSbL1z2zMtfQq9tRhhiobOT8TJseFhd9fR9c41HhHB3L
         y7DQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796303697; x=1796908497;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=U5+Rmm35TNWaVIJDEgPqlNLwXPzMo9j2HugaFsI/jGA=;
        b=P+elvHMtewyzIgYAJB0IeMpMu6NxrkXl9V10SnOOjN+VSUN9aV95nUKUckIifxgFej
         257Ip/FgKH3ggRCCjS3lrcqutgiYmk+90NvxUQcFMWguPrt+pRWq2l35ZX6nK1dRYchR
         jEK9Z+k92kqav7dLIVCuA3wtWdhtc4GFFbHuTGkLlBtthjRU2wH0238zteC9lijHFNMz
         s9IOm+NK8L5seVH9usqzRzhBAgmcSeBJA/tt0A5Ang/bnt8PEVvDiK4uDWF724/EoHCt
         jJxph/0OL1SXh7orrB/9ejex5j3Oy41rJ5qlN/BljKKF0nrkS5pE7PNz+S3auRvTJRtb
         XkPQ==
X-Forwarded-Encrypted: i=1; AL+hErFY57sqXNuBnNaAbwg2uidpPY/aa5m16Df/UJN6ZZs10CnDO4qKVybwiyWjuwRgFhI6s8bcV7nG33CFRWTTPSYO/XI=@vger.kernel.org
X-Gm-Message-State: APuU4Z/46qtFjVMyy44Dte+U2XLw8dZj4hh1T7A3yM/3Hx+F7mlanv5a
	qjY0BVx+FvFst/TaW/O4kX8Hg8cQhLBS5DO5I0CWDi42ueOmadyaeRCu
X-Gm-Gg: AZFdTZfbQUfUBFoGdnxK+y8Xz+hQfpQb45E6uqqtYDVvAac1hqmChGpbKE6bMQ8E0xU
	cOXGx5O1gpZg5ILaSNYP36JcxwY1kaqjz2tMXXh47nbNsDJ9DBvMqCkyaOqfYwJ8QsV3UEiPkt1
	I3I6BeYeLnIxyOfkws7UtThXHq0QXvAxmRn7UnVN/uYj5kDFtGyCciY0iaIBSwfd4gBvh2bpa8m
	zGZqZh1TrwesqdMm8PJPd1TRpGl4ry60WCqvAG2akFg05T6Fm3Tv+PRpZifYYLkKZwiDaVevnB+
	QgrZQgO6zPwZCQNTDqXlDP8kVDD5Qew6h2YyogsMO0H014/T8rB2135EJM8CNAmEJePKqYKkkJX
	HGxKCk9g4OxUIg1MZ5cR068+Frl/ACzYZffYNMAGzlCAEP2iiY0JXI0jheVpggf8VteIygr3uzi
	AJr2exztmStyg5/J05u8RW+z9VYxKxawmeoISiPDHXPCs8sU1iy6bs28NzHa02V29BqVjrs7rSD
	KU7le0LA6XF4t+KwSd8h20l0XBdfLgRe3MCgrbArjLVIn+/dq6oYzf+jCMoEotpK3qvGONMsSha
	dTOtlpdXA8v/lSfUE0vzKG2P2QZQwhqNZx+6VSdS93u0Cv+5CMXGmG6d2Gw0M0+RGHPQaCtgtY8
	ngCS/uxozl00u0IEf5dG/
X-Received: by 2002:a17:90b:4a06:b0:3a4:9dd7:296f with SMTP id 98e67ed59e1d1-3b41caec8a1mr42430748a91.40.1796303696643;
        Thu, 03 Dec 2026 05:14:56 -0800 (PST)
Received: from localhost ([182.216.53.174])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d10d11sm4393590a91.6.2026.12.03.05.14.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 05:14:56 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 22:14:15 +0900
Message-ID: <20261203131451.2470625-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261203025249.2117813-1-jaewon8868@gmail.com>
References: <20261203025249.2117813-1-jaewon8868@gmail.com>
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

event_enable_count_probe() can run concurrently on multiple CPUs.  Its
plain count read and decrement race with each other, which can lose
updates or turn 0 into -1 (unlimited).  KCSAN reports both the read and
the decrement in this callback.

Use atomic_long_t and claim the state transition with test_and_clear_bit()/
test_and_set_bit().  Only the CPU that actually flips the bit proceeds to
decrement count; others skip.  Retry cmpxchg on contention to avoid lost
decrements.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 43 +++++++++++++++++++++++++------------
 1 file changed, 29 insertions(+), 14 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..4e5f715364a2 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,17 +4399,19 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic_long_t		count;
 	int				ref;
 	bool				enable;
 };
 
-static void update_event_probe(struct event_probe_data *data)
+static bool update_event_probe(struct event_probe_data *data)
 {
 	if (data->enable)
-		clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &data->file->flags);
+		return test_and_clear_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+					 &data->file->flags);
 	else
-		set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT, &data->file->flags);
+		return !test_and_set_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+					&data->file->flags);
 }
 
 static void notrace
@@ -4437,6 +4439,7 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 	struct ftrace_func_mapper *mapper = data;
 	struct event_probe_data *edata;
 	void **pdata;
+	long count;
 
 	pdata = ftrace_func_mapper_find_ip(mapper, ip);
 	if (!pdata || !*pdata)
@@ -4444,18 +4447,28 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	count = atomic_long_read(&edata->count);
+	if (!count)
 		return;
 
-	/* Skip if the event is in a state we want to switch to */
-	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
-				       &edata->file->flags))
+	/* Make sure we see count before claiming the state transition */
+	smp_rmb();
+
+	/* Atomically claim the state transition; skip if already there */
+	if (!update_event_probe(edata))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
+	if (count != -1) {
+		/* Retry on contention so a failed cmpxchg does not lose a decrement */
+		for (;;) {
+			long old = atomic_long_cmpxchg(&edata->count, count,
+						      count - 1);
 
-	update_event_probe(edata);
+			if (old == count || old <= 0)
+				break;
+			count = old;
+		}
+	}
 }
 
 static int
@@ -4480,10 +4493,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
 		   edata->file->event_call->class->system,
 		   trace_event_name(edata->file->event_call));
 
-	if (edata->count == -1)
+	long count = atomic_long_read(&edata->count);
+
+	if (count == -1)
 		seq_puts(m, ":unlimited\n");
 	else
-		seq_printf(m, ":count=%ld\n", edata->count);
+		seq_printf(m, ":count=%ld\n", count);
 
 	return 0;
 }
@@ -4652,7 +4667,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic_long_set(&data->count, count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

