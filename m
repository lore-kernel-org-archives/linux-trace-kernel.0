Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291645;
	b=TkH1A7CT0uI5ETjFt2QUoKtM5QGuzsrJtSX6JEx3aqJS4S+3z70ihyTfbglsByWLUKNT
	 2zN7b8Vi3s8JlzvbJKj6UFxU6HiUB10KORYeeLKpueUdmrmAeyz/Q+961GjUIhL5w3WoF
	 1zpHXp/dcgmyvbJR+4F1gu+Shppl8FgwDCob7RAzyJlh48mzd9nXgYNklDjp1bZJZW0UM
	 OkXSzldPLFmSFg+ojvmjdeO3R4QpOIRDAOtUmVoK0gmLMN0ULKHCF9BQ3Uu73uC5GvV0G
	 7MMHj0rD5V/+qYdRXDuqbVQTl6qzfbb9YZ2j/VniJha1kQ3vnjEHT7qJPvH0YEsH8fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291645;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=I0o35394GQLxbUvAdCeN7/E4nsVmqeZtl+u3p1VuBDI=;
	b=fKivPeU8kS+CgCbp9IpV7nE1/wgDnHh+PtIJA0Ho2yQmPsVStlOXj22J7jIcSN425xfz
	 bvWliuLiczIaYszmx122jBnTNCJ/mXXCorEwzNSAPOqKL9psP6fA1g/yrYahxffOro1br
	 k7298sg5ExGNZk+ZjifA/PdsJLQBAsSc/IQo8a61Lts9A33OK+YPl/OEmIVc3uhVCKRGL
	 pz2qE9Os5BaAw+MrjWYmQPg43DhgPIX80O1PDX/hayk7URg53zHjuOvxVTBXGksR2Exxz
	 dsHzmw7+aorR5U8+U0MFy4s/De6rgOL1xpNGa/WuEz1w71x1Ko4/z6eaQOrwcxroJsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoZEDjxP;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DE59606A32C;
	Thu,  3 Dec 2026 09:54:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WoZEDjxP
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA0981F000C1;
	Thu,  3 Dec 2026 09:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291644;
	bh=I0o35394GQLxbUvAdCeN7/E4nsVmqeZtl+u3p1VuBDI=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=WoZEDjxPQC3U9ml48pyP9ok6kEmWn59wJBIcOJI/NMnCNtclAYOLXdb43RHqPhcPF
	 /AFO4RNn6Mecxt2qUYbO9k3ZA/bUOK5tgmBExzdY59waOWFp1XKFUMmX3CCxgNPS2U
	 NGa1MSD9owMvIbIenZnp9xyNU6VbwpjGm0kZLz5eFe3A2wqbjEiBtkSiHykxZTExKr
	 ZONcLgr/Uz4r2MXPb2TS5DZcPi25HT72CYkvT75k203L4KXe5kkL3rSzX+z8C5iAa/
	 vEH0oPIxyiYL69oRLIulSwUafxPTvq5vzCpns/8AZBEv0wlHHh3qgK179b1Jz8t0T+
	 lQiDIfk+IwGpQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 1/3] tracing: Return EOF on empty readonly instances
Date: Thu,  3 Dec 2026 18:54:02 +0900
Message-ID:  <179629164246.2691692.4666270506346866296.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To:  <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com>
References:  <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com>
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

Commit 2c79da099aac ("tracing: Make the backup instance non-reusable")
marked backup instances with TRACE_ARRAY_FL_RDONLY so that no new events
can ever be written to them.

However, when no data is available and update_last_data_if_empty()
returns false, blocking pipe readers still hang indefinitely in
wait_on_pipe() / ring_buffer_wait(), non-blocking readers return -EAGAIN
as if more events might arrive later, and poll() waits indefinitely (or
fails to report readable when unread data is below buffer_percent). This
happens in several cases:

- Reading a per-CPU trace_pipe or trace_pipe_raw on a CPU whose buffer
  is empty while another CPU still holds previous-boot data.
- Calling splice() on trace_pipe or trace_pipe_raw when the CPU buffer
  is empty or only contains a partial commit page (which cannot be
  spliced as a full sub-buffer).
- Reading an empty readonly instance after TRACE_ARRAY_FL_LAST_BOOT has
  already been cleared (for example, while another file descriptor still
  keeps the backup instance alive).
- Issuing a blocking TRACE_MMAP_IOCTL_GET_READER ioctl on a readonly
  trace_pipe_raw file.

Check trace_array_is_readonly() before the non-blocking checks and
blocking waits in the pipe read, splice, and mmap reader ioctl paths so
they return EOF (or -ENODEV for the ioctl) instead of blocking or
returning -EAGAIN. Also return EPOLLIN | EPOLLRDNORM in trace_poll() for
readonly instances since their buffers are static.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

---
Changes in v2:
 - Check trace_array_is_readonly() before O_NONBLOCK / SPLICE_F_NONBLOCK
   so non-blocking reads and splices also return EOF instead of -EAGAIN.
 - Return EPOLLIN | EPOLLRDNORM in trace_poll() for readonly instances
   since their buffers are static.
---
 kernel/trace/trace.c |   16 +++++++++++++---
 1 file changed, 13 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index fa65ef8d7fbe..b431606c6375 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5339,8 +5339,8 @@ trace_poll(struct trace_iterator *iter, struct file *filp, poll_table *poll_tabl
 {
 	struct trace_array *tr = iter->tr;
 
-	/* Iterators are static, they should be filled or empty */
-	if (trace_buffer_iter(iter, iter->cpu_file))
+	/* Iterators and readonly instances are static, they are filled or empty */
+	if (trace_buffer_iter(iter, iter->cpu_file) || trace_array_is_readonly(tr))
 		return EPOLLIN | EPOLLRDNORM;
 
 	if (tr->trace_flags & TRACE_ITER(BLOCK))
@@ -5369,6 +5369,10 @@ static int tracing_wait_pipe(struct file *filp)
 
 	while (trace_empty(iter)) {
 
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		if ((filp->f_flags & O_NONBLOCK)) {
 			return -EAGAIN;
 		}
@@ -7159,6 +7163,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
 			if (update_last_data_if_empty(iter->tr))
 				return 0;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
@@ -7375,6 +7382,9 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 		if (woken)
 			goto out;
 
+		if (trace_array_is_readonly(iter->tr))
+			goto out;
+
 		ret = -EAGAIN;
 		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
 			goto out;
@@ -7407,7 +7417,7 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) && !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,

