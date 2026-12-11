Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=148.251.105.195
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796997167;
	b=xJ184y0VExEPlmPuKoWvY6DfXm4pcTntDHb7Pc6GVdhhf6igYDPSCwvOs++qUh6kSV11
	 oLzOVnIE7g69tGWdqk+jwu/W9ZgLUgBl1J4OHYg801mSDIawuB9QYn73yzrA9DmWiqtBc
	 ULyCJZSMSpqIrNjcDYxM8xuTJ5+pJ6ODAI7NkcJE8bmpRSCIqssYtwu7vJoupNFeS36BH
	 rfz6uhl0H/gIkchVipD0LS+7RLvKFk8pjNPKgV7J5mklVaSjsJhgQ08VYzitnvzoAqnd/
	 8rPR8cB2wLw+JpC4bRPG/2WtO3HKbsQKIS/h3MwBIf0JT9zsGm0UZrnQOkGeujzzQ5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796997167;
	h=DMARC-Filter:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer;
	bh=+2Zzx3bgsKlb/ZlQYE5wWONHPu7Tr5XJ+g4dklA5dZ8=;
	b=vgD4EqaN/NrR4Lg3iDHHp8XKI+mDu84jbPudUiV1UDNDKLmnLRx2t45udqmOni6OwRn4
	 08xydnKkX3uwbP8pijOWhspA7iNXz+SC+4GVwRG/RdjDHb62rQdPNvvVpRxgJrnXTRuou
	 dIZ1RRk9b618QWFcpiQhFU0lUkR6K9ZIjpOYBsnxMM8Q0lTIxMFqdDbB4+WpNGAR4Mtjn
	 iGVcGLwFXOpbYVyClfN5krPULxRQJWB7eQ8qBbDo53/lpuQAhFmgI3fKdFS9zTqUPl5dG
	 ntjF8jmva2cysJgWrehsWrQVGHyD5pz5yC23/rQBNt9bJSbB+cgHBdlxGoeK4PHIuHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b="bJmP0/xy";
	arc=none smtp.remote-ip=148.251.105.195
Received: from bali.collaboradmins.com (bali.collaboradmins.com [148.251.105.195])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB5D5606A68B;
	Fri, 11 Dec 2026 13:52:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB5D5606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=mail header.b=bJmP0/xy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=collabora.com;
	s=mail; t=1796997165;
	bh=INB8+3dWYGjwh1gKQSsCMPvBfZbYM+WCXYY8wopgC6c=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:From;
	b=bJmP0/xyxPl3qWPmPdxi73+6jZDDK2NPshz0/nDo1P9qk7ShubTYJl7vupIMkoYT/
	 zx27cMqV6QSJRAg9JdY5s4DLahJ6YKUzKE1NslZldnZc5LWhoVjbY4ofgu/FZCr+zr
	 GxSeM0DNi76FYbVoQfZtan2pSZjklXNbhK0TplJ7AfZxdI5iR53gAdRX/mMl/cQ+Tm
	 HLXxNqtgVINDV/dtjXsCdVNPNVs/G9i/5CWn+WjH3XRfQ31GEBp/VEVNYTPg+CXHGp
	 6MUVIXS/yYn+sxwMk5sglOYTCRjBD5KSipPohO8AXVUrLrBLke3p0q9EKOhDPblbYY
	 yVVfLbzcyMq6A==
Received: from [192.168.0.15] (unknown [100.64.0.170])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	(Authenticated sender: detlev)
	by bali.collaboradmins.com (Postfix) with ESMTPSA id 0EDB217E054F;
	Fri, 11 Dec 2026 14:52:42 +0100 (CET)
From: Detlev Casanova <detlev.casanova@collabora.com>
Date: Fri, 11 Dec 2026 08:52:26 -0500
Subject: [PATCH v6 6/8] media: Trace stream on/off when vb2 queues start
 and stop streaming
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
Message-Id: <20261211-v4l2-add-ftrace-v6-6-6204ba8e0db8@collabora.com>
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

Automatically trace stream on/off events for all v4l2 drivers using vb2.

The events are emitted when a queue actually starts or stops streaming,
so that streams started by the read()/write() emulation, or stopped
when the file handle is closed, are traced as well, and redundant
VIDIOC_STREAMON/VIDIOC_STREAMOFF calls don't emit duplicate or unpaired
events.

As vb2 core is not V4L2 specific, add trace_streamon/trace_streamoff
operations to struct vb2_buf_ops, implemented by videobuf2-v4l2, which
takes the client_id from the struct v4l2_fh owning the queue. Queues
without an owner are not traced.

The queue type is also logged so that userspace can identify the possible
multiple stream on/off events per stream.

Signed-off-by: Detlev Casanova <detlev.casanova@collabora.com>
---
 drivers/media/common/videobuf2/videobuf2-core.c |  4 +++
 drivers/media/common/videobuf2/videobuf2-v4l2.c | 24 ++++++++++++++++
 drivers/media/v4l2-core/v4l2-trace.c            |  3 ++
 include/media/videobuf2-core.h                  |  7 +++++
 include/trace/events/v4l2.h                     | 38 +++++++++++++++++++++++++
 5 files changed, 76 insertions(+)

diff --git a/drivers/media/common/videobuf2/videobuf2-core.c b/drivers/media/common/videobuf2/videobuf2-core.c
index 66d5cf1e1aea..7adb62cf5583 100644
--- a/drivers/media/common/videobuf2/videobuf2-core.c
+++ b/drivers/media/common/videobuf2/videobuf2-core.c
@@ -2314,6 +2314,9 @@ static void __vb2_queue_cancel(struct vb2_queue *q)
 		WARN_ON(atomic_read(&q->owned_by_drv_count));
 	}
 
+	if (q->streaming)
+		call_void_bufop(q, trace_streamoff, q);
+
 	q->streaming = 0;
 	q->start_streaming_called = 0;
 	q->queued_count = 0;
@@ -2391,6 +2394,7 @@ int vb2_core_streamon(struct vb2_queue *q, unsigned int type)
 	}
 
 	q->streaming = 1;
+	call_void_bufop(q, trace_streamon, q);
 
 	dprintk(q, 3, "successful\n");
 	return 0;
diff --git a/drivers/media/common/videobuf2/videobuf2-v4l2.c b/drivers/media/common/videobuf2/videobuf2-v4l2.c
index 5a1ee5eb9c0f..fd6a0c7c1a71 100644
--- a/drivers/media/common/videobuf2/videobuf2-v4l2.c
+++ b/drivers/media/common/videobuf2/videobuf2-v4l2.c
@@ -33,6 +33,8 @@
 
 #include <media/videobuf2-v4l2.h>
 
+#include <trace/events/v4l2.h>
+
 static int debug;
 module_param(debug, int, 0644);
 
@@ -604,12 +606,34 @@ static int __fill_vb2_buffer(struct vb2_buffer *vb, struct vb2_plane *planes)
 	return 0;
 }
 
+/*
+ * q->owner is the struct v4l2_fh that allocated the buffers or started the
+ * file I/O emulator. Queues without an owner are not traced.
+ */
+static void __trace_streamon(struct vb2_queue *q)
+{
+	struct v4l2_fh *fh = q->owner;
+
+	if (fh)
+		trace_v4l2_streamon(fh->client_id, q->type);
+}
+
+static void __trace_streamoff(struct vb2_queue *q)
+{
+	struct v4l2_fh *fh = q->owner;
+
+	if (fh)
+		trace_v4l2_streamoff(fh->client_id, q->type);
+}
+
 static const struct vb2_buf_ops v4l2_buf_ops = {
 	.verify_planes_array	= __verify_planes_array_core,
 	.init_buffer		= __init_vb2_v4l2_buffer,
 	.fill_user_buffer	= __fill_v4l2_buffer,
 	.fill_vb2_buffer	= __fill_vb2_buffer,
 	.copy_timestamp		= __copy_timestamp,
+	.trace_streamon		= __trace_streamon,
+	.trace_streamoff	= __trace_streamoff,
 };
 
 struct vb2_buffer *vb2_find_buffer(struct vb2_queue *q, u64 timestamp)
diff --git a/drivers/media/v4l2-core/v4l2-trace.c b/drivers/media/v4l2-core/v4l2-trace.c
index af9464403f95..6862a36031a8 100644
--- a/drivers/media/v4l2-core/v4l2-trace.c
+++ b/drivers/media/v4l2-core/v4l2-trace.c
@@ -7,6 +7,9 @@
 #include <trace/events/v4l2.h>
 #include <trace/events/v4l2_controls.h>
 
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_streamon);
+EXPORT_TRACEPOINT_SYMBOL_GPL(v4l2_streamoff);
+
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_done);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_buf_queue);
 EXPORT_TRACEPOINT_SYMBOL_GPL(vb2_v4l2_dqbuf);
diff --git a/include/media/videobuf2-core.h b/include/media/videobuf2-core.h
index 3ed9a0df21b8..27480e0db3f8 100644
--- a/include/media/videobuf2-core.h
+++ b/include/media/videobuf2-core.h
@@ -461,6 +461,11 @@ struct vb2_ops {
  *			will return an error.
  * @copy_timestamp:	copy the timestamp from a userspace structure to
  *			the &struct vb2_buffer.
+ * @trace_streamon:	called when the queue starts streaming, to emit the
+ *			framework specific trace event.
+ * @trace_streamoff:	called when a streaming queue stops streaming, either
+ *			on streamoff or when the queue is released, to emit
+ *			the framework specific trace event.
  */
 struct vb2_buf_ops {
 	int (*verify_planes_array)(struct vb2_buffer *vb, const void *pb);
@@ -468,6 +473,8 @@ struct vb2_buf_ops {
 	void (*fill_user_buffer)(struct vb2_buffer *vb, void *pb);
 	int (*fill_vb2_buffer)(struct vb2_buffer *vb, struct vb2_plane *planes);
 	void (*copy_timestamp)(struct vb2_buffer *vb, const void *pb);
+	void (*trace_streamon)(struct vb2_queue *q);
+	void (*trace_streamoff)(struct vb2_queue *q);
 };
 
 /**
diff --git a/include/trace/events/v4l2.h b/include/trace/events/v4l2.h
index 248bc09bfc99..a4001344ece0 100644
--- a/include/trace/events/v4l2.h
+++ b/include/trace/events/v4l2.h
@@ -262,6 +262,44 @@ DEFINE_EVENT(vb2_v4l2_event_class, vb2_v4l2_qbuf,
 	TP_ARGS(q, vb)
 );
 
+/* Events for stream on/off.
+ *
+ * These events will be fired every time a vb2 queue starts or stops streaming:
+ * on VIDIOC_STREAMON/VIDIOC_STREAMOFF, with the read()/write() emulation, or
+ * when the queue is released while streaming (e.g. on file close).
+ * client_id is the unique identifier of the struct v4l2_fh owning the queue.
+ * Queues without an owner (see &vb2_queue.owner) are not traced.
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

