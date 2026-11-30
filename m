Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796000021;
	b=Ake/4Nb8j2FNFfHGn3L6+GtjeSulTNUwD/MiqgFt5yj2A0CnzugG3BKT8NB32shL9s5f
	 42cOC4PPEpofdXGobr6nn/aSqTLs5NuQb50SVFs4n9hVgST303eUYVNc3S89Qt2CscXae
	 P/w2QbcPqp0VN+WK/hCGZ89oeRwXuKTjwI0zsRYLGuT55v2arfbK4+UykTY7YzYXzl2un
	 JCCKeCLhG1wYpaviSb3V3XXI6DvPD2RnoP3bQRZpxLBVcIk79zMaM86IrzPxYKgkJSipC
	 vj3xeamSsI41hYjOQ3YVmc2lCwT5p3IGSp7k2Y3Cnl83wufw09nsQzlA5PuuVNlfQoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796000021;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
	b=Tf7zomFgrcgbds3/ijxWbNWvkni/wYFNDxt2El6z9B7xW/0MJA6mikNLVx2OnRG5absl
	 g536eQiW+jmcBvWWN7hBqH/tMiCDNtmUtCuWS90lhvGniXe6erGiMk89qiaH1YpueVERh
	 6GV26nAxn5LooF1mttbLspdG3Di9E0u75ccahY96pBwAhjjXJf7UDkcwDiZhOCeEtUlTK
	 soNKWVi4J+CTlYg8v4HdHg0hO20pqnrZRcNp0+zP5PEhw1DfZPt21QXWujQ9XwKAgcwiJ
	 0qM52+mpbkwCQiqvOusIGDteM3hY5V0ByiYXl86VbXSjgEhUalc9JSm/BuGpV9TJUFA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1EEC606A327
	for <linux-trace-kernel@vger.kernel.org>; Mon, 30 Nov 2026 00:53:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1EEC606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v4dhxcw5
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bb666304fdso93824525e9.0
        for <linux-trace-kernel@vger.kernel.org>; Sun, 29 Nov 2026 16:53:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796000019; x=1796604819; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=v4dhxcw56EsUi0SfcfdtDfFp2yL5l3QWtCSvOnFJrLsh5OM8hzLqMfYv/CgaTgnM6e
         gB+zPFZjDDySCxVahPrIxTjC2JoKL0CArU7PgXUnNvF39eIIZ0/mlJlgTuoXDf4GnSX3
         EPFDom0e8lyZcJ0anu9hzUdU5LaZEZKox/SJ7Be2Jn4+2ByVn3OJ/dYXGm5j9LE8mr+q
         //oz3EnyxqNCu+FirmBkcKRPPN4DSc/wBUPgPhwDMDohi1LBrncsaoPq3HBdLxvyhqRD
         1jqXUJZAsYXk/0RRf3ZXQafGq2V0Gk6flw4+bf45KRlgchf4q8ws3EV+uWWS9bkL3G4s
         SCNw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796000019; x=1796604819;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=3AlRFsL0hw7bnRjRySOVdz+r8VSTsrjMjJ5VhhJw9Qo=;
        b=oRMm/AMIv2BwL0+fE2NcSeh+0lhHJimcqr0vDbK7ztteEc81ulNMyHiwW8MzAwukpr
         5Qq+sRP8tXn41VAaJTEM+K5lTnFy3sN8Mv5GUWQZg+WzjncBLdcCpRHtPQeJj/iRTLUq
         edfLvcZ80ESjDv1aolXXyWokZaWcn+ESbI0MaxVcNImxNMq+RZPBco6vPbMPtjTC4NvN
         9f4y4hvOpW4H7ffl/7S3tz98beua/zOjZNREzCCrfyQJVvSCNJ4XMWQRAj2Ly3SCroMl
         R32Z7J+r6yISTI43VoT156LGUBN/B2uo3grrWZVZsuDpNVw9j+R5dL1ZbUmTKRM0pfQK
         th3g==
X-Forwarded-Encrypted: i=1; AL+hErGd/0sxsg9DllVu2UiC0uY+x7+x3TBIYZiV2KV7/QZMLT4U4dyTucFCdvU76GnDFlXmiKuxuQu2WTLxkWaHashnEPQ=@vger.kernel.org
X-Gm-Message-State: APuU4Z+0XfhZ4MFj5yTpluF8lVAwz+0DQGOAYzmANn0Vtg3tP4yQn1Xj
	tNRA26CF5f9InBIOArc4mpHmDjl4ppWSM7DR9Ly1Lqd5HTMnq4yWmOVk
X-Gm-Gg: AZFdTZeah27Epa2fmLQCKLIfSVUokWqHF+nmKYreIkJ4PKUxO+ebhO5Kk1HF04fe2YS
	Lga20EC7XaUlyXowDMoDKWFr62iCCSpVqpwTfttLOwpGPHW+ua8wBmyZOX6Dyl2VAwOpKNt+Imw
	trXdPtq1appzCpt+77moDy7w6QOimuC9ldc90lNWLjOpV0iJ2Y/+LhJFobWoriYTIN3BHOrgfZt
	mFVdcEshVBYwSWDems+H45fzyvKqnxb8NBH4wc3Icj48iIwGD7ji0Kx9m6d2EoA21bYRg+3Ovsl
	JLSxSVsVWFg6jAdZdXljqv2OirAnokNqIdXK+QWf2PdO8z/5bN3FlJ0MJqAHOAxh8+gjPKPAp9p
	b9hWTfjQirpTzVtrtvpfCOIYYLUuF3ZF74xqbKrRngvg9RUxVf0Ora5DcMSCZzf51JRFYG6si+s
	Hy1Hb0cUBjylpCoFBrYiSVDGh0GODtNBuOcKMomnF4SoAUds4RcadZ1D54EQbMxuhUfb7aEtnla
	5RIIsdQHx1KF0kyRKaklxZlw6AJ+YihFHsPjrd0LKi23XcnQE4mBoqJg9MrG2tMindyK6uiEgXj
	QRszqxUyP0Wd3VnKjEWN13YsyFy3zeuFSb50wnaGE9gMOYzNfA8Vb9kAgzS6vTaD4u/yWt80as+
	BP6++j6PtIUZgeQ3oQM1UI7byxnHdZdvWb4eoaloTMwr/GiAdLEH+RZTIvI1JyIo67zzc02P+3w
	JiRVTe0rnQTJBCBn6jP1bq55/tEtssQ5xqT+dc
X-Received: by 2002:a05:600c:4585:b0:4a1:c6f5:2450 with SMTP id 5b1f17b1804b1-4bb8881b8e4mr659869205e9.17.1796000018994;
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
Received: from MBP-von-Karl.localdomain (dynamic-2a02-3100-a047-bb01-dd84-dbfa-d4d0-2a8d.310.pool.telefonica.de. [2a02:3100:a047:bb01:dd84:dbfa:d4d0:2a8d])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbb39dd4e7sm222668595e9.0.2026.11.29.16.53.37
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 29 Nov 2026 16:53:38 -0800 (PST)
From: Karl Mehltretter <kmehltretter@gmail.com>
To: Steven Rostedt <rostedt@goodmis.org>,
	Gabriele Monaco <gmonaco@redhat.com>
Cc: Karl Mehltretter <kmehltretter@gmail.com>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	Nam Cao <namcao@linutronix.de>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] rv: Select RV_LTL_MONITOR for all LTL monitors
Date: Mon, 30 Nov 2026 01:53:28 +0100
Message-Id: <20261130005328.11709-1-kmehltretter@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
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

Enabling the wakeup monitor without the sleep and pagefault monitors
breaks the build:

  kernel/trace/rv/monitors/wakeup/wakeup.h:23:31: error: 'RV_MAX_LTL_ATOM' undeclared here (not in a function)

RV_MAX_LTL_ATOM and the members of struct ltl_monitor are only defined
with RV_LTL_MONITOR. The sleep and pagefault monitors select it, but the
wakeup monitor only selects LTL_MON_EVENTS_ID. So do the Kconfig files
rvgen generates for LTL monitors.

Select RV_LTL_MONITOR from LTL_MON_EVENTS_ID, like HA_MON_EVENTS_ID
selects RV_HA_MONITOR.

Fixes: 6fdaab4e1636 ("rv/rtapp: Add wakeup monitor")
Cc: stable@vger.kernel.org
Signed-off-by: Karl Mehltretter <kmehltretter@gmail.com>
---
Assisted by an LLM.

Build-tested on x86_64 with GCC 14.2, CONFIG_RV_MON_WAKEUP=y,
CONFIG_RV_MON_SLEEP=n and CONFIG_RV_MON_PAGEFAULT=n. Without this patch,
kernel/trace/rv/ fails to build. With it, the whole kernel builds
without warnings.

 kernel/trace/rv/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/kernel/trace/rv/Kconfig b/kernel/trace/rv/Kconfig
index 9bfd429ff..24a400b83 100644
--- a/kernel/trace/rv/Kconfig
+++ b/kernel/trace/rv/Kconfig
@@ -18,6 +18,7 @@ config DA_MON_EVENTS_ID
 
 config LTL_MON_EVENTS_ID
 	select RV_MON_EVENTS
+	select RV_LTL_MONITOR
 	bool
 
 config RV_LTL_MONITOR

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.47.3

