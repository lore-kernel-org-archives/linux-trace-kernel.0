Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796764149;
	b=rdXtcxZzzfZzf4r1vMLtMReWGdlwH/dLo0gEdPg/PI0t4N5Db6+0QBwsaPHrCfwHJnXX
	 rQ5XujDZGMpTk2btJ+LytuZRE/PCiPQl2mtNjQbgwDMT5QdL/oKfRq+blDMlJPY419LNe
	 mkrq7qbNVQR0Aj+V+154lKDjZy46XqGvdR9jQvRRvq4rpi1ZWV0Pw4MBfMSBPX2qdXewA
	 sZkKjuzXr6XTH8/vOX8UVTTy1ORNzYt+ZyHIMGqHaX1OCHpY+ju1kD16VxEfazcMMzbuQ
	 8HYVY+BC/cryXrqAarNKd8yvSfprRitDqDJ/HZd4g2LnCsjooRI8AL9ScTOCXERrozw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796764149;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=wTOzWR35tVB3xjXuZPP/9rpV+TwQwygdJhYyRbV0s2Q=;
	b=SL9fueBFO2NlbyEhqSF14jZzGpnyM/JNIYp9mrbw/zCzQbrbRi9ewQ7EdDnTxLCBL6Wt
	 ngJvjKq3Sfw2Tw/BsoDyU7c3BrelFBFYDu1qQ8KPlcFVZtUs/ikl5mbZMGuivFLA3/Zp1
	 vxiXbxTdJzXTpjQ7qNbW1QqsN/nnyzMr73WlhcQju054rb61b2c3qBAVIowE2zFZcAAio
	 8YxU479GaSaRtZY+WAYK2/ITowL/VvZYD4zVGlR9A2QQbiUyoD3MwClgo2FatPIzcn7jJ
	 xKQsQbXy1X4VVnkYy8Zv8022WkBkICLE/dtytEY1iYElwFiiYpXWJ3nuUyOVzpVw0Uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SYBI8alG;
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 571E0606A339;
	Tue,  8 Dec 2026 21:09:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 571E0606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=SYBI8alG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796764147;
	bh=Q1DlVxRUp34+cJL/Yh2PlWbQcaY12W1PIwqM0o7Rp1Y=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=SYBI8alGdWnEnbep54CZDHvDnXbP3unZmHkIxZjYObBwckNCTW2kNB/nzEfG+KiTw
	 yizfLpRwIj7aIVlqLCIHCvbAHobrAkvPPsZjB2C/G8uzVy0PztsFWQ/htYVMk7w4Cb
	 9qQUkP4EsfJHASljjhgSvH55eDZO4yxoYEIvJ+MeYhpjIKn8vZJrE8rJBzpnvnfvZq
	 QFmOQRj9q+0ZX7AAB+/gfslYD0PL2m+aeA8OfmNWTH1/8U6/oQfnDBIyJhJenRlJj2
	 MmVpaYb3IQ+U8VsAxU/QVbGY8/q4Kzu5SZEijKstV3yZO6ht4DoiKMtn2YOou4H5EW
	 DfjXViDBGYxnw==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id D1AB017E12B9;
	Tue, 08 Dec 2026 22:09:05 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Tue, 08 Dec 2026 16:08:38 -0500
Subject: [PATCH v5 6/8] media: Add stream on/off traces and run them in the
 ioctl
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
Message-Id: <20261208-v4l2-add-ftrace-v5-6-4ae586a6635a@collabora.com>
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

Automatically trace stream on/off events for all v4l2 drivers.

The queue type is also logged so that userspace can identify the possible
multiple stream on/off events per stream.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/v4l2-core/v4l2-ioctl.c | 22 ++++++++++++++++++++--
 include/trace/events/v4l2.h          | 35 +++++++++++++++++++++++++++++++++++
 2 files changed, 55 insertions(+), 2 deletions(-)

diff --git a/drivers/media/v4l2-core/v4l2-ioctl.c b/drivers/media/v4l2-core/v4l2-ioctl.c
index 17ba1ae70735..371f252ee9ea 100644
--- a/drivers/media/v4l2-core/v4l2-ioctl.c
+++ b/drivers/media/v4l2-core/v4l2-ioctl.c
@@ -1964,13 +1964,31 @@ static int v4l_try_fmt(const struct v4l2_ioctl_ops *ops, struct file *file,
 static int v4l_streamon(const struct v4l2_ioctl_ops *ops, struct file *file,
 			void *arg)
 {
-	return ops->vidioc_streamon(file, NULL, *(unsigned int *)arg);
+	struct v4l2_fh *fh = file_to_v4l2_fh(file);
+	unsigned int type = *(unsigned int *)arg;
+	int err;
+
+	err = ops->vidioc_streamon(file, NULL, type);
+
+	if (!err)
+		trace_v4l2_streamon(fh->client_id, type);
+
+	return err;
 }
 
 static int v4l_streamoff(const struct v4l2_ioctl_ops *ops, struct file *file,
 			 void *arg)
 {
-	return ops->vidioc_streamoff(file, NULL, *(unsigned int *)arg);
+	struct v4l2_fh *fh = file_to_v4l2_fh(file);
+	unsigned int type = *(unsigned int *)arg;
+	int err;
+
+	err = ops->vidioc_streamoff(file, NULL, type);
+
+	if (!err)
+		trace_v4l2_streamoff(fh->client_id, type);
+
+	return err;
 }
 
 static int v4l_g_tuner(const struct v4l2_ioctl_ops *ops, struct file *file,
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index 248bc09bfc99..2c95cffc7a18 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -262,6 +262,41 @@ DEFINE_EVENT(vb2_v4l2_event_class, vb2_v4l2_qbuf,
 	TP_ARGS(q, vb)
 );
 
+/* Events for stream on/off.
+ *
+ * These events will be fired every time userspace starts or stops a stream.
+ * client_id is the unique identifier of the struct v4l2_fh of the video device.
+ * type is the &enum v4l2_buf_type of the queue being started or stopped.
+ *
+ * Note that this event can be fired multiple times for a given client_id.
+ * E.g.: mem2mem drivers expect stream on/off on both output and capture queues.
+ */
+DECLARE_EVENT_CLASS(v4l2_stream_class,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type),
+
+	TP_STRUCT__entry(__field(u64, client_id)
+			 __field(u32, type)
+	),
+
+	TP_fast_assign(__entry->client_id = client_id;
+		       __entry->type = type;
+	),
+
+	TP_printk("client_id = %llu, type = %s",
+		  __entry->client_id, show_type(__entry->type))
+);
+
+DEFINE_EVENT(v4l2_stream_class, v4l2_streamon,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type)
+);
+
+DEFINE_EVENT(v4l2_stream_class, v4l2_streamoff,
+	TP_PROTO(u64 client_id, u32 type),
+	TP_ARGS(client_id, type)
+);
+
 #endif /* if !defined(_TRACE_V4L2_H) || defined(TRACE_HEADER_MULTI_READ) */
 
 /* This part must be outside protection */

-- 
2.56.1

