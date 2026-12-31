Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686204;
	b=oWXu97NBWjaaeL31wE+8SF8TdAVPGePw4xDIcx5D9eKdfUhqw3S2NOPFdt238jf5gekB
	 +YnBxc9XsPNP5Fskm1qLUh1AatSJ6DpSEJaNsIbF1AKX/RvIJ2CEEmEiT8hypsz0ee49L
	 VS07XZvEOTvEg644+2W2aang7w0TanO0da4C2kS4Erv0dpW2mHB3MeJk2DHr6D2dclvzm
	 BL37ORDCDRQGa+yXAiw/cgJ9Wi8ILIl0cxn+ybfn0Q0h4m1rdYvP2H03E/XvPKKPA8WcB
	 teGRPeRKGQ0ZZ5KoSXJpmgwsEODXSVclbL5o5FCuCb/xWUJEfwitXcEaFnz8Ayou3vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686204;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
	b=Ks1Ww2hx3CjuHTD43Lmokru+X+zmZHdZgt0wCdH9PvTvxAzdFDTBXwvpp+gTnnLadT/x
	 mwht3L7lYIe1YVye51VcSPSIs7arXXVTdIFl05GTR1V4M5rTZDorU9VMGJxk4Qa8TIzMz
	 +clbWkDagGdYXizfxT2QGZahc2h12iIvTh2dp7PLLlcbfdAdPBOhhQvnCsLBTfipFeMfg
	 o7cRxoHvTDuEzzlYDX7Ox7Aazxz4xTD6fE87ZQx1P5YK2VUVhBapnpzoNE2oY9eiR+TS+
	 SYNYOVZIClrt5105SSW5Ye8gJvGQZ+3Bxx+Bo5JefwJLXW2WERqNwFIOdRNfU4rFKVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw;
	arc=none smtp.remote-ip=209.85.215.181
Received: from mail-pg1-f181.google.com (mail-pg1-f181.google.com [209.85.215.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBE29606A684
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:03:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BBE29606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KEr9HSQw
Received: by mail-pg1-f181.google.com with SMTP id 41be03b00d2f7-ce14d974ca7so2121530a12.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:03:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686203; x=1799291003; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=KEr9HSQwG0HJrBZX/i8YoUkEDewzZev4H5F640tnx+37CTkCtC9Eupa82v2UaBKH4e
         sw73v3Bv4QNdj9obEAOOnsN4C0SW3IjobQG7kLZuzERnh25TPIU2F2RQ33l5VE2xlq88
         oi/6cC0w7SiYzdCLfqnbkWOT8JP+e0b5PzGyRgepB9jB2yjZ/Ar87Le3FHZ4bYSxXzHk
         D9BAM+NcngDKubsBHXxTUAdTMAxX1G2zyIYt4iaiZ5W9sIGG106D4lcPtfB3JP0QkVv/
         DQmUNWMTqhyYr0EQW/+N2DkpMBNHvvyjQxRh/58RXh4qWbdRABPfzEAB/O92B3/18D4e
         IgUA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686203; x=1799291003;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fAPX0A8UZyu/vJI9jV1z9bJVpBd/DleRPvnOFxR1MEM=;
        b=sCc05iHaK6cR75/0CkyrosqYsFl6gRK89Ggj40rth2phsTQKr+wmuwDbf1FOyBiJJ1
         pXaUVI/rDYvpQMvWbNasvAxUsW9mIAxJVTS7NOruYxkWkTuJT+R0YoxYUhYNqOc1L6Mq
         JAuUJF+r7gC1U32NONojXpgW4M5XJ5+LvylE2RDPifOmF94l8/beXCUWhQ//ie121K+e
         Buh4C5C60ZG3rdr5khog1QEcdf/O4dqPEqCoJxVUZVeT2opcaZdShJY54RM1tIdl8Bkd
         fOZV34OnmT/yKvEh5gHfe1ng7ikM+RlBR7cCurFIKgfZWc1JZqO+ercU5vKok+Bmqg76
         9yyg==
X-Forwarded-Encrypted: i=1; AL+hErEtt3pypAdBQ4n53El/rORuAf5NahI57zWAVDskbG1IRn+RWlisP4OdHH1Le1n5Wg6mOAfmhhYzjbyRzvMMLengEAM=@vger.kernel.org
X-Gm-Message-State: AB4q+uEtHGvv2yxp2HsuCCHYDNDMrxgE+CHIQSGUlCtsDUgSo6fR7hg9
	LK3/x62Ntj82qWmlCv0zUIoR1MBtEDpiuzhqzPOx8jtUrEdi4jR3IdD8
X-Gm-Gg: AZFdTZfD+3uFoyOi9Vje5TMhv6v7ptsPZvwHL6Mf2MUMLItfwDm2E3idY9DUUi0QPRX
	74VvpZhpgqrrwBtr/B68GvThoHSPnMwY6sVM8xqK1Ls0511f+wQbeMYSE43dk3XWlUsx5OSgGeZ
	fdOdglcL3axbtxj0nkDNgi5IscYpzeJOvX+uEtMmvV28DADIEDwVTre2ReCAOE2kv2Po8G7O/cx
	ApdjnKP0gMlaxOqxEknK6LyE50WCuiJkUKUtc0wt9R/sTnXAmlDqZg4xyd74QSPlU7o38+NWr1X
	PrEbJgCfc4xruJXS8GbtGUR9fD4J58IMjpfMglqKPleWm7kjAXom7F0EnDsXSl3bK6ZXdSsqnhz
	NvRax/50JhnQN7xq5KMnX4ZO6V4mUUFF/ZCY3UDCjaqQ30TJCLAOltvT53p6uJdeIBVFJHnuqlt
	Qv7gOA92nJVN0V1Ua+ecBViyqYcodAkFhUROlW5BdxLGSg5iWXs/6h4qwEoI1z3cprHhL13dJUZ
	nqyYBsN45fiUuQJSSk51lsRuMYovftrxrBxVteqetdaqesx1WEOVf9T7EF8tINHHvEzM9j94CcI
	O+9X0xRaHro5xZ85fxFVC6gPK9LbeNQS1jJF5LG1TzeEcqk/paAH25nEdxnok0o6TWbhOHj0T+x
	dcrVytvAa4Q==
X-Received: by 2002:a05:6a21:8a87:b0:428:329a:5bd0 with SMTP id adf61e73a8af0-430dabefd61mr24921887637.1.1798686202809;
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce4a091b852sm4847823a12.1.2026.12.30.19.03.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:03:22 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	corbet@lwn.net,
	skhan@linuxfoundation.org,
	rdunlap@infradead.org,
	linux-trace-kernel@vger.kernel.org,
	linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Allow disabling events in the bootconfig events list
Date: Thu, 31 Dec 2026 03:03:16 +0000
Message-ID: <20261231030316.481940-1-xqjun0315@gmail.com>
X-Mailer: git-send-email 2.47.3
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

Tracing a subsystem except for one noisy event currently requires
listing the events to enable individually. For example, writing
"sched:*" followed by "!sched:sched_switch" to set_event works, but
using the same entries in ftrace.events leaves sched_switch enabled.

This also makes boot-time tracing behave differently from replaying
the same bootconfig with bconf2ftrace.sh, which appends each entry
to set_event.

Handle a leading ! as set_event does and pass the remaining selector
and the requested state to ftrace_set_clr_event(). Process entries in
order so a later entry can re-enable a previously disabled event.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 under QEMU with lockdep enabled, using:

  ftrace.instance.demo.events = "initcall:*", "!initcall:initcall_start"

The demo instance recorded no initcall_start events and retained all
231 initcall_finish events. A control instance tracing initcall:*
recorded 230 starts and 231 finishes. Also verified re-enabling an
event later in the list and cancelling a pending :mod: entry before
loading trace-events-sample.ko.

 Documentation/trace/boottime-trace.rst | 6 +++++-
 kernel/trace/trace_boot.c              | 7 +++++--
 2 files changed, 10 insertions(+), 3 deletions(-)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..939263b424 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -79,7 +79,11 @@ ftrace.[instance.INSTANCE.]cpumask = CPUMASK
    Set CPUMASK as trace cpu-mask.
 
 ftrace.[instance.INSTANCE.]events = EVENT[, EVENT2[...]]
-   Enable given events on boot. You can use a wild card in EVENT.
+   Process events in order, using the same syntax as ``set_event``.
+   Prefix an event with ``!`` to disable it. For example, to enable all
+   scheduler events except ``sched_switch``::
+
+      ftrace.events = "sched:*", "!sched:sched_switch"
 
 ftrace.[instance.INSTANCE.]tracer = TRACER
    Set TRACER to current tracer on boot. (e.g. function)
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..7578e22da8 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -89,13 +89,16 @@ trace_boot_enable_events(struct trace_array *tr, struct xbc_node *node)
 	const char *p;
 
 	xbc_node_for_each_array_value(node, "events", anode, p) {
+		bool enable = *p != '!';
+
 		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0) {
 			pr_err("String is too long: %s\n", p);
 			continue;
 		}
 
-		if (ftrace_set_clr_event(tr, buf, 1, false) < 0)
-			pr_err("Failed to enable event: %s\n", p);
+		if (ftrace_set_clr_event(tr, buf + !enable, enable, false) < 0)
+			pr_err("Failed to %s event: %s\n",
+			       enable ? "enable" : "disable", p);
 	}
 }
 
