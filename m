Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797559856;
	b=VYVAnUZ4HlAakqs062YJlWDk2KuVmtaGDAmv4p2DpTd4fchiNWvsQIhvLrIdGBotrUA+
	 7fykXNlVWYvtVrTp3Y1fXgE1xpHivI9EMgNI9DCo0q6Cnuy/18ojPM9xq7z+x4GyrzU3m
	 4Qu2hrz7v4ScErxDPFv/CMW0mtNZdhT9+9g3Tc3ndavpmtaBbJYJdWA8WjSAr3sVM8azJ
	 P080/lFw0GtYjSzQs82w6+eAz/zrpqKlnGHTAI3WnVCwmmwvbKMHR1DIHPctuK+N0BxRm
	 cWpkEcCSHHPbEiUbcnTPy3GLkKS3WnIbMiDNqw7O1xlFcq3NegqGfTyHCOHoyYXMjKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797559856;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
	b=eUZebmmlIbFYOnnkWiRGz6tyTXm9jW4pm13kvKqIVB4VF5JFPr3FF5Zt/tqzlRdpsgS1
	 Qay6uK2TWxFQxexszhMadKI96SmRw+Jc369bYzNxap+ei1/s+DwtLWJnXLNzk6SI8Hbxw
	 /BtNPmgEr670kiSxHcx3Azh4DRlo4ncOHDXunnK3+XwgTJd5aAU7IS/LUkyaVYQzJYqi/
	 YLx/Iki3Tb7hrvFLe8RMBjRkLrWHZV93q8gKoe457VXrLQ0cYE47eueMh1ETDcdevmvmx
	 x+id13HTuApnLsKYOorHhK0yL/DSzkcuJSg4eBBxxechTIJ3sdtQh0rF7MBVgLrXcSA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb;
	arc=none smtp.remote-ip=209.85.216.42
Received: from mail-pj1-f42.google.com (mail-pj1-f42.google.com [209.85.216.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FB7606A32C
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 02:10:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FB7606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FOYQdZhb
Received: by mail-pj1-f42.google.com with SMTP id 98e67ed59e1d1-3b877050391so68959a91.0
        for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 18:10:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797559855; x=1798164655; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=FOYQdZhbzfY+aa7UI31mv6u0Kmdm69EwLKA3Xtsuf2TaAdci4ZZlG6G1YQVi2U1N3g
         KBkkJFdfKlj+ZiIMMuRiC7ntp5RIOUtDOeS+yvs1L6wqspWvYZWrnGx1wvSdipDKwBCR
         Dxw5Cnc3w7vriBKN/dfFsBm3LU4D5BqncdsfiGCgaN6FMy5CTPnCLjHVIcTpt8NCvJfk
         PIH1zf6U0a4CDzQMOm99YBs2Muu8NMcpyRXcIulY4KAIo2JTSS8wfr7oDPQVVJbSskRX
         l7QU2Cz1lxj3ouEn2U7mYeu6ol/8uEc6Z0paP97F/NZerkVVcqre5X1dhR1anbd2U6+S
         4gHw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797559855; x=1798164655;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=roPfhuKZKYUD8AA9O9+Vum2QLQh4Z67Fok4QNpluoCg=;
        b=pkjQB/9QyXSyYW9Pyg0PzGOGEEIQA4PPLnm12WNAugCnkAhRal5166zuG4sFcEtSo2
         Yc6ZTYaEdeoq9PgLVlinsSFTjkv/JBkpfblQX4ovcHjeKQgzUG3dMLLF/2txAx7E43Ln
         jRIKTqZPVN39ltUzWPnVNWTxfzzeZ4k1KxCKAXwthz7RW29EvP4xZUaaLr41cI6Nzske
         wlCQAc1CvpO3lvhy3kspP3T/IVVrc7hjcFgHFu8Rsqr/gxmK/ZvhKqfYK3lljel/yRL/
         j3Y8r15EKuW1zQPFIn5ilBYwYOwIpr2zNEzBqef59vHJawZHDATRV/3ywygYnOHOSRgi
         g9qA==
X-Forwarded-Encrypted: i=1; AL+hErEU7B4xiSOGo4HjJMDiVlIYcTSmc08mXPn4si+zz7llmcHRGaUL62GDUFxhxmb6PrHKDiwTgnXg2Q+VgeF7F8K5vEs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEvaIxnMCBB/6BbpBoR6U0U7KSlCQrZm25MKWY1YFfmUA7qfHLY
	22W70yes8U5L/WRD65yUYj81qtdFpd9YzrW6L/cU6nVJgZkWdViEHwPO
X-Gm-Gg: AZFdTZdZRvpxHtflKwBapCVzBmrwZ5eXudY5uEithGfgwlu263u3/YnMn6yVJh7W/vC
	fawsU46JBIpSdv0NM40iFF2I0X16Hkf+J8GFB6Iw1JRTp97RiDkYbaSTy+bgxzMXI9sPo63715o
	GTBMDHpOoh9A9RwL1sq2cwRMkvz3uj7wVcPxj5SQNKD9uEvzTfTe2O4Hj6gMH7Y0YgR+xjdn1Qe
	T+WvxK7ARqY3EDq/SDJ6j2OZVe18fTm/pCYm+0/O+Lk1d+KOj7MdhKmqBBF3l+cBl2Z1OatXxtO
	5XC9JSvkH2H4Y6dB9HCNCqlw7nZM2kiiNvBXRb15CED2wSr1TW1rChDrYD25FDytZ/a+CChQYxr
	yheM1rghxikV58r4pd3+UN3c77bxgJ2uqKMmaEWqAw/sclQu1Cqi50Pkl6MhdSVgMUcK0zpxSS5
	5/kx/3HFkxbKnszcp4xsE7yfr1MHx0btHSaZIAlZyCnkWq6e5rKpBQi4mjdmELLkWRPryP6UJ0J
	OEc/BRrCpbqJZGr5Hqb7/DSAwxc4X8ow7GAnsVYO0lOE0wJ6eqIeUFbZh9+pEhU6hRVU+cU84Dp
	kXLKH87uoBe2TQD61pqIg5FQFsIYro8gB/yL4zdSOoNqzybvozwsVM2DvMm1NB126ufx10Xrtro
	fGbKLJ3h5jW1lFXJsnc3s5yFENkv9M/qhfRpTb6xVPVkEJycLMI+ZXNccvGUuo7cmP1iZ9DsEiO
	v3OHXyECE=
X-Received: by 2002:a17:90b:4a10:b0:3b0:a1c6:95ae with SMTP id 98e67ed59e1d1-3b970177f54mr1854350a91.31.1797559855110;
        Thu, 17 Dec 2026 18:10:55 -0800 (PST)
Received: from localhost.localdomain ([2605:bc80:3010:503:f816:3eff:fe99:6bb3])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934dbbe5esm19019811a91.16.2026.12.17.18.10.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 18:10:54 -0800 (PST)
From: Zhouyi Zhou <zhouzhouyi@gmail.com>
To: rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: lance@osuosl.org,
	rcu@vger.kernel.org,
	Zhouyi Zhou <zhouzhouyi@gmail.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Fri, 18 Dec 2026 02:10:05 +0000
Message-Id: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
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

While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
at Oregon State University's Open Source Lab, I observed a Tasks RCU
stall. The kernel under test had KASAN and full preemption enabled.

  tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
  [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
  [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
  [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
  [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
  [   33.903505][   T85] Call Trace:
  [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
  [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
  [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0

The eval map worker can spend several minutes walking the event list
in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
does not schedule. Preempting the worker does not count as a Tasks
RCU quiescent state, so a grace period can wait for the worker to
finish the entire list.

Use cond_resched_tasks_rcu_qs() after processing each event to report
a Tasks RCU quiescent state even when the worker does not voluntarily
switch out. 

Tested on PPC VM of the Open Source Lab
of Oregon State University.

Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
---
 kernel/trace/trace_events.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 49d135bc2fbf..876d40f86064 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
 		/* If not updated yet, update field for sanitizing. */
 		if (!updated)
 			update_event_fields(call, NULL);
-		cond_resched();
+		cond_resched_tasks_rcu_qs();
 	}
 	up_write(&trace_event_sem);
 	mutex_unlock(&event_mutex);

base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
