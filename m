Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364415;
	b=5LfArucuhJmytGq5/x8RRNoNhdS9DX8x3maQyX6vBmlkSTARHnkWpVfMQgvvrZ2Ktus+
	 2tzVnkdD0FluEuNa3HmpmDkvlFC/4xuY5H5MdgtYF5VYq6KUwCAOPlFfpUG7FniMnDVdB
	 +sLnNH+YNXPq2NUZvucbL8REJ3Yh2mEEjsIihd157fadieZjzOlMNGmqlLWfwHIgW+Syr
	 wF+Kf5tcrFI7Bj0dMTz9eXMY6yGUZ1TvcBmpkFVkvsoICuqFGIECd62W3W9K7sMbfLdUd
	 b2pu43X6Cud96xIxZeXwzN+GKJNCAdA/hSBcZWyI9zcPl+DowGxHo/Nnhg2N2xxkiyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364415;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=CM407eAGH5qScKHWOeOUvpDNc+LjDDXQEoCJqtxLpCo=;
	b=eJ4UXdIaQdqTjUPDeMt9eEugfwFSVyb+AalYx3hk/K8qYkH+lq14fN4v35qPOQznNfsX
	 R5/qdnfr2sbUapqHI+iy151a0U00IevkhbSlrjPjSzWzBYmQ8vf+cZoadN2/wsDiPTmBE
	 P4Vx+lrkTLkAonFA/fFkcqJsc8h2twLf4G5fJVvkyiEH56uGdasMgoKyKokI6lCP2Yn3m
	 oflBcCnaoQ2TepVeeukgyYSp0hSaFu6++B7jKEqELwxG02wM8tlSYyTqkXp4lG53cMkev
	 NCrNVQOE4uoaL0g4CUhnvtIvJAvZpv8ChcyP1zw20ddilqciWHGbDZzMrO/aj/73jYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOaklFKj;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 86598606A692;
	Fri,  4 Dec 2026 06:06:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hOaklFKj
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 822D11F0093A;
	Fri,  4 Dec 2026 06:06:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364415;
	bh=CM407eAGH5qScKHWOeOUvpDNc+LjDDXQEoCJqtxLpCo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=hOaklFKjrgGPwZwzwuZIGhTpvQxiM2D/SYZYDFLtSbSK2Dj7AP3hJd3SD48VF28u3
	 4L9E8QG/cLmXYqCW9nrpd88V8oIVYt+aNHkSgdMRpfN32ZRnePdLMdtmTUwlC0izcK
	 NhsGRf4EiDULQUFUb69MGgFeEAdtYOsZFgoqZZdnJEpfNvfVbq8MSuY2ZJ4riE0x2j
	 vEMG5YogwF26KX6CBX9jumFNhgWNSKedpXyWMxBekL3kYmrnVT5p8TZ+Hq6pAygQEO
	 I/HJTwFCNKl2YSctx/UI7/orReFp3hizGe5zG52a9yBgrqKOXln2VaIflnCeriP88o
	 99VN+w6UwT59g==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3 1/3] tracing: Hold file reference in splice buffer_ref
Date: Fri,  4 Dec 2026 15:06:53 +0900
Message-ID:  <179636441309.1289712.3872630578310009929.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
In-Reply-To:  <179636440238.1289712.8372580891085333773.stgit@mhiramat.c.googlers.com>
References:  <179636440238.1289712.8372580891085333773.stgit@mhiramat.c.googlers.com>
User-Agent: StGit/0.19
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
Content-Transfer-Encoding: 8bit

From: Masami Hiramatsu (Google) <mhiramat@kernel.org>

tracing_buffers_splice_read() stores a raw pointer to
iter->array_buffer->buffer in each struct buffer_ref attached to the pipe
buffers, and buffer_ref_release() later dereferences ref->buffer in
ring_buffer_free_read_page() when the pipe drains or closes.

However, struct buffer_ref does not hold a reference to the source file
(and thus the owning struct trace_array). If the trace_pipe_raw file
descriptor is closed while spliced pages are still sitting in the pipe
and the trace instance is then destroyed (via manual rmdir or backup
instance autoremove), ring_buffer_free_read_page() dereferences the freed
trace_buffer, causing a use-after-free.

Store a get_file(file) reference in struct buffer_ref for each spliced
page and release it via fput() in buffer_ref_release() after
ring_buffer_free_read_page(). Holding the file reference keeps the
trace_array (including tr->trace_ref, so tracer switches and instance
removal return -EBUSY until the pipe drains) and its ring buffer alive
without taking trace_types_lock on the splice data path.

Fixes: 0c8916c34203 ("tracing: Add rmdir to remove multibuffer instances")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Newly added.
---
 kernel/trace/trace.c |    4 ++++
 1 file changed, 4 insertions(+)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index f153ffedb9d2..e657b01fca37 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -42,6 +42,7 @@
 #include <linux/init.h>
 #include <linux/panic_notifier.h>
 #include <linux/poll.h>
+#include <linux/file.h>
 #include <linux/nmi.h>
 #include <linux/fs.h>
 #include <linux/trace.h>
@@ -7228,6 +7229,7 @@ int tracing_buffers_release(struct inode *inode, struct file *file)
 }
 
 struct buffer_ref {
+	struct file			*file;
 	struct trace_buffer		*buffer;
 	struct buffer_data_read_page	*rpage;
 	int				cpu;
@@ -7239,6 +7241,7 @@ static void buffer_ref_release(struct buffer_ref *ref)
 	if (!refcount_dec_and_test(&ref->refcount))
 		return;
 	ring_buffer_free_read_page(ref->buffer, ref->cpu, ref->rpage);
+	fput(ref->file);
 	kfree(ref);
 }
 
@@ -7357,6 +7360,7 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 			break;
 		}
 
+		ref->file = get_file(file);
 		page = virt_to_page(ring_buffer_read_page_data(ref->rpage));
 
 		spd.pages[i] = page;

