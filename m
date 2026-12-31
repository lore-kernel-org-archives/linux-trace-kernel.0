Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686415;
	b=GKfTDCP3Tf2kU91YYTLz/DDA54PRrjMxFN3IuWCXMg4a6rGIltpWbYjNmRO8ac/xX692
	 WLOim9b5xpA+z19tJ2XwfZ+ilVvF3btmon/nF704F8EoSARpyYRGy9SC798zkcOiUtQ6M
	 I0RnpT3WAeCUD/5hev5IjDDh21IA9vZNF2zX3uV+eUZinH+raf8yPi6hbVPB10UvA0dEx
	 +WXiSYl3F4sQw33WAjXZkEfPoL2uq/O/xO+Rooql9DCfRPH6kF2tEqJ0eiX2dnXOfKiXt
	 2LHy1HrMKUVtWTaoSCnBdWYB6N3P/8mMlP7JDtzNdkkrr/MPzb8jc20yU8dv7NfZ8zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686415;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
	b=ZJAoy+Gz1957iAuN/v4W5fMEJgTsVXvOP8Y/FiGOB39QaMN0Bl828X8tiCVnoo2fwhIw
	 BcdRQxsP0b0M9wcPF83iLth50Kwy2KeezYHjNqdwTyu2BpUOWt86GOQfFtWb/Nex7QlHZ
	 BOBjI2a48D0lHejM4m7zFdGYE8giQdVGK190MkETonZgQWvjo4HwkhbtQYSSD+WBUFv5O
	 LhttgmN7QDIoUgrBsz1LcOJr/Akful2JBK4sbfyAFFfPqjCYa2xEA5igNdV5MJYk02NxX
	 V2iyaYFM7OvZm9wxSisb4k+9jAlpsxFCiL7rrrU0M0TdYljfDsLlDSK/RxV+9xL3eHQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="spTt3/JR";
	arc=none smtp.remote-ip=209.85.215.178
Received: from mail-pg1-f178.google.com (mail-pg1-f178.google.com [209.85.215.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BDDF606A31F
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:06:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BDDF606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=spTt3/JR
Received: by mail-pg1-f178.google.com with SMTP id 41be03b00d2f7-ce1d4b727daso4124825a12.1
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:06:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686414; x=1799291214; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
        b=spTt3/JRqdu1zaMumfL+N0o6HnVlawUyRWnCneIv/rTjCm8uAs0Sqehe04VXsVW/KC
         BMMvsE3M6ndrTBbcNRktqVdCYO7VJB+QiRBWoPShpzYCgLPhlXCNZ4/mDl7PB1byKR+F
         D7FeT79EuFy28Ogx0W/gEAB033+qCeFcG7TOQpK+KljFvlMcz1be75QBe1QwomKFuVTs
         RmL+w65rLfUh9skughr6IaBiC0a7HzTTeASJ6mEuqQve18fUZ8zKyH+LrEmcZx+L6tBP
         IyXk4orPP9ENsMWeEBHUQwN/RvMCdW/TNroCp6cjF2wRObhDrMGWIWvAeKnlX0E644R3
         pB9w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686414; x=1799291214;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SelO2LCDlRX8LuQlGikeVh2aG0HC8/XgTqhhE7P7U+Q=;
        b=idMw0CDNImojpzLr3fhnvOwtpgf85rC9f3KpoZB0zUgiHuG4hwEMO4zsa9aDsMv/KZ
         EiI2ai5uyNa8YiECqdLKxxWhms6GlrGLt6KZiF5pEfWxvSwzOqYFTJLcpzV/SdZsfTVt
         Sc4fNhtc4Gj/rSxYBtwenTpn/ebRaG9P9yKdzt8nCTgb2R/f+pgT71UVWrILn/EF3RPS
         i88G5RU6cpxFECProkGqtrn0Nxay9O5S5npss1l9jHYrD8wITh910jCHdGA66cKljsIt
         M3X69mMHA8pr7dA9UD9jXv5gdtvfekg/XCrveW86xghDOcQ9fqi2qcms7KVJU4qC5NSc
         WuOA==
X-Forwarded-Encrypted: i=1; AL+hErF1zt8ReOzaa6SgVfwL2Bp0U2L/4cIYrAKr0PO9WBwqL4L+/S53TODSJAjELt9zecWpdmX45YlOyu8P+pNri1Uszec=@vger.kernel.org
X-Gm-Message-State: AB4q+uFAkq8sL/ZOlrZxPW5QYYK16UffJaziyz2tWLkYcMmuZNnrQC1t
	lnvfKjP2sxO5jgNLvVmdtAxFpMB6ExEm+4ORFgbMi+okbIyxm1yGF53/
X-Gm-Gg: AZFdTZcDLEU3AHodtNMcGAdWCjbpe5yO6MBN4AibLgmxvDKA3G3BVIMJmU3UVZvmKMf
	qI9xhuYeHfwA60m/Yuz7Dj7h+ix3os33SJYF/igF/rT17eJZss7Y5+0BH1/yozcDTvw0TIt/YMv
	qDwN7ITTZCnGbubI6njXdv0NCyluLTREGaq/LT8rb79SuP+oOILdbWa5/WObP8uV3+Chdz3+bRV
	+umcorF4Tb/yvocL8wtwDsOl4eDe1pkzQ19DmoUMvpxFdcWaLS7J5D9vXuZBlI+5Xpl14ybyGJd
	HBBzmWrdtzFl53AVlRmoaqYIWZAgymMnHoXqzZLaYcBM9QYRgH3N2d3CjmI7Tzde7ccYqfopQG2
	TtHQz25Y+G9grAvTlB3Pxg3puj+Ku3vI5mx97kcpYuauO/3MLgfVHPNOaTURDiKo8b/6T0Ctfwx
	3fyvQf3rgrzIMkVhG/PgchFlHqNjfe+4y433Q5V37xubUdk97ncAdoJuiOX/UZfbn+Gl761XBih
	a84mafl0GKmmClWHUnwo90ODIR4HQbclKY+V5e/661olTZi+a6aKGY9CuxZ2WOqwKW2WoPhagQ2
	9eW9JleDcxH4IE61T/Ue1w4U/qG9fxc18pO6QkOyP6TOIdPfQzr6XUygh/EYX2/s
X-Received: by 2002:a05:6a20:a125:b0:424:f94b:5067 with SMTP id adf61e73a8af0-430dda1bd40mr16771736637.26.1798686414321;
        Wed, 30 Dec 2026 19:06:54 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d361551sm24677226a12.30.2026.12.30.19.06.52
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:06:54 -0800 (PST)
From: Qijun Xie <xqjun0315@gmail.com>
To: rostedt@goodmis.org,
	mhiramat@kernel.org
Cc: mathieu.desnoyers@efficios.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing/boot: Support longer per-event filters in bootconfig
Date: Thu, 31 Dec 2026 03:06:49 +0000
Message-ID: <20261231030649.509029-1-xqjun0315@gmail.com>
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

A sched_switch filter that ORs together 16 tests of the form
"prev_pid == 30001" takes 332 bytes. It works when written to the
tracefs filter file, but exceeds the 256-byte buffer used to copy
per-event filters from bootconfig. With the event's enable key set,
boot-time tracing then records all context switches instead of just
those of interest.

Accept filters shorter than PAGE_SIZE, as event_filter_write() does.
Give apply_event_filter() a writable copy sized to the expression since
it can modify the string in place. This keeps the stack buffer used for
other event options small.

Tested with sched_switch on x86-64 under QEMU. The 332-byte filter
read back intact and a separate instance recorded only switches matching
its own filter. On a 4 KiB page kernel, 255-, 256- and 4095-byte filters
were accepted and a 4096-byte filter was rejected.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
 kernel/trace/trace_boot.c | 13 ++++++++++---
 1 file changed, 10 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..b2bba8888f 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -580,8 +580,15 @@ trace_boot_init_one_event(struct trace_array *tr, struct xbc_node *gnode,
 	p = xbc_node_find_value(enode, "filter", NULL);
 	if (p && *p != '\0') {
-		if (strscpy(buf, p, ARRAY_SIZE(buf)) < 0)
+		size_t len = strlen(p);
+
+		if (len >= PAGE_SIZE) {
 			pr_err("filter string is too long: %s\n", p);
-		else if (apply_event_filter(file, buf) < 0)
-			pr_err("Failed to apply filter: %s\n", buf);
+		} else {
+			char *filter = kmemdup_nul(p, len, GFP_KERNEL);
+
+			if (!filter || apply_event_filter(file, filter) < 0)
+				pr_err("Failed to apply filter: %s\n", p);
+			kfree(filter);
+		}
 	}
 
