Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798183578;
	b=hHyL2Oay/px71LkoAz/pX6mmoOpW38+IVnXE8t3MDn5plSFxDsxOPlvbEoOKVQS7H+B6
	 TEMf6gFrXlB1LTarBEETe4eNXMAyAcQFutsgyXyIlr+zLvXcktcXXHpFQsfeE0xiSjChK
	 rUA5r5aKqbyLs6AFOFVbAOuaQNrgHeJaOOlbl4kqeLkUmwSyNC7sCm1YlNAeVF2dOGUVs
	 6QUWzoHwITEI8r0qJhCCyzMuhFHL6XKKjEpLymI2hX5nNJlykdjToc0fCxkqWgcpOTkKp
	 QcfBZlBEyFAzn4kAISSVebNW3dShHDHHW6aR2/d4W12S3K6lJR6GMTaAQdwtRlJL1cA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798183578;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
	b=VFFa+BpNsr8k7tQEuPGgWkvaULo2yoWPWw1kmcDNy7eFsf7P1GSN+qNE9VM3en/IhCPS
	 H0REIkXa9rHuAjsKXnaKQLK64Ydro6GRve+tkANmoP7XkuIoA4l/82tjgbTVcyD51NTKO
	 qXb44+B6b8Y04EuswfNQS140j0FEbVhTQKQcAManhlpm+IFpHe5UZ/LdqSczoRe60jJpR
	 w+H89rh25zMonFxhFEC/X5+1+bpRF12zsCTVtaXOTeQaDXs9XrXH7AFNclpDrGOjwfsEC
	 8xv69AVD9ndjNk5PBM7CX+MMZVU9VrSTtbbZ/rEODh9FTqhzs16mbX5Ql57S+8i2M2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6A50606A320
	for <linux-trace-kernel@vger.kernel.org>; Fri, 25 Dec 2026 07:26:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6A50606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xSUPOY9e
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38aa42d64daso5531689eec.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 24 Dec 2026 23:26:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798183577; x=1798788377; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=xSUPOY9erkiCXE8+BnW3PvYSvK8Fyq+evzeukfxRzMGn4vxKq5dzF1AwKXkOeXBz0n
         nl4A0+lgJ2Z08iXKcXKXEU85zRpLnpw6Ze2lBVSgNEwaFEcPvuff6bAvm/xbezLblzgw
         NSnOtwdr2jFTH/VMOkRn97mcssBaXoRW7NEtQzC6RLH4H/94LBQswVVQCsMuhH13e6hL
         O/Bmzkd2FDuU0nHeh9f47az7BQpd4CykjtF45EXR6mgwpbDSC2lK0Bw++6UCD4iV+WdY
         R36BhT6jtvag3ameUZaFeog9bE6x5vuL4Lv/AjGwkg43VBq63Y2AAjoVGAqyxFXalnoG
         Z8HA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798183577; x=1798788377;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=9MmVXkmF1X8jEKGz3dkU1mSwuaX71kHJi54L4D/+MBs=;
        b=jrR1xFKAinXKcaC3NMYqsAeGWLqPkrGfw4WvsWrb1VpOGhg547hsdevbosBPsiImFY
         0UoZq3Y1rXyYdQBFaPrGxdp7WYZ2UFCbCnpjJ4vN97eUPEok1j+vKDZ4os+0KkBRZoCz
         6DcwYhSNRx7DKx/8redHsKpKF1MQkBM1RTRXpIyyx/PsXSqHVp8MdsUb/tuxOb8uKC76
         jVa8LETHsChsf5XZ+sM348RODz/h37+aQl9OxOXuXIU4f4mlvPUJGpuf4eNkm270vwYZ
         bONaFlTGmfBTVSYoDRY174jU24wOQWGF1gzpRCnLhm5vfJ7FMBwDqy9ms88k4bLb0baQ
         nkcA==
X-Forwarded-Encrypted: i=1; AL+hErFNhT6J7P4lZMLKbm7rl7EySk8YKuYCUyicb7tYK0IgicWRN3OuMKQeF6ErVjwQQAs53gjzUDrzjJSTrrpua9URcno=@vger.kernel.org
X-Gm-Message-State: AB4q+uFHm9K6c7EYgHqTqRjc/At88MbDaIJVJnHph7v48okK0tAaCnYE
	17A+rBHtH2SeHSUwH5VhV/kRcZ561wU9YJ98QIp2zeOJH/JBDyS3Y03z
X-Gm-Gg: AZFdTZdl4l9dFXsw9kiwh+UvHm23BkO4fJ2Oh4Df/MwCmT6cDbqSZ2QiojlSjtxz3Wv
	BOvrTw8KYL1SmoOYRRuY2HM8WLevO2lGfWWLUyGLVX8hGaEAiE9wm7aQFxpGrst7jC+R3Dj3HEd
	qSBtLhCem2kExP4oZ0JUsSEJzW5a3BMxOFdBqZ2rq4IKYY3CXIIPEbr45Y9nG4TWrMigRh7PnwV
	hnMeQP+hvZ5tB6VQEc/duIsW/Jz11fcWr0CKGRUcLRCA7rchGe1zzZLiN+xzfgN1wXQOAZbnyyF
	f1xE43/STv5hg+OKBZtc7rGqgdnibiurowcDj2hEOkaOLcEx2EujBSxixXeKNTRaaHKBnDJZ98p
	FIN3NWIssiWA7QOZOcy4sUcKO89cTfWniRIJzqKegijILpOerB0KNYWBdArLZgi+DFilwPZpBKR
	A9ZZC3qhhGaUYfy2xHP9I4Sg4Tf1EWNhJfoEqofwPlMYoDrlST+gTOsFJCVmLv2IbeCDolh2iAK
	tSJEFX/ufzForeZPsDGRJeisqWOY+Sr9iwpY2zNbghmHQdcNk4K/1DvzTg4rRe4hcUwh0AqLaA/
	Rl0twRNd/keOrzRbmrGrmn4Ij6JGByXV8VIvoa9O9XG3IA==
X-Received: by 2002:a05:701b:4594:10b0:1a6:53cc:7454 with SMTP id a92af1059eb24-1c9b94dfe3cmr9488498c88.27.1798183576662;
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
Received: from SGN-LDSENG.tasernet.com ([2405:4800:5c80:2a::c4])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15f8c8a84sm64490575c88.11.2026.12.24.23.26.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 23:26:16 -0800 (PST)
From: Cong Nguyen <congnt264@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Shuah Khan <shuah@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH v2 1/2] selftests/ftrace: Test kprobe event on module init function
Date: Fri, 25 Dec 2026 14:26:09 +0700
Message-Id: <20261225072610.243810-1-congnt264@gmail.com>
X-Mailer: git-send-email 2.25.1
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

Extend kprobe_module.tc to also define a kprobe event on
trace_printk_init() (an __init function) while trace-printk is
unloaded, enable it, reload the module, and check that the event is
recorded. Also add an EXIT trap so a failure does not leave
trace-printk loaded.

Signed-off-by: Cong Nguyen <congnt264@gmail.com>
---
Changes in v2:
- Fold the module __init test into existing kprobe_module.tc using
  trace_printk_init() instead of adding a separate test file (Sashiko).
- Use exit_fail instead of exit_failure and add an EXIT trap to unload
  trace-printk on failure (Sashiko).
- Link to v1: https://lore.kernel.org/r/20261224133530.1386156-1-congnt264@gmail.com

 .../selftests/ftrace/test.d/kprobe/kprobe_module.tc   | 11 ++++++++++-
 1 file changed, 10 insertions(+), 1 deletion(-)

diff --git a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
index 4b32e1b9a8d3..75a86563fdec 100644
--- a/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
+++ b/tools/testing/selftests/ftrace/test.d/kprobe/kprobe_module.tc
@@ -9,6 +9,7 @@ if ! modprobe trace-printk ; then
 m"
   exit_unresolved;
 fi
+trap 'rmmod trace-printk >/dev/null 2>&1 ||:' EXIT
 
 MOD=trace_printk
 FUNC=trace_printk_irq_work
@@ -45,14 +46,22 @@ test -d events/kprobes1/event1
 :;: "Check posibility to defining events on unloaded module";:
 echo "p:event2 $MOD:$FUNC" >> kprobe_events
 
+:;: "Add an event on a module init function while the module is not loaded" ;:
+echo "p:event3 $MOD:trace_printk_init" >> kprobe_events
+test -d events/kprobes/event3 || exit_fail
+
 :;: "Target is gone, but we can prepare for next time";:
 echo 1 > events/kprobes1/event1/enable
+echo 1 > events/kprobes/event3/enable
 
-:;: "Load module again, which means the event1 should be recorded";:
+:;: "Load module again, which means the event1 and event3 should be recorded";:
 modprobe trace-printk
 grep "event1:" trace
+grep "event3:" trace || exit_fail
 
 :;: "Remove the module again and check the event is not locked"
 rmmod trace-printk
 echo 0 > events/kprobes1/event1/enable
 echo "-:kprobes1/event1" >> kprobe_events
+echo 0 > events/kprobes/event3/enable
+echo "-:kprobes/event3" >> kprobe_events
-- 
2.25.1

