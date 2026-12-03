Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796273935;
	b=AWhcWd8rLZwJzYyPH8z31KM0DJ8jjOeo6wBrAaGJipvc9aRmmLWIJPPja3970bevv290
	 OB0b426cWxEi7RET5KF24vIr7/WncX5jBw4j2tEwcv56MQGoCU0F+0C+UoZnvnKNBBnYa
	 9Z060+o054EFycuaVmbVDYVqVD/4Psat7FSDNFQFz/HJcg4T375a+JdYfip4tPSmo1pUJ
	 tzFNVlaPv5B7qFQ0/hXIdym7uI5G9CSQCQlG8sY5Xd4aIhIakJPOi9sDMDeKxaQU4b2pW
	 2D7uwcMrhBhmjyQKWjVIOvPzujUferqYT1uhnPYnfjeOniExrB+GCg/FjSvar9YXR7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796273935;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
	b=qeY4U7mK+x+N1ZFX+MCSW4QhAJKAzaZijOUcs8n2X6mKyfaMbjK4wSsAocgoQPsDpXGt
	 DJIMp28KiK0XQ3AhcWT3Rjr20bhl9uzOaBA1ajUR17KJMcBAY3v98OJGmC/vd0+zsEqCn
	 jI6C5KRmvXMouneF+H/F4v+0pjr05WVDOoq7V8mqRfkw3UqU1IDSKjNbSlef28zOgjoqA
	 TtGPAzw0xSO79faPYZi7aoBGjYjnQKtXWKjudbmoB1P0ex2sCDik+KsaVOuEMhJ8nBwfI
	 fYxFk9o5mwCs0RKB9MADM9SA+ULOa9Ubjv/5BwfL3Oto5mGaXKWJvXjpbu5d2Y1oCvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHydOy7C;
	arc=none smtp.remote-ip=209.85.214.177
Received: from mail-pl1-f177.google.com (mail-pl1-f177.google.com [209.85.214.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7A7DE606A32C
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 04:58:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7A7DE606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lHydOy7C
Received: by mail-pl1-f177.google.com with SMTP id d9443c01a7336-2f045b921caso80334375ad.3
        for <linux-trace-kernel@vger.kernel.org>; Wed, 02 Dec 2026 20:58:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796273935; x=1796878735; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
        b=lHydOy7CTmaSVYdbgqEsSe5JuyxWFFbFTtdZtc0F6WOdYOoAeGUBWZ6MAteetUhJXW
         gXx+dathINTpDzFjpvLwa6WyrE3cRWIn7ZZIKwQXGVUvouqzVehKCGvA2S164dbkkwhn
         UK4mXpKxfFoA0rGfe7iRo88OjEnwt3zm0rWg3zSY42hGapGGY8oVJs774sM2S0tmxqsB
         oWmMkvKPRb437lsvk2wUggjQIuk0FQR/VVleCPgrC6jBPXDvGgHHHd6kncqti2bAtthF
         ALrrnUIouHXZvbJvaEJ5GqsLxuMrvpiIjhqYjF7F4U1PYheJOSSO/LGEBGBPjR8BryQc
         qr7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796273935; x=1796878735;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=CwEPubGY1h2Dt0luyMdKb6azl4bl+AAsouSEl8wlEFY=;
        b=ZW9OJmkwdo4bsG35kHfNLO5jlpnUmauOA8jmd34w5gopVzhlYI09YZsRb/IcSOJVZF
         SXzmrIM3L3dEdnhqSqrdtMTfU8vb1mEf13pjyqGFOPzR4DVHMtzxKCZYL/h6kme2vnOY
         pL2e3Wv/GBf36drC5klfcFL55EKQxuPlZPu9kbRKqQFaDfmAROqWyQQcoSFCu7SuiEAG
         alJsD5l7ey+xl+TSPXfcT4DYHGT2zu3TzyJg2Bs80qSu4QOnbxQBkqLulZtXfptgNCuQ
         68gAf/Tt1/r765NxRCOrvDbrv+8JS7OWJXTWhq7Egtm/qvbqecok1XKokPKbZu9cgAl9
         uDFg==
X-Forwarded-Encrypted: i=1; AL+hErFwzgJ9yWMBtf22vLkowzNcrmxNb2iTcKRaqtIX4grxiNe9IxwOQT1tFekNXF8/BowFvsm1bfPsvNiRW8h8qFdAMeo=@vger.kernel.org
X-Gm-Message-State: APuU4Z+fKDvIwI99jY7Yfnq/N1Pgm9UbyOku1K9og1FXUQH4HGQW6gYB
	rgIYZ0PEGoPUDp3TIpXNn5JDHfLMcCao2yo8BH/c5RWMtiuFF6elnCTtYidhitWa
X-Gm-Gg: AZFdTZcm1sYrblhubku95P48TdBUmlKp+xkZ/v3v/UL3vqJdTnsWmDmMhr22xOSmaL6
	xenJGupbv5jlz/I+JQN42LGBbvoCAOVoElYV6R2W10yG/2FYUILoU1H/wbXK1MrfzqrTwu7jTe5
	4rPio6c8wwrHNAmy1RP7KDq7QkeLB6GNmEUEPGz+T8sHSSmLW72mK9gJGnvuHYsN3Htnkk4Hb6+
	aNsFYnO33VpQUyjHpITSW3pd1egfxPauWXKTjWpUcRUMom1Rnk+k+YlUyn+CNH90eojy3yIVXGn
	qYHq6X4iSsbfI4ydq3S2mLKIWhhZm4Y+469iQmHGnWX8SS0qFfd1SDmAOQMS/6qjGdcKTS+qB9r
	SLraLqF322x3Bt2BN9nO9jcAaiDRwGt70mwp4D58jLP9dHG5HtnMFdcVX50YtoqDOg1DyTEijrK
	yeQgCtJvUljB5RDfUYOBmy4IlI68Haa8PhnbuGtPPt9VDLrBrHs0tU0gQTwB4/tilk7RMmHyycM
	qLPbQBK98i/f77wjGEHdy/Eg3rFKSfRGxhiafyg8XCKuZKUNI5XsvFGtl0jXVXWTLtozNc0q5Mx
	EbWNXjyALMe/lGwZlLEtsInDpN+JFqcpfiQ2ZCwMyh3moL1bO0HHsyR1/Omk/771GKrEcN4hb1H
	AgCgu+9SkquTe6zQx2SU=
X-Received: by 2002:a17:903:fa5:b0:2f1:7881:8202 with SMTP id d9443c01a7336-2f17881833bmr43046435ad.59.1796273934530;
        Wed, 02 Dec 2026 20:58:54 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f03f1215e2sm213965525ad.63.2026.12.02.20.58.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 02 Dec 2026 20:58:53 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Make event_enable_count_probe() count atomic
Date: Thu,  3 Dec 2026 13:58:44 +0900
Message-ID: <20261203045851.2243395-1-jaewon8868@gmail.com>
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

Concurrent callbacks race on the plain count read and decrement.  This can
lose updates or turn 0 into -1 (unlimited).  Use atomic_long_t and cmpxchg
for the decrement.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 27 +++++++++++++++++++--------
 1 file changed, 19 insertions(+), 8 deletions(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 4722d9a8b222..1cc40213e2a9 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4399,7 +4399,7 @@ EXPORT_SYMBOL_GPL(trace_put_event_file);
 #ifdef CONFIG_DYNAMIC_FTRACE
 struct event_probe_data {
 	struct trace_event_file	*file;
-	unsigned long			count;
+	atomic_long_t		count;
 	int				ref;
 	bool				enable;
 };
@@ -4444,18 +4444,27 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 
 	edata = *pdata;
 
-	if (!edata->count)
+	long count = atomic_long_read(&edata->count);
+
+	if (!count)
 		return;
 
+	/* Make sure we see count before checking event state */
+	smp_rmb();
+
 	/* Skip if the event is in a state we want to switch to */
 	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
 				       &edata->file->flags))
 		return;
 
-	if (edata->count != -1)
-		(edata->count)--;
-
 	update_event_probe(edata);
+
+	if (count != -1) {
+		/* Make sure event state is visible before updating count */
+		smp_wmb();
+
+		atomic_long_cmpxchg(&edata->count, count, count - 1);
+	}
 }
 
 static int
@@ -4480,10 +4489,12 @@ event_enable_print(struct seq_file *m, unsigned long ip,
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
@@ -4652,7 +4663,7 @@ event_enable_func(struct trace_array *tr, struct ftrace_hash *hash,
 		goto out_put;
 
 	data->enable = enable;
-	data->count = count;
+	atomic_long_set(&data->count, count);
 	data->file = file;
 
 	ret = register_ftrace_function_probe(glob, tr, ops, data);
-- 
2.43.0

