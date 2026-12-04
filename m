Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364423;
	b=ss9Y73GWE643IQo5SRyX+8aG/R90HPO4z8iUxg64fTqp5CNAv5D505fB1jz567d5VlBP
	 nITanLX9jusjZagDUzQr6ASwd0SFXFOsoXtTNo2vFW+d9q3qSFW3d5LA/4q6csyojxZfN
	 EYubOxEKJATUci5cvMBWW+dvIKjGb705Fl9y8uIsWL9SUE2MzBRxY3GFWbx6AmKEo3tkr
	 M+5eel6tEPrb+dp0B+EgEpdfr9gybAGtCd8qn89TRC9awwzcrfF/fxxNeQK8bJ3QsMcD4
	 np1QDJvlt97awcfwf3JsuUVRHMY5nELT7sNgd0uRq6KPyJ74YlkI1FbNi/vEfi4fDKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364423;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=vZFenIM3ts5D6UxflvFm+CL6H4cqRd9NAyQxksDGb6U=;
	b=eUnYq8/qvFTJoD7AKDebmo2DBGsDU/3x6Rx6JTBn7H9dGk/tHoO6As/BIDf3jyd+Avc1
	 +WH3CM95LsBhN0UHUki9suDpmlnnxOCjfVuYHsWE+KTte74+sxd/Et3926MUou3O8a2hj
	 HtdgQ4EnUSu4J3EHGRZ0eind2QcTU+vX1uuN9YG1VGcu0wwlGVF21fRBYkK5/gQKJiBVP
	 qaMLAogs8OF8AdYyKi5keSIkCQFR/hSvuN89DOc+meD0tq9cpuSI/73ShevWylueIKA7e
	 om9MjfcNtn+gjGNC5H2p6xIXa9Gdz602zpcLLomLXnx4MFK6DJSrOKb4qp+F31GGspg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="f2mzheO/";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39A73606A6BE;
	Fri,  4 Dec 2026 06:07:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=f2mzheO/
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 31A871F000CE;
	Fri,  4 Dec 2026 06:07:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364423;
	bh=vZFenIM3ts5D6UxflvFm+CL6H4cqRd9NAyQxksDGb6U=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=f2mzheO/dLDpHOb/8iRyvsd4K7JmAnyVeUGk0uoFqUR8ri/MPCU0j+Fvg/vHPXc1K
	 Vz16BWAetLG0mDVuKP/4v/98rzN4FISDsMmubfAORAjWALzMMonm25XdcLdS7/FD9p
	 Jjb2P2MGtOvlqiersxGHpgFYnu0WYApNdSlY8M/a0rPrqGl6TVrn/tW5/q6eAMS9TG
	 U6DHfrF8g/VfMglsGWzwsO5lAymI4kH/RiR1XsPmrpSU+gMIhCv2d2LXid1CePsnV4
	 UQiSo9eJqlzP3/nW6Ld+LX70BXNaLfUIxJ/2MEJPJT2sh9e5zVL2h+O8KJ+e5xcXpv
	 JGaD4Bmk84xJw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3 2/3] tracing: Return EOF on empty readonly instances
Date: Fri,  4 Dec 2026 15:07:00 +0900
Message-ID:  <179636442070.1289712.13693367599119586413.stgit@mhiramat.c.googlers.com>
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
returning -EAGAIN. Also call update_last_data_if_empty() on the splice
EOF paths so draining a backup instance via splice() schedules
autoremove, and return EPOLLIN | EPOLLRDNORM in trace_poll() for
readonly instances since their buffers are static.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
Changes in v3:
 - Move update_last_data_if_empty() into tracing_wait_pipe() and call it
   in tracing_buffers_splice_read() so draining via splice() schedules
   backup autoremove (reported by Sashiko).

Changes in v2:
 - Check trace_array_is_readonly() before O_NONBLOCK / SPLICE_F_NONBLOCK
   so non-blocking reads and splices also return EOF instead of -EAGAIN.
 - Return EPOLLIN | EPOLLRDNORM in trace_poll() for readonly instances
   since their buffers are static.
---
 kernel/trace/trace.c |   25 +++++++++++++++++++------
 1 file changed, 19 insertions(+), 6 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index e657b01fca37..918cc463b23f 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5346,8 +5346,8 @@ trace_poll(struct trace_iterator *iter, struct file *filp, poll_table *poll_tabl
 {
 	struct trace_array *tr = iter->tr;
 
-	/* Iterators are static, they should be filled or empty */
-	if (trace_buffer_iter(iter, iter->cpu_file))
+	/* Iterators and readonly instances are static, they are filled or empty */
+	if (trace_buffer_iter(iter, iter->cpu_file) || trace_array_is_readonly(tr))
 		return EPOLLIN | EPOLLRDNORM;
 
 	if (tr->trace_flags & TRACE_ITER(BLOCK))
@@ -5376,6 +5376,13 @@ static int tracing_wait_pipe(struct file *filp)
 
 	while (trace_empty(iter)) {
 
+		if (update_last_data_if_empty(iter->tr))
+			return 0;
+
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		if ((filp->f_flags & O_NONBLOCK)) {
 			return -EAGAIN;
 		}
@@ -5464,9 +5471,6 @@ tracing_read_pipe(struct file *filp, char __user *ubuf,
 	}
 
 waitagain:
-	if (update_last_data_if_empty(iter->tr))
-		return 0;
-
 	sret = tracing_wait_pipe(filp);
 	if (sret <= 0)
 		return sret;
@@ -7166,6 +7170,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
 			if (update_last_data_if_empty(iter->tr))
 				return 0;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
@@ -7385,6 +7392,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 		if (woken)
 			goto out;
 
+		if (!iter->snapshot && update_last_data_if_empty(iter->tr))
+			goto out;
+
+		if (trace_array_is_readonly(iter->tr))
+			goto out;
+
 		ret = -EAGAIN;
 		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
 			goto out;
@@ -7417,7 +7430,7 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) && !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,

