Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223919;
	b=HZjX5W/D3KqsmBNEehRhjzMzJKqry1DeT+fc++TrmTNt8yq562rIVfHcy2ZcqYBx1o7i
	 GdPYWZdmBbeqrGKw6205KwwLvv1aHlLs2Vt3D6Jxnof/UEFmgxajL3lMT7rd/Ut0S/4WO
	 TUD5zdoOjWWzmSUglok2Wd4kQ/mDdVSRXja5iO63pSwoUS5v2ilL+zIG6QGD40O+iNOPg
	 ZPTSUpjXhmQDAvpp2xYB77uw28v3/qW4IOjV5W1Eg4xUgBJ5OyV8tSfJyOed7TsHAUHUX
	 +ZtQhwM+do87j9YcI3B5+lEXRDRmRwd3zM5mnmHKrlISSAEssNbzeOuBhjmqhE1dtWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223919;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3VmWmFI0gqTf5cwqAF31E2/39/IAfkPhP/s837wKXoo=;
	b=pbkE6eoyBEAD3+CYUPWIAYkGccCYdXh0Clc/UZJG10N5ruKm/W3UiEHFeAx4WJj7jJvS
	 TnRERKOt1uxCS4hTw6v9q12dDM7kVYMPuoEX9cJwA5A3+tndNL+iQrmV/QKI2WYv+8P9e
	 Mdqb79CqsiTS4mfOQUtrMljahAbjxMPWT/LJ5wd0wtr059mK6w3s0OLGgAhNfJvE7/+GY
	 nm32NU/Q1+G9354qlR8Nke0scOYD0LhXIQ9mVqmTUz9K9/J/SG8G+V+7lWGy3kdmwCTAZ
	 rAyt3GJIepeE7ztao3fAhdBKNFFJUQhdFLs5OroAXCXohhUjd9tH1zJgz2arB0IiDMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EputLRll;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9DB606A327;
	Wed,  2 Dec 2026 15:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EputLRll
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BB9F51F0092B;
	Wed,  2 Dec 2026 15:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223919;
	bh=3VmWmFI0gqTf5cwqAF31E2/39/IAfkPhP/s837wKXoo=;
	h=From:To:Cc:Subject:Date;
	b=EputLRll/N7ipU0X8/YdZbiyXU0mVE5W6LWQC8tfB5xgRin9+MTO4KZzEMc8uPmtD
	 s7y9i/et7YH5SAEb1LzQz7Ng1c3+KHk38Q+qvBT5XMn3ruqePFfwhyiOqwGCFMhWPZ
	 UBaqtYa+lKMkrWkkKPiPx0zYI0FWfGvBQPdyqwFFMeNilaqdJ2cHIpIkO8jz7OVnZA
	 wl2BLu2OzYD20a3i40XkBml4a1IWY2s4AX8Uu7YwtGeihRgC/YGEFb6a3w0AiQC9Ny
	 +b53163u4Z3lsU+Z+yVQ4GPq/QTjQLvWjrj48RPFbbaobBhW5lasN+57egfZ1rrF99
	 t2BFiLwaAtCIQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH 0/3] tracing: Fix readonly backup instance blocking reads and autoremove races
Date: Thu,  3 Dec 2026 00:05:14 +0900
Message-ID:  <179622391385.9100.2915051158917183404.stgit@mhiramat.c.googlers.com>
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

This series fixes three issues in read-only backup trace instances
introduced by commits 2c79da099aac ("tracing: Make the backup instance
non-reusable") and eca33fdab47b ("tracing: Remove the backup instance
automatically after read"):

1. Blocking pipe reads, splice(), and TRACE_MMAP_IOCTL_GET_READER on
   empty read-only backup instances hang forever when
   update_last_data_if_empty() returns false (e.g., an empty per-CPU
   buffer while another CPU still has data, a partial commit page under
   splice(), or reads after TRACE_ARRAY_FL_LAST_BOOT is cleared). Patch 1
   returns EOF (or -ENODEV for the ioctl) on empty read-only instances
   while preserving non-blocking -EAGAIN and trace_poll() behavior.

2. __trace_array_get() rejects opens with -ENODEV as soon as
   tr->free_on_close is set, breaking multi-fd consumers that still hold
   open pipes while reading stats or truncating the trace file. Patch 2
   tracks queued autoremove work in tr->autoremove_queued and rejects
   opens only once autoremove is queued.

3. __remove_instance() calls cancel_work_sync() on autoremove_work while
   holding event_mutex and trace_types_lock, causing an ABBA deadlock or
   UAF/ABA race when rmdir or trace_array_destroy() races with
   autoremove. Patch 3 lets trace_array_autoremove() exclusively destroy
   tr once queued, and makes external destroy/rmdir callers drop the
   locks, flush autoremove_wq, and return -ENODEV.

Thank you,

Masami Hiramatsu (Google) (3):
  tracing: Return EOF instead of blocking on empty readonly instances
  tracing: Reject backup instance opens only after autoremove is queued
  tracing: Fix deadlock and UAF when rmdir races with backup autoremove

 kernel/trace/trace.c | 108 ++++++++++++++++++++++++++++++-------------
 kernel/trace/trace.h |   4 ++
 2 files changed, 79 insertions(+), 33 deletions(-)


base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
-- 
2.56.1.911.g883d8bcb20-goog

