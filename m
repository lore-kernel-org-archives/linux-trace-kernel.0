Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.112
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797265917;
	b=unju/WH3D6wPd9x3D+WAUg93nA09WJIg8kRt9/24l8XnZcyebmYi9HUc2JRx+P4XWzOy
	 sr37gz34geoEWI9zhuZyAhHW1jTzRYcw1mOPZC2MqwLEcGP1OiAKjIHThjXTV9bWivLY3
	 em+x5tcGczaF/JxU1750PTOdqHj9ltjcthJl5WqiiH+GsUJSZKscw6vNBrpwPT8fAIMRR
	 Bx+SnKEZ2yUlLIAKKKOMoybjw1lzB1+pKBTsaUr0FjnTQ33Q53TC15uO5GxhZIZ9AGyR5
	 G+kXhxh76grOptIOwLKymQkAWrY35wZ/hIlGaVYso4y4rSlbDrTdxOc5wTuo0qYiEqQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797265917;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-Id:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OLXa0UjqkFnDOlWQM8UtXzvQJOJZMfLOkKulmy/mv3Y=;
	b=wSSS8ABJxwb9IsnwqGSPp6R3BLd3b1riwjpH5p+WjVNNWr8xgbezB7Y1IWto4vUZ0r8z
	 f2lHkdd3RLRjFGQs1vz15nV+rtdzU0is43KH0E33koT8brwjj62g1Ics9IwO/ZvePTQtU
	 jr6ghUcSwQ7o16q+W2nTOAPRgol+1eRaXEUsakp4XKnDfLDz8MDdLv8vVkEdjdzLV9+7w
	 gZI4as3T47iMuIaPFpAnezCvq43fbpwdgAKbC2Lq9Sylaed5/w2NN99rLPMnyRstQb8sv
	 WC4GJy/MR/LgxReuVMtdJ6q+ZN9fctACIkyLfd2g0KrYx/yjlE93Gry1jcJb3Nap6Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qz3RD9e6;
	arc=none smtp.remote-ip=91.218.175.112
Received: from mta0.migadu.com (out-112.mta0.migadu.com [91.218.175.112])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1338606A329
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 16:31:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C1338606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=Qz3RD9e6
X-Envelope-To: linux-trace-kernel@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=QI4U2kZpDyyDd++5NTO8JRYh74hUr3sMD72RdAF0ltM=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797265915; v=1; x=1797870715;
 b=Qz3RD9e6kXq7kux2Hjvq/XXIndG3qmXgn0t5lbFHpNLUpSNmsa2J/bVBAgAeltygeKgUzWT2
 fEJ5UmJkUF9dEsnOw4VbfUHPDxwAkda8W+tnnz3QFn/S9fTM/k94rmMJxI07BzPVQtdNx8ChW3f
 a3gNldIPqLl/hs/l4DSdkVTg=
X-Envelope-To: linux-trace-kernel@vger.kernel.org
Received: by mta11.migadu.com with ESMTPS id af666d86e021cc2b;
	Mon, 14 Dec 2026 16:31:54 +0000
X-Mizu-Trace-ID: af666d86e021cc2b
X-Migadu-Flow: FLOW_OUT
From: wen.yang@linux.dev
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Nam Cao <namcao@linutronix.de>,
	Karl Mehltretter <kmehltretter@gmail.com>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	Wen Yang <wen.yang@linux.dev>
Subject: [PATCH v9 11/15] rv: Add tlob model DOT file
Date: Tue, 15 Dec 2026 00:30:07 +0800
Message-Id: <1e2f69e125a03edfd43e5a3c7e360fa396e9ac5d.1797263673.git.wen.yang@linux.dev>
X-Mailer: git-send-email 2.25.1
In-Reply-To: <cover.1797263673.git.wen.yang@linux.dev>
References: <cover.1797263673.git.wen.yang@linux.dev>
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

From: Wen Yang <wen.yang@linux.dev>

Add the Graphviz DOT specification of the tlob hybrid automaton to
tools/verification/models/.

The model has four states (stopped, running, waiting, sleeping) and six
events (start, stop, sleep, preempt, wakeup, switch_in).  A single clock
invariant, clk_elapsed <= BUDGET_NS(), holds in running, waiting and
sleeping; stopped has no invariant, hence no timer.

wakeup is a self-loop on running and waiting: a task that is already
queued can still be the target of a traced wakeup, either by waking
itself or through ttwu_runnable() while preempted, and neither case ends
the budget window.  stopped takes every scheduler event as a self-loop,
so a task keeps going through the scheduler between windows.

Suggested-by: Gabriele Monaco <gmonaco@redhat.com>
Signed-off-by: Wen Yang <wen.yang@linux.dev>
---
 tools/verification/models/tlob.dot | 27 +++++++++++++++++++++++++++
 1 file changed, 27 insertions(+)
 create mode 100644 tools/verification/models/tlob.dot

diff --git a/tools/verification/models/tlob.dot b/tools/verification/models/tlob.dot
new file mode 100644
index 000000000000..41ab12b46be9
--- /dev/null
+++ b/tools/verification/models/tlob.dot
@@ -0,0 +1,27 @@
+digraph state_automaton {
+	center = true;
+	size = "7,11";
+	{node [shape = plaintext, style=invis, label=""] "__init_stopped"};
+	{node [shape = plaintext] "running"};
+	{node [shape = plaintext] "waiting"};
+	{node [shape = plaintext] "sleeping"};
+	{node [shape = ellipse] "stopped"};
+	"__init_stopped" -> "stopped";
+	"running"  [label = "running\nclk_elapsed <= BUDGET_NS()"];
+	"waiting"  [label = "waiting\nclk_elapsed <= BUDGET_NS()"];
+	"sleeping" [label = "sleeping\nclk_elapsed <= BUDGET_NS()"];
+	"stopped"  [label = "stopped", color = green3];
+	"running"  -> "sleeping" [ label = "sleep" ];
+	"running"  -> "waiting"  [ label = "preempt" ];
+	"running"  -> "running"  [ label = "wakeup" ];
+	"waiting"  -> "running"  [ label = "switch_in" ];
+	"waiting"  -> "waiting"  [ label = "wakeup" ];
+	"sleeping" -> "waiting"  [ label = "wakeup" ];
+	"running"  -> "stopped"  [ label = "stop" ];
+	"stopped"  -> "running"  [ label = "start;reset(clk_elapsed)" ];
+	"stopped"  -> "stopped"  [ label = "preempt\nsleep\nstop\nswitch_in\nwakeup" ];
+	{ rank = min ;
+		"__init_stopped";
+		"stopped";
+	}
+}
-- 
2.25.1

