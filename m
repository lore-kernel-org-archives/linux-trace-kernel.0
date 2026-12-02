Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223928;
	b=gQ0Oy3wH1mdcRNlZH19nXcCQgro3TrHm2K0Wuwv+wFkCXKSh3O+TKV8nfJ8tKyO+6EMq
	 /QfCoOTiiM482+eLldJBndbaFqYty1xe6V0UY3TIKkFSJhRbcCkvnt3rFuzTdkF+KIwFH
	 5FSBu3fBA9dxoHaJfrIVuFwkqN+Gxvq12G+aUMZxe+0Cdwo84IhgIhNPFawfuIriS0b9r
	 YZ3pJgIGrsaWyOLx7JNrQwCN+fU1cFhqVp0Jbq/TO3ktOqSjd7sSXJqPtZ4voZrDtWhWe
	 5NcJkC7C3EPjIE36iRmVcZ632uP8xoXMpPgxJVzYmHws9IvwOQgJfDY9v+pH2VGHYAw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223928;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=D6hE+0OrdYegXK9W0crZpt7qAr0OMrUMamz+UziO9Q4=;
	b=SlETIfv3sYY+l0xqoUVVQVAOTZRodODilVtuBxZZkeoamqpTWJxh22Z26z2GzwGRpGuI
	 Sc8L0UVwx1QzA2gCdnlQ0uhSsz0W70fMrpdxsD+RVLlJdYaNILQtxOYhALY2MYRPhgHIu
	 hSV/+Qc8QxXl6yCJoKlEsKykr6rSkF2iYpB0BQt8O4I8+fUhP7zO2b0MaOkgs74p8GSMA
	 4jpsBTPes9/RL3mSEPK57Bi110bK9j3/gk2yxVXDmbVVDV/BloLk1mqfAYei/8dZCC7bB
	 qkzOzzqfmKbXO3JhEK7Y/3rRQ4JyWUGa+OvHmcb0LYR0hOiTGjASOClrZ8FMg0AGjWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAQyX+Bt;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5C8D5606A334;
	Wed,  2 Dec 2026 15:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UAQyX+Bt
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A3F761F00897;
	Wed,  2 Dec 2026 15:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223927;
	bh=D6hE+0OrdYegXK9W0crZpt7qAr0OMrUMamz+UziO9Q4=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UAQyX+BtyLGgYnNYhlXpOejLkPkWSaZm7/Ey7t5aRkRAZPMCfIp7Adz2TKw/L6jP+
	 NeyMqEZ1T1Abh5xrl0IPiadgzl8qS2YYGXi0LabRl75dUr9CgAfOTlrknzeI5X3dL2
	 NpQQIhPk3dgCSu1HIdH0W1DJM4163luOMw64bY6ak2sVyvTh3CqJP14X4JWLf2W2VQ
	 gELyg/ztGVtnIMiXb3YBCiyLO+vEAKTMBSYX7ICQvCZjqBTcYkWstHeSw1iYZ46mMG
	 Ky1irmud2vLxzCnLah11FfLQDlh8rxyzJNoZa29Ranconwdk2psO2ReZ9Y69TUQB45
	 0wPkwPKIj+ILQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 1/3] tracing: Return EOF instead of blocking on empty readonly instances
Date: Thu,  3 Dec 2026 00:05:25 +0900
Message-ID:  <179622392524.9100.16116215155087290630.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
In-Reply-To:  <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
References:  <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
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

However, blocking pipe readers still enter wait_on_pipe() (or
ring_buffer_wait()) and hang indefinitely when no data is available to
read and update_last_data_if_empty() returns false. This happens in
several cases:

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

Check trace_array_is_readonly() before entering the blocking wait in the
pipe read, splice, and mmap reader ioctl paths so they return EOF
(or -ENODEV for the ioctl) instead of hanging. Keep non-blocking -EAGAIN
and trace_poll() behavior unchanged to avoid breaking non-blocking
readers or causing poll() spin loops.

Fixes: 2c79da099aac ("tracing: Make the backup instance non-reusable")
Cc: stable@vger.kernel.org
Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
---
 kernel/trace/trace.c |   18 +++++++++++++++---
 1 file changed, 15 insertions(+), 3 deletions(-)

diff --git a/kernel/trace/trace.c b/kernel/trace/trace.c
index fa65ef8d7fbe..1a355f919fdb 100644
--- a/kernel/trace/trace.c
+++ b/kernel/trace/trace.c
@@ -5373,6 +5373,10 @@ static int tracing_wait_pipe(struct file *filp)
 			return -EAGAIN;
 		}
 
+		/* Readonly instances can never receive new events. */
+		if (trace_array_is_readonly(iter->tr))
+			return 0;
+
 		/*
 		 * We block until we read something and tracing is disabled.
 		 * We still block if tracing is disabled, but we have never
@@ -7162,6 +7166,9 @@ ssize_t tracing_buffers_read(struct file *filp, char __user *ubuf,
 			if ((filp->f_flags & O_NONBLOCK))
 				return -EAGAIN;
 
+			if (trace_array_is_readonly(iter->tr))
+				return 0;
+
 			ret = wait_on_pipe(iter, 0);
 			if (ret)
 				return ret;
@@ -7375,8 +7382,12 @@ ssize_t tracing_buffers_splice_read(struct file *file, loff_t *ppos,
 		if (woken)
 			goto out;
 
-		ret = -EAGAIN;
-		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK))
+		if ((file->f_flags & O_NONBLOCK) || (flags & SPLICE_F_NONBLOCK)) {
+			ret = -EAGAIN;
+			goto out;
+		}
+
+		if (trace_array_is_readonly(iter->tr))
 			goto out;
 
 		ret = wait_on_pipe(iter, iter->snapshot ? 0 : iter->tr->buffer_percent);
@@ -7407,7 +7418,8 @@ static long tracing_buffers_ioctl(struct file *file, unsigned int cmd, unsigned
 	int err;
 
 	if (cmd == TRACE_MMAP_IOCTL_GET_READER) {
-		if (!(file->f_flags & O_NONBLOCK)) {
+		if (!(file->f_flags & O_NONBLOCK) &&
+		    !trace_array_is_readonly(iter->tr)) {
 			err = ring_buffer_wait(iter->array_buffer->buffer,
 					       iter->cpu_file,
 					       iter->tr->buffer_percent,

