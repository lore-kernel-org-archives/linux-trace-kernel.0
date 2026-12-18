Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797612458;
	b=nWExD9Q1zekWCu56NZGHOYagXFhBY1KJInVzAjXsjroeOjwCwmCIHM2p/n5EVF4lkuWw
	 PNiRvHSPyz2FLj+cCyV/n5BNZLGh0fAXT60/k5fDCA8nOXCAGS744FyLryNTTXp9wcSpG
	 dCJ5AuagwfM5FSuoSS7sNfP5+17cVKUSFDz4eujfWmodLNw7mLLKXvA7I13NijqaF88Z9
	 q3dT/auvVCJnO7CEUgtLmqWwSFUAMQ2Q24TMpWd8I/dMY4VocE47JRhv4SF126aJrDUA3
	 TQnoUTcUBegQHgV7aSYXmzNrb0zKmg9+1YREirRJPIekJBbg9HScfanv4Cy0hX5uZbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797612458;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BJoZyDSXgBdG0LHfEHos3MMnseojIJSrvCvS5jSHl+M=;
	b=NiZaD9FvOTxstK9ybuee8y8wiaTZQ+D5i1VEjzsEIQ8sZ660mkDRJ7s6m3kzlgxeXm1k
	 v9+EtcUfV4y4pT1iZRGXf+91DaTOdBOq0xubQFh/UVo6a2dJulhj2DdCRha2FYxwLVtsC
	 RboluL/nPid9TBFFImM+6bNt/7lbdjM+d6QieWd+aKh5be8KE9nAwsK4K5cFdLouG8ng0
	 n96xQAnr/oEpHhEFTuSsX3Rexf/IW7lOUWc77ZNt7+Y0ryPTi3s4pGc/jdivMxAQnmnzG
	 iVP9CUbkln0FrqHhNti9lBGANZ0XKyWOstcD2Sd1M/ldvVsax5OHGqx1f6maNSOfLDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkVe7JXW;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C462660A2608
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 16:47:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PkVe7JXW
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1E9D81F000DD;
	Fri, 18 Dec 2026 16:47:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797612458;
	bh=BJoZyDSXgBdG0LHfEHos3MMnseojIJSrvCvS5jSHl+M=;
	h=From:To:Cc:Subject:Date;
	b=PkVe7JXWjsNwctuMk9YRpwhylttURDvzVKWgbc5h2ouldqA/71+zOxfnCzTHQ98As
	 S5f1JYE+EVIjCKTKuq0pa2a7ztJtR65/LOer0X1LBo5vMqiHXKH+Tq23cUutZGB5E/
	 pNICO9wjdHDE/yqksCD+ZazKiwOL9O0tECtbTtXuh+Ea+0ys8Wor78nATcQJykZIWU
	 lkQZ48FSKgphRjBHQ/tmc7lYVKZDhIFoOASzAfTYTKSM0ffKFxQPvrkbaCiK8cryL9
	 jKolI1obVytNyB0xZux5UI7KXL2Ib/IZu4C0cuLuJZr5nhqVvnqPm2oM4vMeheul1I
	 gJeHYqfBPT5mA==
From: Sasha Levin <sashal@kernel.org>
To: Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	linux-trace-kernel@vger.kernel.org
Subject: [PATCH] tracing: Only apply trace_trigger= to the top level trace array
Date: Fri, 18 Dec 2026 11:47:37 -0500
Message-ID: <20261218164737.3543937-1-sashal@kernel.org>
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

trace_array_get_by_name() holds event_mutex while it creates an instance.
Before tracefs is up, creation reaches trace_early_triggers(), which takes
event_mutex again for an event named in trace_trigger=. So a new bootconfig
ftrace.instance and a matching trace_trigger= entry hang the boot:

  WARNING: possible recursive locking detected
  swapper/0/1 is trying to acquire lock:
  (event_mutex){+.+.}-{4:4}, at: __trace_early_add_events+0x2b2/0x420
  but task is already holding lock:
  (event_mutex){+.+.}-{4:4}, at: trace_array_get_by_name+0x2b/0x1c0

Apply the boot triggers only to the top level trace array. Instances from
trace_instance= lose them. They got only the command name, as
trigger_process_regex() splits the string in place: bare triggers worked,
but "traceoff if <filter>" turned the instance off unconditionally.

Found with slockdep.

Fixes: a01fdc897fa5 ("tracing: Add trace_trigger kernel command line option")
Signed-off-by: Sasha Levin <sashal@kernel.org>
---
 kernel/trace/trace_events.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a16..cdf45a9e80180 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -3962,7 +3962,8 @@ __trace_early_add_new_event(struct trace_event_call *call,
 	if (ret)
 		return ret;
 
-	trace_early_triggers(file, trace_event_name(call));
+	if (tr->flags & TRACE_ARRAY_FL_GLOBAL)
+		trace_early_triggers(file, trace_event_name(call));
 
 	return 0;
 }
-- 
2.53.0

