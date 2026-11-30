Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796014979;
	b=SxutIFaAQ6D68MOQ78vVvqajklgemTsdo6INQSWRXLqg2dKf2sHwHexy3RwD0U65e6qB
	 OmobWxugxtMjToOzVeB5XjBQivcFRHXxU9QrejU3bn4xPfNPAvgaxPoFG79/WerOBf9hC
	 wA1paDFXTgHyFv68PtHQy7y52syBelvSqi92iKZCT2ZvNcNIMJhDk2cekL7LAlWEaPWbo
	 wEhiSWAGsgUCy7DxCJOoqcxlFc9jRJey1zO4koy5/VpSUHt0X0NLlbFywTC2g3wZS2Zh7
	 pJnjFwylx91peBRBB5Ufkz5M6HcsWNER8QgUoYKKzmZAwhmDcL4wvyeMRNhhVxO5ieg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796014979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
	b=mX6R2Hg7Cw8N0bO4Dz4xLFlH5q+c//lZEFki1i+NTliTTrvmiIUAGCK+9K5+tBEQj4f2
	 Uc/qoq7n7XYyTzHAfULPRTF325cs5O3fKFuLy2Zlnqe1Md33tI6tN0ac0TNN7mEnijfYx
	 DxVy6ZWikE3Md8ufsFwITA1so7tvScr7GM1eyWGz6sfc0cOEGSyTKWIW9doFWa78gqqey
	 Cpi1p8Er1XhsXHIRHBbYqzjIyUZ8mRmPBRUR4TjJmmQDI5qRPaLZyFu+QCHABIKDjbiiB
	 hMLPEUdsmlNzKVa9ZqZEnfqLJdwUvabU4BfgVmZt0pPVbzKpFvAWXnizdZW8PwhCSBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va8ZUQ1S;
	arc=none smtp.remote-ip=74.125.82.178
Received: from mail-dy1-f178.google.com (mail-dy1-f178.google.com [74.125.82.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 122EA606A31C
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 05:02:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 122EA606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Va8ZUQ1S
Received: by mail-dy1-f178.google.com with SMTP id 5a478bee46e88-385d8a00598so17205285eec.1
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 21:02:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796014978; x=1796619778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
        b=Va8ZUQ1SXzf+JIUx2HHozgWYZSnvYbkf8vLKqWog38O2qJg+TuVvUexrJU6YtfKYwe
         +Q5YXMqtKrAZdhKv7MhkFXg0BPqZsZ60uCccbvTrkM7sOEYqvPMM1zIW71OEagARVwLU
         g5sgmxnuult4X+44Pt99xo4vO2S68PdgiMwloUwl4RnoOXf5CP8uqeW44myGu9ME+YFu
         vqiZ0NwhmUUrsVTjg5f2RaaRoB2WUVmS5T4xQYxEy38+XgL6cJCkVtQRCSDnnNp2BHCI
         lzUXFgH7jMb7FKE3RzXsWiT6Wa4AN9TKiT/YtghvREySRiK0umMVR9/TxQMpde/MVJmK
         OzRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796014978; x=1796619778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ab3yMvTd+Qq4SItjPTOd5I+zoqWouuyvcR55XPiF0es=;
        b=CPtM55sdeyaqjGA45UZwvR7VAOS54HLaw60zpcKbbH4tP4mTgznDGD3siVJPpBoxA5
         70ZP2SB4zc2otNHn/2PeL201lUCdkVTv5mGeTIUi/2YOzB8886ceM6znVjtV3wnxlt9u
         n9l1JVStyTAstjme5ok43Dmlq06zrabavd4udHfaRIBGKMLZ0EdYkRit9RwTUKvIg0eB
         An0SpL0hn8FonFdpGxSEb7BRKHZDp7bFzQrU3R58o5GnlZ7BnAvROX/UQe/nI1hOFRfL
         Pc5dtqStX3T5b0tYQr74ATPn6wFUD2b8dLIkdrky+i6Tat2ggwY/Ar6abGPEm0sOFDro
         QORw==
X-Forwarded-Encrypted: i=1; AL+hErGM3emdfB2/bT2BYicmSeqR37JfZLf8MvMI26LuvnQSEIZIlHT9spibg+RC1IgJp25/IlN9HKkktPiaRPXPANak43E=@vger.kernel.org
X-Gm-Message-State: APuU4Z+z5QZXzAg2ZKsXKQ4ApxPP269ZLD0FCIO1wFjT3020pkbN7pY6
	bXvEC6Bj20xeuqI7378H0/VSoXEUPMwlhlxBPlBhypWQFxP7FqiF4CwnM6zi9MLF
X-Gm-Gg: AZFdTZe8TiLGXxXklusZA+mCug5vIpdRuZIZKGE9OK8SdqvfH7u7eyJUtsnbMAraQ3W
	xSezOMkUkGYqQyQby33Qsir4/mUCwKGQF4Bb/3Q97MUQd2B9dMykA0UTw9YSRHKn/hmbgELR5JD
	ivMI118QhTDSJy0ImP+Q3Q9BDcy22NOaXtmBCCJ2oy5SAy10Z6DhteZm6CGrfRZ0XtWEfUkwwsY
	UPvRwD3+BAFzR7b/b3lDHbOqBejOXqAvVEx1q2lHgM7m+lsB3MmEba++T7z9mZgbnwquGVeswmm
	mseIwaoUMf95aBUkP0NCu/xGBx29tql9DySWeYhjelQyPpkbNpOGfXv++2h8AtxyNZ95Ngt7Ohk
	CqfDSswBWifOCgNuV/bmXMguqtjlJp0XmecZu8QIW/Cu952gBCp+8m1C3mnccC92x9R7BlGWWZ7
	OUjrdL4O63CHvSgl5vqlfe+GsZ4RZo6Zf+76aULTW4eO8+tMN7WzHsm/Iu2ygkih8jM/yLvgKw3
	9C8KLmqv79KhS5/8fcCaPfuD2yYos3C3hSJaAn8OROVF+eL2YZTTWAFpcFSbGPn8dcGr4YQh2TX
	KUoPo6VAiAkzyt+QM05yaYRgFb7gdtSSDEFYuL/JsiWB/DSDnS7SX2Ddb5MpwelosgYfelyIJ7X
	68WQJB/ikvmJYnFSY8MY=
X-Received: by 2002:a05:693c:88d4:20b0:386:a8de:2bfc with SMTP id 5a478bee46e88-386a8de2f67mr23917237eec.6.1796014978018;
        Sun, 29 Nov 2026 21:02:58 -0800 (PST)
Received: from localhost ([211.249.71.105])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-385677c371esm95082531eec.23.2026.11.29.21.02.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:02:57 -0800 (PST)
From: Jaewon Jung <jaewon8868@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>
Cc: linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Use test_bit() in event_enable_count_probe()
Date: Mon, 30 Nov 2026 14:02:02 +0900
Message-ID: <20261130050252.1182166-1-jaewon8868@gmail.com>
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

The ftrace callback reads SOFT_DISABLED without event_mutex while
update_event_probe() updates it with set_bit()/clear_bit().  Use test_bit()
for the lockless read.

Fixes: 3cd715de2611 ("tracing: Add function probe triggers to enable/disable events")
Signed-off-by: Jaewon Jung <jaewon8868@gmail.com>
---
 kernel/trace/trace_events.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 394d7cde1a70..ab4950c497f2 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4353,7 +4353,8 @@ event_enable_count_probe(unsigned long ip, unsigned long parent_ip,
 		return;
 
 	/* Skip if the event is in a state we want to switch to */
-	if (edata->enable == !(edata->file->flags & EVENT_FILE_FL_SOFT_DISABLED))
+	if (edata->enable == !test_bit(EVENT_FILE_FL_SOFT_DISABLED_BIT,
+				       &edata->file->flags))
 		return;
 
 	if (edata->count != -1)
-- 
2.43.0

