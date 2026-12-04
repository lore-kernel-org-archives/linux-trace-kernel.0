Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796396651;
	b=2ONfiy85indCTT4A5eQSd02biovXMQjldVOW5SZokcp7NplMmOfw54+lB6EEF+VtYIHT
	 x0ZpEEtSd7KKYL85oCtYOd/qrnk1IBHFWGbLX54fc6EqkU8cD84VNIJTaMVm1hFuZS+GI
	 Y5u2vWzHpce32w642liWjNoF6UM9Styt3E1MH4I08Gw+I6ruWv75whW0UILw+Jyy4RPS8
	 RLW3WNCZcHJSBgcTejUg1BmDoKlKz3ztXB8JI3L+/ggu8v/n3ZSGhOkBhNY2VKCnPIo8X
	 Ic1sXY1O9xzTYZWuQ82i9ziWKmWUthlAwR2qZBPIiyYeV+h0JW5roqnF8G8VBCPsBmg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796396651;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:Subject:
	 Content-Type:Content-Transfer-Encoding;
	bh=+SMup/lc9YYxl9LqsDDL6950/9nOnlOJ8wJlWiVG/nw=;
	b=wjeUpZGAcq/mlLzEXd/Gd3UgBKUPmHVqJpXg+1G3sROupUmjs91Tnzyy8jrPg8lPcbTg
	 Iau4OvdfVCJUoUklai6+iVoK0+Wc6DaYOdIRSIE/Lw9c3lnDj6K/WAlIn4H+giQKZq+Iu
	 w/KERSJn4ojGJjq/JsDwcrG5fRg0vrcsqIs8x4r6/qhkm8gdrTNDKLGuv9t/nVnxJSJZh
	 7NZLS9tfTI0XwRLGEdgG7r4GK3aN7wDu6qZfMW8Eno/HjLFdVwkwostSDbryBXN2XJRpE
	 BrBhw3u4vV4S6/3cfdVRzejK6ul99I1DE7vXPTHJJ8STbZzDAd4n0Eo8bjZ2gKOohSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld1de7Xz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDBC6606A336;
	Fri,  4 Dec 2026 15:04:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ld1de7Xz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 146721F00934;
	Fri,  4 Dec 2026 15:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796396651;
	bh=+SMup/lc9YYxl9LqsDDL6950/9nOnlOJ8wJlWiVG/nw=;
	h=Date:From:To:Cc:Subject;
	b=Ld1de7XzFY0awOq7zh/WgFYmOAecSb3aZGrq6USb8TuY/EiShjFvXNgwAw7mca5FY
	 IGIcJ5xmrRmGseprGmMEq0Yc3DgeIkBMW5q4eDr0t8X28ddvoQmZQ6FLVb0GRxzcry
	 nAXkCfMTONR2ahgx28HPnivb5Ku8/9tHnLNKTUpAOyUc513i8L5lbyVwSvDBZa0RtU
	 PGHuGU9ueQlnW1Ok+PlROEL9uABrqmVEhnh1+Dc+YQlbc5+vqKBjST0hN40ZID4zDo
	 a71vMaR40ULLmspmQ3Cq9zEoXcRfvVodT+fK8B31SqOZO/qv+7ESVY4VQ0ebTKaRlj
	 EFwgem62tmIqQ==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id 7D112780043;
	Fri,  4 Dec 2026 10:04:10 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:04:10 -0500
X-ME-Sender: <xms:atYSa3ni_mpIofK0-Mga2jMbVMkjZP03n3m3-90sNoMo6Y22QU2wCw>
    <xme:atYSa1r3GR-I2uMyrKfstW-DYwnap1y9Ry_z5Fo0oBgfiJb7pjZvV2KXxWkmB4pPT
    H5EZOBdJ1H5OOmyo5glRZTNylXlJ-pZd01OK7OQsZnc2hco775uWN5z>
X-ME-Proxy-Cause: dmFkZTERbRd3SJaYFBNjUYKe4W2K1Pyzj7XFZxEzdS6hsCHbeFmkI3RLAsoIEbndpTBXk3
    w/BNCwn6oIkPJApbaOG+2sBIi1gHEba15A1AWFDJ0e2VaFbIJ1oI8kt0hHfapXac+KVWVA
    S7Befrg3ViwQdRlbKeEpjNTXdAcj71EZ5KTDNFMg15Wa8trXeTyF0C5T+OMKi562+vWXZy
    EHmKx5wS2BZIVUijT5Op58+Ot9A4T/0/FPe+lBLSogg7WNfK4+XqTTD8rPdIcv0HhRW88V
    K+tYkNy7fmAO56AxvKL6a25TAZas5el8BT7wXVapoJgpSWbsI83YW6PvyebVT5ZhKWV/m/
    8n09YXvzcrhBMlMGXhKZN9izzaYi42PcMD3GtzGH746d2kUMK5wXVg6Rb4qF4YfN284/jz
    1pb/FchXFt75GRSZXgKEepbZ7Rakct3y/2ZSVEzzamdNxwdYUebqeLUXYBXayxHehe7MzA
    DpGb9f1FvwCGVBKK0FsIyVzVXIZ8yMcj7JDNHl692QcRdIYeEXF97ef/lHPh+1sOeH0xDw
    F9eTsKMFQj5LUnDWuKEXsp2J1bO9z2aBfN4BNLFMRgxbUFA4OPRUK2oiF6W5UTS+la997H
    W9Cj/hU3AoaerTI0TIy/3EC+0floqkmCnd5aGPFUbt3uIzzXWdteAV/x9/HQ
X-ME-Proxy: <xmx:atYSa69Y6jAiEtwa0i87uKVP82gDwacY-Q8bkMLtwshKW3XbvNu1Ag>
    <xmx:atYSay3Oxw3HjxXKWjFMUC7o7nnRaxBm-5jZIloB4YwgBF6UX9h8JA>
    <xmx:atYSa_hEZEK2SE11uQWFEDhMRKetfe8vNeFWuq14eS8kfS3O_3hFvA>
    <xmx:atYSayasslFbgJJLoBWWapGnTtgHCY3dX5s9sSHRpRypfoX9o4tmmA>
    <xmx:atYSa7WRtXOlcu86dMi539xVONKkQg3kGe0grjW6pn0S8TcpiVYOXV9p>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 28AC9F60088; Fri,  4 Dec 2026 10:04:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-ThreadId: AASobf7sqXVZ
Date: Fri, 04 Dec 2026 10:03:49 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org,
 linux-trace-kernel@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, jolsa@kernel.org, petr.pavlu@suse.com,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-modules@vger.kernel.org,
 linux-kernel@vger.kernel.org, mason@kernel.org
Message-Id: <20261204130200.15208-1-mason@kernel.org>
Subject: [PATCH] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

perf_trace_destroy() hits a use-after-free on p_event->tp_event if the
trace event's module fails to load after the perf event was opened.

tp_event points into the module's data, and the perf event holds a
module reference to keep it valid. But a failed load frees the module
without checking refcnt, and try_module_get() in
trace_event_try_get_ref() succeeds for a module in MODULE_STATE_COMING:

    module load                       perf event
    ===========                       ==========
    prepare_coming_module()
      trace_module_notify()
        trace_module_add_events()
                                      perf_trace_init()
                                        trace_event_try_get_ref()
                                        p_event->tp_event = tp_event
    do_init_module()
      mod->init() fails
      free_module()
                                      perf_trace_destroy()
                                        tp_event->class
                                          /* use after free */

The fix used here is to take the module reference only once the module
is live.

Fixes: 1c024eca51fd ("perf, trace: Optimize tracepoints by using per-tracepoint-per-cpu hlist to track events")
Signed-off-by: Chris Mason <mason@kernel.org>
---
This is an AI generated fix, on top of v7.4-rc5.  Jiri flagged this
as a potential bug in a different thread:

  https://lore.kernel.org/all/axKQe6swZjR5d65A@krava/

AI generated tests reproduce it with KASAN, and it's gone with this patch.  The
ftrace selftests give the same results as before.

While a module is loading, perf_event_open() on its trace events now fails with
EINVAL.

 include/linux/trace_events.h | 10 ++++++++--
 1 file changed, 8 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de4..93fe5ffc43e3f 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -428,10 +428,16 @@ static inline bool trace_event_dyn_busy(struct trace_event_call *call)
 
 static inline bool trace_event_try_get_ref(struct trace_event_call *call)
 {
+	struct module *mod;
+
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return trace_event_dyn_try_get_ref(call);
-	else
-		return try_module_get(call->module);
+
+	mod = call->module;
+	/* A failed load frees the module despite references */
+	if (mod && mod->state != MODULE_STATE_LIVE)
+		return false;
+	return try_module_get(mod);
 }
 
 static inline void trace_event_put_ref(struct trace_event_call *call)

base-commit: fe6ff8d5d675c01793b9f051d16055dd4aa75244
