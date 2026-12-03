Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796266374;
	b=YY+Lv98j1EgOy8ocWOnzFYxCNIrwAT/7zIctRl4Do/co4um72DyG4nUjGq7AzLjTuQuT
	 2NZxWj1GufhecBydSKlEs5JzlrnSX8846Rw40rLd4MgM9Fxe7HiwL1Dd56m39jQxTt4c6
	 jSrkI757obyrbCdnJMRY/j2YQ7l70HPosaRlkNyTXPO2yLr+e7Jpq+gUV83SKdM9Ydlew
	 VI9ZFVrg4TogF2UmtegHsp8WCSpqUmJ11UqtQr4namhby0gnMVImfQQm95aJXKgfgyf9z
	 o/0bzUzStTca8PqYeBROrYpSLKPl/TjWv31Cng330v3w1d7lNqLQUcST4KUQvmhFosw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796266374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
	b=OHbvYxn6M6mfwNdh1vpqz1+SQdTO9n4FEKl03RgWGTJko3+xVHNnmc0v7/6xYfRfgXyN
	 tRAP1PseoaHBL+aEUTZG9l3yazHk1ZS2oNYkXa6V8Qkoewslr+TlJMGRLWzCHUUj56Yjx
	 pHrDPu+nOcLOVjxBPcFR6rJiRyq1sHkg7qr8i/G+v/VpmF3dEGSvHb0rMCrYUwiLLsbeX
	 Yv5E0Ues9BThXT4GgK2fpYSfQIA574V0FwkjJggucm4wvPNW2T8+qthMAmH+s71T+f8KO
	 rlcB+UGPtwxNURHhk1v0fH4NZaFakC3/fziju0O5o15X/P2VS/SG+oRt3I3XZuVRMUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKH1eQAl;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57245606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 02:52:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57245606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oKH1eQAl
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8ca6a12efd9so5494111b3a.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 18:52:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796266373; x=1796871173; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
        b=oKH1eQAlmA05+aH8Kk8aPS6Ec0mpGYc7yRu6gOZKydkUfSyXQFZtabzbcv3dfT4NYb
         jKlGhir56tKV9hwbXcl5iQLxDy0X1KiZkDJMlcRAQrSJhPQCdbB5oRl6Z86+QZpwHK8i
         j8BQFTiLsBFdvMjCJtA81kXxmdLookG1GV/Q8O7LCqRDKwo7U/pwX6shRHDRdtteRFdI
         97B1lHZ+bufFyz8j2wtZJNv+g7JEFXNY1uKOiwB5jWtj2V+AgupY5HZqb7VhAYWiz1Mo
         h3n2sEw9JwRHAMzHdij1dw/EHhgVRyI6Mb4vByeI7vQrqWtBVjcxvRZbjGWKwY/T5B1j
         5l9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796266373; x=1796871173;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=+SytFZ9R5aUqrIVAYE+kWEG3TiOuJIyk3LUYjl6zoDg=;
        b=v8Xilcr12oJ5PvKxgyEwx34c71MbOWNSahYLCV9u9BQI5YPfnxSSUS1yv7G5+FTx3E
         hJcSZc18A7pcbx0fz/gt8AIMUoxwPslr28GyqqwEAtlx9Bgiqi2baYJG5udk+UIP+zwr
         6FxRwtE3uDZZbEC3xPr2cK7gJb5NrgwaZgqvAMJwTvHGMAAIFYsZqTl+GQXJWcBpIrPc
         0W66BSZldpjWMsPpIe9NUMmiRRXjcvcR57xnVJ3gbmIlsDzb3vx3azsw0ra9xW+A+bry
         Q5wc+DvFPjtPiGGOK+L0kJU0FjoYcXcRKj4CEmBKELqU+1ZWoNFYpspOcK+7fmq4GH0F
         8DjQ==
X-Forwarded-Encrypted: i=1; AL+hErHaOI028B+i1Ot4OuEACYOiUukt9y872ccoeQF4OA8wOB9wiq+iHRilZFYJd+6lUmsiXxVJ15Ds09TZ+oX2WldKLR8=@vger.kernel.org
X-Gm-Message-State: APuU4Z+IVpdI0bmgQqBfaOnYN9+srb+hwgkFcY55d1h3KGfVwiEYFFJF
	Jk2shO0fZfuaILXInngqnxIhS0fWMHS3/44Xre5j5pgIcd1x0jElILOW8A8zuXkW
X-Gm-Gg: AZFdTZdi07XRlXh92St0tAd9FrVxi2bbILsKj6UOp2A5IIfRbQdsJUxWwus4yyUCTg9
	TezUwSYpw832FtlehNkzlng/580klZqgB6Uir9u3v3J8S7UOWQUHTvoFWSgFvotdor75GgI4iHw
	BxUQee3JtUHopUhPW2/KDNejrEtupSE2GfCvJgsGxZLsbB0NoAL2H7g0qgWlbL6UDm01zjwop4g
	j2AGqQ1V2CaXgz5p9HE0cQE8kztTqG5+LwdjzyFQPhPQ11qpYiaaA2TKzcxmWGN41BbmGCXYqm/
	u4Yk30GrW94pbZZ3FVIV8Iq6M0lttKLsXIbMjXROIaraMYS82hLRLGohlX9kLNy6C+62xdEJ7xA
	7iON8qgl5dwT91cZ1Uca8dcd2yW2pwWIo17TjjRFi0pCA+9FhetH1w8p7wJUQARB5TsYMDFHoC6
	cPCD+phVJ3noQiGYfHgVecIdZelOigCPSmsfsSRkpORlHYSSZnqMI1sD0zlcyqqviEvGflz0cPy
	sdgR1i/T2wTRhKA2zCr7H/Wcr9QlrUk7NgUKlffb0cd55ZW/NJNvQDZsLpcuVIyB/Rg0AMjgFLS
	IxGpAGuA1ONJL6cvfgUnMDKFjxfrxxFsCMklxsUb0ZNm778euKVmSVFWQXkqZeEJmXOlE0EolI5
	m1yGMq2lbqanySaQItqM=
X-Received: by 2002:a05:6a00:21d5:b0:86a:c062:8af2 with SMTP id d2e1a72fcca58-8c8792a48f1mr37224337b3a.3.1796266373495;
        Wed, 02 Dec 2026 18:52:53 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c873f16b41sm22845141b3a.56.2026.12.02.18.52.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 18:52:53 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 11:51:46 +0900
Message-ID: <20261203025249.2117813-1-jaewon8868@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Concurrent callbacks race on the plain count read and decrement.  This can
lose updates or turn 0 into -1 (unlimited).  Use atomic64_t and cmpxchg
for the decrement.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 24 +++++++++++++++++-------
 1 file changed, 17 insertions(+), 7 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..a9528c4bdd8f 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,7 +4399,7 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic64_t			count;
 	int				ref;
 	bool				enable;
 };
@@ -4444,7 +4444,7 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	if (!atomic64_read(&edata->count))
 		return;
 
 	/* Skip if the event is in a state we want to switch to */
@@ -4452,8 +4452,16 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 				       &edata->file->flags))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
+	for (;;) {
+		s64 count = atomic64_read(&edata->count);
+
+		if (!count)
+			return;
+		if (count == -1)
+			break;
+		if (atomic64_cmpxchg(&edata->count, count, count - 1) == count)
+			break;
+	}
 
 	update_event_probe(edata);
 }
@@ -4480,10 +4488,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
 		   edata->file->event_call->class->system,
 		   trace_event_name(edata->file->event_call));
 
-	if (edata->count == -1)
+	s64 count = atomic64_read(&edata->count);
+
+	if (count == -1)
 		seq_puts(m, ":unlimited\n");
 	else
-		seq_printf(m, ":count=%ld\n", edata->count);
+		seq_printf(m, ":count=%lld\n", count);
 
 	return 0;
 }
@@ -4652,7 +4662,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic64_set(&data->count, count == -1UL ? -1 : (s64)count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

