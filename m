Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997169;
	b=uoNh06Pk9Ru4ORiGF3f8GTq+bDe+k6UkBjevUG2F613lMJBzI8yXUUDGXjS0TyYfiX3X
	 vPeeEbMxOE5zzMN0PWg4Bmv3XFzy2eyosm1niTxlZHCDxJ843DGEAXdoQGXrMPIVNZ/Bh
	 3zUeU6Uf8mq7yEwupMBoSowwJlw/nxnApl37RaqxMQHwJy21GN0g1FfqGhKp5b7Ax+E3G
	 1x1L1OShZK9uiaz0k0tHZzvHDcj8dknq5ByPrCWCCl+nF6eYapshHcSQCPQ+U8YkBi4EE
	 +WjIyu9+9YlYqnsTSIBW/P3TcsJUsUq6s33BM8bbzJsF85rr5idkUPFx40VmhFRgs4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997169;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=Zww/KL9iVthOks3WFAFi95QhV+gHmDFk8PUMYtk1VcU=;
	b=rRLaCoGxGvIXkej1B4DeeUesawAQjiy0dSZg6NZlflfHj0z0iZWy+GohKqT2I2YTIwYJ
	 316IQGfLGcS5YnXgbQ+PrUlztU86B1iF5KwC2xswGwz/+jN+Z/aRRGHuKQylf9oYREwzF
	 3aHKYxBXazgB8x4n1JfkLSyTUG/mB9jleOc35poO2A7PG7rJJLlt1JR0sxAeBewZdaU0z
	 rsHBKWTpwc3+of1qDzHc7G+jXlKPHbIqPgmFRYE1iJjyKe7V6frzXlfvmzQS4a+YRND+h
	 h4mDo/c75AZ25PDPdw/rEKUYrCqHVSQw3Ea5m9T+8VMRzfmWeByjviS99RMQqJu3UOA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QxL8g2RH;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4EB9E606A31A;
	Fri, 11 Dec 2026 13:52:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4EB9E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=QxL8g2RH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997167;
	bh=f4+hT4es9231WtwNnd1pQGV7ugnLsD8bddc91WuFjGI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=QxL8g2RHysIPOP1keGAIG49X9mRDT2sgyTnrZnMU0szlJBHVAr+8QewAFQ4BLhYsK
	 linyK4tT9iMD0WHR7//I/rgZ/zQaWKYHRfTuXi/CBiMtCdvb7nEqYWY5hXunleznx1
	 zpde7M+I0iTAKKQgpaQ4B6bSIRcq1Uq2VVKxBAJwRj00+BOzrNMIvWrC2i45neYfUY
	 7LqeSSHvctM/k6Jpo1w/7JQo270+RyG8DtX8elC2t+OGuHXzb2llPcajb/YtKAfy//
	 InAsOR4FpF4lqWpKWK/Jvo4IVuibQ+qf0guIVD92ZSjsMeVfZHDeDlJ6fdzelketG1
	 u7aEkvlmw0SXQ==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 7D3F817E0564;
	Fri, 11 Dec 2026 14:52:45 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:27 -0500
Subject: [PATCH v6 7/8] media: Add HW run/done trace events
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
Message-Id: <20261211-v4l2-add-ftrace-v6-7-6204ba8e0db8@collabora.com>
References: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
In-Reply-To: <20261211-v4l2-add-ftrace-v6-0-6204ba8e0db8@collabora.com>
To: Daniel Almeida <daniel.almeida@collabora.com>, 
 Mauro Carvalho Chehab <mchehab@kernel.org>, 
 Steven Rostedt <rostedt@goodmis.org>, 
 Masami Hiramatsu <mhiramat@kernel.org>, 
 Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, 
 Nicolas Dufresne <nicolas.dufresne@collabora.com>, 
 Benjamin Gaignard <benjamin.gaignard@collabora.com>, 
 Philipp Zabel <p.zabel@pengutronix.de>, Heiko Stuebner <heiko@sntech.de>, 
 Tomasz Figa <tfiga@chromium.org>, 
 Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Detlev Casanova <detlev.casanova@collabora.com>, kernel@collabora.com, 
 linux-kernel@vger.kernel.org, linux-media@vger.kernel.org, 
 linux-trace-kernel@vger.kernel.org, linux-rockchip@lists.infradead.org, 
 linux-arm-kernel@lists.infradead.org
X-Mailer: b4 0.15.2

The events can be fired by drivers when the hardware is run and when it
is done.
That can be used by userspace tracers to see HW performance and usage.

The hw_done event allows setting the number of clock cycles the HW needed
to do the work, to help tools evaluate performances.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-trace.c |  3 +++
 include/trace/events/v4l2.h          | 48 ++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+)

diff --git a/drivers/media/v4l2-core/v4l2-trace.c b/drivers/media/v4l2-core/v4l2-trace.c
index 6862a36031a8..4d51ba7ff91a 100644
--- a/drivers/media/v4l2-core/v4l2-trace.c
+++ b/drivers/media/v4l2-core/v4l2-trace.c
@@ -15,6 +15,9 @@ EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_queue);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_dqbuf);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_qbuf);
 
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_run);
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_hw_done);
+
 /* Export AV1 controls */
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_sequence);
 EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_ctrl_av1_frame);
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index a4001344ece0..1912a86cf434 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -300,6 +300,54 @@ DEFINE_EVENT(v4l2_stream_class, v4l2_streamoff,
 	TP_ARGS(client_id, type)
 );
 
+/* Events for hardware run/done.
+ *
+ * These events will be fired respectively when the hardware is run (v4l2_hw_run) and done
+ * (v4l2_hw_done).
+ * As for other events, client_id is used to identify the struct v4l2_fh of the video device.
+ *
+ * The v4l2_hw_done event also includes the number of hardware cycles taken by the hardware to
+ * process the command, or 0 if the driver cannot provide it.
+ */
+DECLARE_EVENT_CLASS(v4l2_client_class,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+	),
+
+	TP_printk("client_id = %llu", __entry->client_id)
+);
+
+DEFINE_EVENT(v4l2_client_class, v4l2_hw_run,
+	TP_PROTO(u64 client_id),
+	TP_ARGS(client_id)
+);
+
+DECLARE_EVENT_CLASS(v4l2_hw_done_class,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+			 __field(u32, hw_cycles)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+		       __entry->hw_cycles = hw_cycles;
+	),
+
+	TP_printk("client_id = %llu, hw_cycles = %u",
+		  __entry->client_id, __entry->hw_cycles)
+);
+
+DEFINE_EVENT(v4l2_hw_done_class, v4l2_hw_done,
+	TP_PROTO(u64 client_id, u32 hw_cycles),
+	TP_ARGS(client_id, hw_cycles)
+);
+
 #endif /* if !defined(_TRACE_V4L2_H) || defined(TRACE_HEADER_MULTI_READ) */
 
 /* This part must be outside protection */

-- 
2.56.1

