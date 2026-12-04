Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796364408;
	b=TUmw36GtgnPIy7V+KZqxeJcZzAcCCuge5JTaiZJvBnBknAp3BluPm1+JYAm2p2mWOe8i
	 GwWNxOh303Ke1Ly3JBpLACHVATWufLhlgPl11iU6bVpWQRLvq3OuPbLuXi02gw7g9NyD4
	 l8rIybB72HlKC5mQT90Uuyd8dGNu5sid7WOsQsc9xNjnGROn2hRM0qGLLwtPdENtSKLRK
	 xwkFVc2qbdzSnqklvxHYRwjcQsU0esadq3qChhEJH5zQFcSLXU9u2I62hAX1GVm89S3qe
	 upr3uRXIk66DiqClrJ8wEHjNjx8CyOUxBGoGogxD0q/CXYKRxavltxzwFaRHRFiyGGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796364408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=49wTj4lE8B4+8MmCsMBYKBEOZj0B8PbKqTd0t86YnOQ=;
	b=2pQ8FQqp68V2g+yrMAtMBQA9U0tKlQcQzcaPgTtHMv8SSULqXWjfraAQf8IWxDgvxp6s
	 9cl1iLybzyzZJdDPJOIRfkUoB/74+XHKvyMtPbzuXzJB0sp7pRXcVU+Y87i4gsDfsfdtQ
	 wQ8smN0sAQb6W8ZoNzngnXga89e9JkOe3fGcJEOMy/AAQSCkgQbaqVOx7Gvvomb/M1hX8
	 GGGo1b5jErfQ37R+T5CbzsHVlKIGrAwkZGT9RvxxdTRXOQlfbCpoEfBYyvcGKYMcEQbXr
	 Vj62SQmlhNqAzR0Xbt5+bPZiyLej4gCHGLSDc6AHJV6Ei0KEmd2u0C8Sm35UNwsla8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpUPiA80;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34764606A337;
	Fri,  4 Dec 2026 06:06:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EpUPiA80
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E627C1F00897;
	Fri,  4 Dec 2026 06:06:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796364407;
	bh=49wTj4lE8B4+8MmCsMBYKBEOZj0B8PbKqTd0t86YnOQ=;
	h=From:To:Cc:Subject:Date;
	b=EpUPiA805KKAhM6uHb/3Df7U9y2D5FGy00oVhBmv9sdBeTV69drhiRMm3uPT0Kz7z
	 XFS46ri+EfYaFcHqgEWU3RjVdpRKJkd/5obTaRVPusBBvbwJWZ846wnw53a9/8jpY/
	 luDS0lkH31zLLo2N36qN9Rx/7rRiI/4uRem98tVwj10wgnFYp6YZ59QC0ju1RhavIl
	 6zmM40y7jTWY1pqJvIl4Ew5NJ/uodcpPCD4XlhwTxlkXluyC4//9SIQs04NIm8DmmR
	 aV0tWod6ZLLQj7+SbscYlzOqvF37M/10sgzqc6INnZns/3/EY0BNGAJM8+UlIZwoAw
	 rKlxWaTwCiffg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v3 0/3] tracing: Fix readonly backup instance blocking reads and autoremove races
Date: Fri,  4 Dec 2026 15:06:42 +0900
Message-ID:  <179636440238.1289712.8372580891085333773.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.915.g69d5ec7298-goog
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

Hi,

This is v3 of the series fixing read-only backup trace instance read/splice
and autoremove issues, rebased onto linux-trace/trace/fixes (a6a40ab36abb,
which already includes v2 Patch 2 "tracing: Reject backup instance opens
only after autoremove is queued").

The previous version is here:
 https://lore.kernel.org/all/179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com/

Changes in v3:
 - Rebase onto linux-trace/trace/fixes (a6a40ab36abb) and drop v2 [2/3]
   which is already applied.
 - [1/3] Newly added to hold a file reference in struct buffer_ref and
   prevent use-after-free when an instance is destroyed while spliced
   pages remain in a pipe.
 - [2/3] Move update_last_data_if_empty() into tracing_wait_pipe() and
   call it in tracing_buffers_splice_read() so draining via splice()
   schedules backup autoremove (reported by Sashiko).
 - [3/3] Unchanged from v2.

1. struct buffer_ref attached to pipe buffers by
   tracing_buffers_splice_read() holds a raw pointer to trace_buffer
   without pinning the source file. If trace_pipe_raw is closed while
   spliced pages remain in the pipe and the instance is destroyed (by
   rmdir or backup autoremove), buffer_ref_release() triggers a UAF.
   Patch 1 holds a get_file(file) reference in struct buffer_ref and
   releases it via fput() in buffer_ref_release().

2. Empty read-only backup instances block indefinitely (or return -EAGAIN
   on non-blocking reads/splices, or never wake in poll()) when
   update_last_data_if_empty() returns false, and draining via splice()
   never schedules backup autoremove. Patch 2 returns EOF (or -ENODEV for
   TRACE_MMAP_IOCTL_GET_READER), calls update_last_data_if_empty() on the
   splice EOF paths, and returns EPOLLIN | EPOLLRDNORM in trace_poll().

3. __remove_instance() calls cancel_work_sync() on autoremove_work while
   holding event_mutex and trace_types_lock, causing an ABBA deadlock or
   UAF/ABA race when rmdir or trace_array_destroy() races with
   autoremove. Patch 3 lets trace_array_autoremove() exclusively destroy
   tr once queued, and consolidates trace_array_destroy() and
   instance_rmdir() so external callers drop the locks, flush
   autoremove_wq, and return -ENODEV.


Thank you,

Masami Hiramatsu (Google) (3):
  tracing: Hold file reference in splice buffer_ref
  tracing: Return EOF on empty readonly instances
  tracing: Fix deadlock and UAF when rmdir races with backup autoremove

 kernel/trace/trace.c | 111 ++++++++++++++++++++++++++++++++++-----------------
 1 file changed, 74 insertions(+), 37 deletions(-)


base-commit: a6a40ab36abb91e698b08cc7a0d3dc9455fcfaf4
-- 
2.56.1.915.g69d5ec7298-goog
