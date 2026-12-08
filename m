Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764154;
	b=gZhUAvqk+TBVStHpiIDS76aTQ1KNNKPZY6ndTU1rLNdsux49sRUTmwPFsBUCfxIJ2dxz
	 KAOUQmGuzNynTNGJqvs5hIz/ZKRsC0D5Os0INzlbKSvSiiC8zy/oTJSZftIrJ95gDv7J4
	 r9qnrDKDuqOQfL8NxzZmGsASQCSqDsoE4RvmdHLKZ9PVrv7TN0tOmFD/wOfpO7iIGknd8
	 IMjJfI4MaR1TFEvsBm2Ab4/fl5gS70Au4jaWQ9Spxbk+DeoisHbTs60o8yEVfwgXzVN8T
	 aHm2vbqtqiHzSHuf68TUvsh1g4Mp5bATDPcX4EghBnCiyHnwgSHdqH4l/nmn0SOEo3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764154;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=E/oBR5Uvk25l9Ufag6ROx72TrYczD8VJ449nG0AJA6Q=;
	b=Eg4hXWfgrFlSC26C1LHV+EZvi0ifgEH37eC8eBRmzR5grKpUsXD+TmVl9teSHStzTFvx
	 SbDho7on3T8zHwxG4ktc8v7X+G+cvNMJWPsjdBFmNQEa2sL+YlR+wSTJFSwTQDjVJZqDX
	 SqAAmqoOnff1iF/Fe5ZFKC4CuMzZGJcUS4sAdYOndTj1KS6iqX42X1VXPfDuAm9Z7bJgj
	 Q1O/P41C+U1WeMuIvffHbTQfzifv2Eead10/aWRF5aqg1LfhYpQ1vaTqF6O04MZSCDe16
	 DtV2H1B8MB8NCdlYMgNmPV540LDW1w3f9eoOsvwHPm8oeb7BMXArJM+LnI1exWJY+mQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kUg9nW7V;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3AA3606A330;
	Tue,  8 Dec 2026 21:09:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3AA3606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=kUg9nW7V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764152;
	bh=m0aP+KRLsXuf5dYih2toIbj0ZwS5OO5pKHT9/u4q1BY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=kUg9nW7VHmqPfY5byaZI/tKucwoZ6zuKbRaZdR+BGZnx0QcyUxE0sgXnHignFxQ0O
	 Dngr3MmfO/+UcNzWPHw8q8O9W6YTHSZLkvZPkrm9lgMdww7KMVlgSPaRLEQOVXTrMQ
	 f2hgDzHSTevMnbD6keommzJSEvQCCTkwjTzyUkD1YRsf1aQmxmtPIf5pSxRRTLBYz9
	 JBKNYm1BIOKuVhnKYZAtTD/0PvnbEBFmaKrZs8JfXXejvMy6gj7srQKBQOjkZiuPHN
	 7S4CeBqS7vsXkUaoRFdh9vwMnS7qLl3AimHgsn0c1NoIfZ1uUfghw1NR9jTiyujvQf
	 G4G432Qw+kNpQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 4E00A17E03C7;
	Tue, 08 Dec 2026 22:09:10 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:40 -0500
Subject: [PATCH v5 8/8] media: hantro: Add v4l2_hw run/done traces
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261208-v4l2-add-ftrace-v5-8-4ae586a6635a@collabora.com>
References: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
In-Reply-To: <20261208-v4l2-add-ftrace-v5-0-4ae586a6635a@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

Add the trace calls using the retrieved cycle count in the IRQ.

In case of watchdog timeout, skip the cycle count.

If the VP9 decoder fails to prepare a run, hw_run has already been
traced by hantro_end_prepare_run(), so also trace hw_done, without a
cycle count, to keep the events paired.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/platform/verisilicon/hantro_drv.c        | 8 ++++++++
 drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c | 4 ++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/media/platform/verisilicon/hantro_drv.c b/drivers/media/platform/verisilicon/hantro_drv.c
index 03b3e41add5d..392b946d1f74 100644
--- a/drivers/media/platform/verisilicon/hantro_drv.c
+++ b/drivers/media/platform/verisilicon/hantro_drv.c
@@ -26,6 +26,8 @@
 #include <media/videobuf2-core.h>
 #include <media/videobuf2-vmalloc.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro_v4l2.h"
 #include "hantro.h"
 #include "hantro_hw.h"
@@ -118,6 +120,7 @@ void hantro_irq_done_cycles(struct hantro_dev *vpu,
 		if (cycles)
 			v4l2_metrics_update_hw_cycles(&ctx->fh.metrics,
 						      cycles, 0);
+		trace_v4l2_hw_done(ctx->fh.client_id, cycles);
 		if (result == VB2_BUF_STATE_DONE && ctx->codec_ops->done)
 			ctx->codec_ops->done(ctx);
 		hantro_job_finish(ctx, result);
@@ -141,6 +144,9 @@ void hantro_watchdog(struct work_struct *work)
 	if (ctx) {
 		hantro_update_hw_time(ctx);
 		vpu_err("frame processing timed out!\n");
+
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
+
 		if (ctx->codec_ops->reset)
 			ctx->codec_ops->reset(ctx);
 		hantro_job_finish(ctx, VB2_BUF_STATE_ERROR);
@@ -178,6 +184,8 @@ void hantro_end_prepare_run(struct hantro_ctx *ctx)
 	v4l2_ctrl_request_complete(src_buf->vb2_buf.req_obj.req,
 				   &ctx->ctrl_handler);
 
+	trace_v4l2_hw_run(ctx->fh.client_id);
+
 	/* Kick the watchdog. */
 	schedule_delayed_work(&ctx->dev->watchdog_work,
 			      msecs_to_jiffies(2000));
diff --git a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
index 56c79e339030..c2cf7670f506 100644
--- a/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
+++ b/drivers/media/platform/verisilicon/hantro_g2_vp9_dec.c
@@ -12,6 +12,8 @@
 #include <media/v4l2-mem2mem.h>
 #include <media/v4l2-vp9.h>
 
+#include <trace/events/v4l2.h>
+
 #include "hantro.h"
 #include "hantro_vp9.h"
 #include "hantro_g2_regs.h"
@@ -896,6 +898,8 @@ int hantro_g2_vp9_dec_run(struct hantro_ctx *ctx)
 	ret = start_prepare_run(ctx, &decode_params);
 	if (ret) {
 		hantro_end_prepare_run(ctx);
+		/* Nothing was run, but keep the hw_run/hw_done events paired. */
+		trace_v4l2_hw_done(ctx->fh.client_id, 0);
 		return ret;
 	}
 

-- 
2.56.1

