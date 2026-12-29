Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798511216;
	b=r1/qxCKcRb5iR7VMZ68kqKftcjC+W2TSkbLzPmpoIuJ5zrKZPDBaT+PDzkL2DvvTH+BQ
	 hwTy3nVroFISQrUombA7pvuBMfPiR/sblApPwVaPT9hReQbhP9nri38yom2dYHGKsdFZj
	 j1zd3jhaOvjMDykMGCJ7ohW/s6sL2ZzY0iDKxk3xWnYtuV4l+Jp23fqPIMqQlvA/HEQGB
	 kWHDEQArcOVgtvRodJI7SLwTX52Pe5MS9tVN955o6534GaCKwESW5GyP3vjereEXEvX/t
	 C6mRqDgmm7W72EjUFtXHrgJ8v8a9D3uz4PuRnfa6Y4d58u7mD8a74xEVz/IVVPYA97w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798511216;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=R33sDuhZxScgqu5Q5LGLv/1K+c3DFl/OcHsXZRhJgHk=;
	b=XOgmvWWYrVr4ROG6ISFynWxhQq/XS6vM8mgI4I66A3NcsiIRVQkzDOT1IzKMe39p4kqo
	 wJcTrFSoIN+tdo1cNISKULAdwErpoesnuag5fRiuNi7xBABEvPNunHaZskVhzUUEgzcGw
	 dWAvodDA+P+DW9IeZ26bBSHit1F+VDFu0m8/wkZyZOUI36FKmHAlgH2FOKTmR6mNmHGhU
	 Xyn5XTJCkptM31o0pHApNFfClwheS9zrHxbmY1e7/oBu+lwe5tMnwBQpVSvNYFGiHw7+j
	 9hwlZUqMt6VHx7n0iJSr0B7pAjmI4zQel4CO0PHiPlPjEAue1IMubQEdE62ClBMrs9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojanruCU;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3CD05606A31F;
	Tue, 29 Dec 2026 02:26:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ojanruCU
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 19B5C1F000D9;
	Tue, 29 Dec 2026 02:26:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798511215;
	bh=R33sDuhZxScgqu5Q5LGLv/1K+c3DFl/OcHsXZRhJgHk=;
	h=From:To:Cc:Subject:Date;
	b=ojanruCUh05gAWSHGPs/8dB0iS7qoV1NAWSEk3k8Nwt1OUL38CV1eQbWofBxaoeHS
	 cl9Nf/5U4RH9jspsbRJOe6WsA73JtlrSDPVdSkIbJapjOjm5w2cc1YxJb7N8nSOeKN
	 8L4fwLomlm4OzCouVHYq72YDz/6NAwaYtckt5EWNb8yuyxJXHl6WPnZxlDeAYn78Sa
	 J02CX3uZDxra+XicupOQNH7mvhpg7/kuZn1UfogaNRCTsWW5DfFqccILzbltUFeORX
	 2ND2QTF4m4XkvSp/B9Hckdqn+XdtKLUyND+V2HDluEPeLAMQTzOQlwCrnNZUbTiEhR
	 iiRnuB9oHy5tg==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mark Rutland <mark.rutland@arm.com>,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-kernel@vger.kernel.org,
	linux-trace-kernel@vger.kernel.org,
	Sasha Levin <sashal@kernel.org>
Subject: [PATCH 0/4] tracing, ftrace: Fix the removal of function probes and their error paths
Date: Mon, 28 Dec 2026 21:26:49 -0500
Message-ID: <20261229022653.1252141-1-sashal@kernel.org>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

Removing an enable_event or disable_event function probe deadlocks on
ftrace_lock when its event is a kprobe event on a function entry or an
fprobe event that is still soft disabled. Three writes to tracefs are
enough, patch 1 has them.

Patches 2 to 4 are for the error paths of the function probe code. They
need a failed allocation, so they matter much less. I found the bug
in patch 3 when I let failslab fail every allocation of the writes that
add and remove a probe.

  1: the deadlock
  2: a failed ->init() takes the data away from the functions that an
     earlier command added: NULL pointer dereference for traceon and
     traceoff probes with a count
  3: a failed hash update in the removal ends with the probe freed
     while it is registered
  4: free_ftrace_func_mapper() hands the wrong pointer to its free
     function. Patches 2 and 3 leave it without a caller that could trip
     over it, but it is still wrong

Tested in a VM with KASAN and lockdep, on trace/fixes and on mainline:
the hang, the oops and the use after free come on the unmodified tree
and are gone with the series, and the probes do their job, also when
each allocation of the two writes fails in turn.

Not fixed here: event_enable_func() leaves the event in soft mode when
its own allocation fails. There is a patch for that on the list [1].

[1] https://lore.kernel.org/all/e70446565a4fad88910460d2f78ead19dde5bd44.1797036808.git.kyuwon.cho@skku.edu/

Sasha Levin (4):
  tracing: Fix deadlock when an enable_event function probe is removed
  ftrace: Free only the new functions when ->init() of a probe fails
  ftrace: Remove nothing from a function probe if the hash update fails
  ftrace: Pass the data to the free_func of free_ftrace_func_mapper()

 kernel/trace/ftrace.c       | 33 +++++++++++++++++++----------
 kernel/trace/trace_events.c | 42 +++++++++++++++++++++++++++++++++----
 2 files changed, 60 insertions(+), 15 deletions(-)


base-commit: bc0a931e0dbc577a668a14e7fa02e261e81bb42a
-- 
2.53.0

