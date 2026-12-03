Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796291637;
	b=y235eVRG+Ehh0HIs4D5LmKhvtkr+/zETgvndJw7BS+9m07udF0rFRvAZ/Ng0AAhaH5Ls
	 4sUaWgXenQwVPPAzEB33RXSs1JO9ObCBPof1LzNt60lyF9pYR2nJo+7h+QwILl5yUe0Ha
	 WLSV3n1NWIVW9/lJCjwnHucVsXvIUZe9iHPdUGQKT3g7lZOswUMUFgcfbpnZOM8HAjRPC
	 A1KfXOkXIz6vV9YihcK5L6Tienhhh7MagMkKc5+7AHoRaR69tX+yPlbuJ252lU2StVS8w
	 ZXqayYT9WotCXb0C+jbPFOln9GMOANjrMzRi4bgkUbGOcOENcyoEJJUzIK3w3NOnDJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796291637;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FPPIjmlyur8Ix+WDnEHTQfrJC6FVUx7zXwbXsKy+bD0=;
	b=CA4wzUGsOz4q+2MHclY/C0OflUWGikOIlxO4WupFDTT5YwZu5XQHlTjE4rr7kiki6rJY
	 D4zOveBYxv8yeNdfKhd+UrTw8oQMVN8PkX1LHTgF0r1x1EJNrALYF/zsrK+nivfFddprB
	 Q7eEgA2nFAux58JYsrhAW4Dd/hJ0TLja2yMCjK4jvW+FUa2Ag53WrAyn6f642zsq6T1ki
	 enNnnWCgAq4Q1BJ6HnLzmJjso1xmVgKxk/solP/x5whIqfaXio0iPLvpMqsUEMLO0cfqY
	 26ILplbnxcT0xVB4u6HrkPjSMWKjjh0fIx6Z6dMlAHQnHUpv4AwvTVxhriZRQuFyykw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGNcJnmQ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84A64606A334;
	Thu,  3 Dec 2026 09:53:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=FGNcJnmQ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501381F00896;
	Thu,  3 Dec 2026 09:53:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796291637;
	bh=FPPIjmlyur8Ix+WDnEHTQfrJC6FVUx7zXwbXsKy+bD0=;
	h=From:To:Cc:Subject:Date;
	b=FGNcJnmQr6rlphHXLqUwTk0oGGUX4EUmId4lJVusMsOuGZpbqSc8K2h3dRHOooKZg
	 11Y5OMWadRiPColPmZf9XGNkjykkVPPyboeSpnrDGhhecOkjHprzGTowTz9DPA9okZ
	 +SYgEF6f0VVSfi0hSMSbeufUKGCqaKyeieW7JZCpD2/I1+nha/7+70th3lUT3KrPNQ
	 BH4i+v+lTjSjnNvwUwUci6H0w2TQ2EPfHaIpuJR4RpzwZm86imTUxi9asdQqdOsztF
	 rFa1oKRSSh8kVWah1K+XeqZ4VxfbeEBXTxr956FoHnHjaeJLlN8P7NYQYjcW50xVtI
	 rr9jexae/tPzQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH v2 0/3] tracing: Fix readonly backup instance blocking reads and autoremove races
Date: Thu,  3 Dec 2026 18:53:52 +0900
Message-ID:  <179629163198.2691692.6206990932650792224.stgit@mhiramat.c.googlers.com>
X-Mailer: git-send-email 2.56.1.911.g883d8bcb20-goog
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
 
This is v2 of the series fixing three issues in read-only backup trace
instances introduced by commits 2c79da099aac ("tracing: Make the backup
instance non-reusable") and eca33fdab47b ("tracing: Remove the backup
instance automatically after read").

The previous version is here:
 https://lore.kernel.org/all/179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com/
 
Changes in v2:
 - [1/3] Check trace_array_is_readonly() before O_NONBLOCK /
   SPLICE_F_NONBLOCK so non-blocking reads and splices return EOF
   instead of -EAGAIN, and return EPOLLIN | EPOLLRDNORM in trace_poll().
 - [3/3] Consolidate trace_array_destroy() and instance_rmdir() via
   try_remove_instance(), and keep returning -ENODEV after
   flush_workqueue() to avoid double d_delete_notify() in vfs_rmdir().
 
1. Empty read-only backup instances block indefinitely (or return
   -EAGAIN on non-blocking reads/splices, or never wake in poll()) when
   update_last_data_if_empty() returns false. Patch 1 returns EOF
   (or -ENODEV for TRACE_MMAP_IOCTL_GET_READER) for both blocking and
   non-blocking callers, and returns EPOLLIN | EPOLLRDNORM in
   trace_poll().
 
2. __trace_array_get() rejects opens with -ENODEV as soon as
   tr->free_on_close is set, breaking multi-fd consumers that still hold
   open pipes while reading stats or truncating the trace file. Patch 2
   tracks queued autoremove work in tr->autoremove_queued and rejects
   opens only once autoremove is queued.
 
3. __remove_instance() calls cancel_work_sync() on autoremove_work while
   holding event_mutex and trace_types_lock, causing an ABBA deadlock or
   UAF/ABA race when rmdir or trace_array_destroy() races with
   autoremove. Patch 3 lets trace_array_autoremove() exclusively destroy
   tr once queued, and consolidates trace_array_destroy() and
   instance_rmdir() so external callers drop the locks, flush
   autoremove_wq, and return -ENODEV.
 
 
Thank you,
 
Masami Hiramatsu (Google) (3):
  tracing: Return EOF on empty readonly instances
  tracing: Reject backup instance opens only after autoremove is queued
  tracing: Fix deadlock and UAF when rmdir races with backup autoremove
 
 kernel/trace/trace.c | 110 ++++++++++++++++++++++++++++---------------
 kernel/trace/trace.h |   4 ++
 2 files changed, 77 insertions(+), 37 deletions(-)
 
 
base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog
