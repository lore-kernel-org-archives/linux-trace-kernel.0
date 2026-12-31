Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798686418;
	b=ee/VzRnk8J5VpvhyhOneCKv8vfuxs4V+HM4VSAx+L9KyFE7J6g2gyDLuGhi94X4/jEpO
	 8pBUChQNGF+jnHop2sTTLzM99m1a1TRFbRxdieM7616g48PMUefIKKj0Pu6671uYCMt56
	 44lc9wUuMiX+QCB3HFrXxn/8BbILtKlRsClL19/UIpDrRAiQaH/zcZU45iiDFSbbcRwWs
	 VhtWR1Zi/UkiecwTty7EoovS0abgouTMdOt54gnGhbPqeit04T/DG+IsH92fTpWtQyKup
	 vfLOZRaqmN0foXRLBnRaCpoC9c0Zg6bIscL/LHo+ju6xZTOtWHtJQXc+offkJRg2cnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798686418;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
	b=eDKO/7oX4t0FH4IwVgN9mjEtmKXXP/ugY0oGUe+m30VlyDuHCkG2XWUai5aiK9v79dTe
	 FJHAivUnRruT6lz8hzoZk0wsG4Ti1l99J7Goo/mVE8Lu1v1GF67l0OTscdKx35D3L3BUS
	 wWEfcFDvjeVP3H1JzFsEeJKvbKIIfEa7IRR41The1Id/y3ym6azDlkR+3ojwhWksU+/Pm
	 b8lPLogxeQC4d8rDHZfm27q6gs1eZnzOOQa9b/a3kEiXDhtnQ7UtC7t2ccy8/ZmWGmnbT
	 t3iU5o9KtIdgMDK0X3qp6TsGVdboH6GMHMc2ZfCDR8fQMO4xWupVO5TXxEy1OmQc3HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751B6606A690
	for <linux-trace-kernel@vger.kernel.org>; Thu, 31 Dec 2026 03:06:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 751B6606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oK96kVrC
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8f29820c39fso2479844b3a.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 19:06:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798686417; x=1799291217; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=oK96kVrCUELgAXN+5Fb6pUBrolSDUqU6H7KSgFJf86QuKsXeBtDNzyp6IG107c+e/Q
         kPN3LxZUfrZHfXgqFsMzYvzldL2l4XIEswjG0v24oFiGUt8XXzfQnY7t+SjjsFbj5tID
         Og6fZ5wPHfiahAbv4cyn+WPN1E+h4j40AkaJ8/5qG3HeQ4JK0UkR2vv5NPvVnXKQeL/h
         +w45O6Aybiksfgg5J+MT2pzzXbGEmuSKSZ7ua36KFrFq5jwuLq7Ww8wRWWfhRREA0zbM
         iKALPv7WnzzuqGUTG0vn4HS029sVdDVIPHJaNwW6i4PgjYVYKTz1Hior+KqUYcPKS3LV
         MDnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798686417; x=1799291217;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Gb3td6mpJZFxUqpzjZQc2nevK5FoM1vMoK96FA61PZ4=;
        b=c1Wzf41N+FcUfL7Qc4Y/6pP3O7qWUxBcMZDVjWcpmUNHkqwgdabJhAMSTkZ7HM8odZ
         T6MtcRz8qeL0TyhC3IkajJ7+Yre2/dKJUxcLbc877s+LkwyFIHbopGtS+Q9rgmARcvzM
         Yag1VjmJyKFa71C5suDSjg+gS/GZCpsWKOiUw6p1RPFLyWojrmU4kMKBKlmxnU2ZPD12
         x//ZX311DUZXywAza5MmJEsV/aYrmoqT7AC9+LKiRSLOu7VcwYPFRqVhfLW+pPNenzEG
         aZeZgDBeGhe5vxXy7c6bZVQoirTOz0mZ75GZpKSu86GiE+gavKUToZgAoHNNdgORzumZ
         YpOg==
X-Forwarded-Encrypted: i=1; AL+hErEsODnlyfZyK2GOlxbsW/z2tmGIBNO4FGuJP1b0HNg9kwf+JclvVCE2LkNiwBIhYM3HiKXczLAkOKYK1t/4cwn+8CM=@vger.kernel.org
X-Gm-Message-State: AB4q+uE4b6wdSQoRUOA0GH6uVFm5cvodZJP3ZhV6vty9z1QvcCoYZKcw
	2P9hjmd5fAwpNiz1URiJFKA6m6CpIM0vPQewCCExEXSlWnu7zp3ehRnO
X-Gm-Gg: AZFdTZejMd8212wNOqwY2uopRHvBWU4O3W9G2n7NoH4noaZZNdvF/07g86A+6zcR80a
	qEv7ajekXTXcfMrfCqyp5DAowRDbx2D5/QxvMtESICkSH7/4F5iGdHOBEsAm9VU+jXWd6L1FtYE
	5nWU/RLc6Ui9izl0XvwSx26J6BFbN0g1Yy5TcygJrfJo1DZuIKgpFS5rPAvGj7qDyxKzqi3HiPG
	h9Ipry525MOyr/cxHb7kLc1TKtZ1ER6ZsTEbcF6iyAWcqUqJsvOhU7XMpxklHLBKEPpvFZzEC0N
	1XOKnsUVx9qGoS4KhQUjodKItswZk3LtBTHaV/ISLhYpJS0q3Xh3mBecmiGY4cur9YCazXmJEOk
	W2M/ZUEGKhrp2qNdvc94VUEiT/kTq17vObKCkaDt+2vVbeVgXm1Bq2mIJ17wts1X7kXm4u+UKr4
	LSHqzIA9OtCg4mj389yeWcSFqreY7p8dvB4VCwVcBL1yM9vD7Qf6khWsiBOIsi4bUd3n2gcsjYX
	y4iDKK1lAjQrZavf9IGr/LUhVM7yAjmaRhmCZ44t9plSiEDaYN8IO9qUtDSbtY/ujMnIOo17j3w
	HOvR+IabHaFNvlfpGyrqEXf9fEk/ys5SfIAyqcUR1gSmFYyfg3abv8v+TCIAClNt
X-Received: by 2002:a05:6a00:3d0b:b0:8f2:2d0a:c739 with SMTP id d2e1a72fcca58-8f274c655e4mr24211482b3a.13.1798686416594;
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
Received: from localhost.localdomain ([112.10.199.210])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628eef4sm25741952b3a.46.2026.12.30.19.06.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 19:06:56 -0800 (PST)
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
Subject: [PATCH] tracing/boot: Support nohitcount in boot-time histograms
Date: Thu, 31 Dec 2026 03:06:51 +0000
Message-ID: <20261231030651.509145-1-xqjun0315@gmail.com>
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

A histogram that shows hitcount.percent also displays the raw hit
count by default. To hide that column at boot, users currently have
to write the entire trigger as an actions string instead of using
the structured histogram options.

Pass the nohitcount flag through to the histogram parser so that,
for example, the following reports just the percentage per PID:

  ftrace.event.sched.sched_switch.hist {
      keys = next_pid
      values = hitcount.percent
      nohitcount
  }

Let the histogram parser reject requests that would leave no value
to display. Emit the same flag in bconf2ftrace.sh when replaying the
configuration through tracefs.

Made with an AI coding assistant, reviewed by the submitter.

Signed-off-by: Qijun Xie <xqjun0315@gmail.com>
---
Tested on x86-64 QEMU with sched_switch histograms. Compared structured
options with a raw trigger, checked numbered and paused histograms, and
replayed the command emitted by bconf2ftrace.sh through tracefs. A raw
hitcount alone with nohitcount was rejected as expected.

 Documentation/trace/boottime-trace.rst   | 4 ++++
 kernel/trace/trace_boot.c                | 5 +++++
 tools/bootconfig/scripts/bconf2ftrace.sh | 3 +++
 3 files changed, 12 insertions(+)

diff --git a/Documentation/trace/boottime-trace.rst b/Documentation/trace/boottime-trace.rst
index b366559bb1..d91fa8e849 100644
--- a/Documentation/trace/boottime-trace.rst
+++ b/Documentation/trace/boottime-trace.rst
@@ -154,4 +154,8 @@ ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]values = VAL1[, VAL2[...]]
   Set histogram value parameters.
 
+ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]nohitcount
+  Hide the raw hitcount column. Specify at least one value other than
+  the raw hitcount, for example ``values = hitcount.percent``.
+
 ftrace.[instance.INSTANCE.]event.GROUP.EVENT.hist.[N.]sort = SORT1[, SORT2[...]]
   Set histogram sort parameter options.
diff --git a/kernel/trace/trace_boot.c b/kernel/trace/trace_boot.c
index 2517759e79..c65c236ddd 100644
--- a/kernel/trace/trace_boot.c
+++ b/kernel/trace/trace_boot.c
@@ -416,4 +416,5 @@ trace_boot_hist_add_handlers(struct xbc_node *hnode, char **bufp,
  *	keys = <KEY>[,...]
  *	values = <VAL>[,...]
+ *	nohitcount
  *	sort = <SORT-KEY>[,...]
  *	size = <ENTRIES>
@@ -451,4 +452,8 @@ trace_boot_compose_hist_cmd(struct xbc_node *hnode, char *buf, size_t size)
 	if (ret == -EINVAL)
 		return ret;
+
+	if (xbc_node_find_value(hnode, "nohitcount", NULL))
+		append_printf(&buf, end, ":nohitcount");
+
 	ret = trace_boot_hist_add_array(hnode, &buf, end, "sort");
 	if (ret == -EINVAL)
diff --git a/tools/bootconfig/scripts/bconf2ftrace.sh b/tools/bootconfig/scripts/bconf2ftrace.sh
index c8fe37e205..1f4ef0f174 100755
--- a/tools/bootconfig/scripts/bconf2ftrace.sh
+++ b/tools/bootconfig/scripts/bconf2ftrace.sh
@@ -142,4 +142,7 @@ print_one_histogram() { # prefix
 	print_hist_array $1 "keys"
 	print_hist_array $1 "values"
+	if xbc_has_key "${1}.nohitcount"; then
+		echo -n ":nohitcount"
+	fi
 	print_hist_array $1 "sort"
 	if xbc_has_key "${1}.size"; then
