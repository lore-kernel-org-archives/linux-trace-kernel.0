Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796679769;
	b=aVmTa0FKBij6hRyYH/r8D4DiMZDjwJbHh7oU+latVmCRwoAUbpi9av5/9Q5lBsaYsm7s
	 VwgcdptHr/tVjNYp/bvjZA8mW9rUTd3wgA8kquE7y/wgs0YD/uyx8Uee47h/VFnhXND59
	 E8m6KVejnQNLPkyf/Cq9M+LkxmMk82wz/+9pDmeZrHTX768zYpMcdZZITmaCYJaFX4+ik
	 rUrE14YBftqI+xENwaPYB/jFhSTJ/bI4lpS4stKdzx+FTh6jzKCtNtUcD0TcthC1V4P9k
	 izJAy2pEvTeCNsYIHJy2vtFkBoHqnucTwYjX8+IKGxDtPzfdk3n1TT7Z6qMLXK2XmwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796679769;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:X-ThreadId:Date:From:To:Cc:Message-Id:In-Reply-To:
	 References:Subject:Content-Type:Content-Transfer-Encoding;
	bh=UBbeLpWBaZQy82BX8sv87o0QtcaKw0QOuiPnQY40NNU=;
	b=LL3HIb9tykoQ9eC59/brGxvk1bPhn573MzKIGdofYU6dTGbrNb2Yzg7VL1n9ft+/vMR1
	 C0pFgwKI9aMHXFrpiS22Jr/uk6bCi5HZCm5X5oo00fM1JbO8wRiziyNvUukZ0JxbJZiJ0
	 vOhPGK0C0jR4j9U9SAB8TeSWigAlvI5VtNNZEhyPsLs9HWLq8+edZh982WrafSGVItOtY
	 vXyZQiFzaww8O3YtXovVbomwKTZLhFuE8FswZvehELu4hmirbLgdbX6m6ZhGARnEAAS3+
	 BcCiVp5Ija30sBeyNtkj203zqgFxcdrprsdZ24bveti4LkCSt3aOWXglqKngm/Fy2Nw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljtJdXIo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0883E606A32D;
	Mon,  7 Dec 2026 21:42:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ljtJdXIo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 40F041F00A17;
	Mon,  7 Dec 2026 21:42:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796679768;
	bh=UBbeLpWBaZQy82BX8sv87o0QtcaKw0QOuiPnQY40NNU=;
	h=Date:From:To:Cc:In-Reply-To:References:Subject;
	b=ljtJdXIoMxdNE6WVj7yeWJTquUHGQc44dUdV0eX6ig6UzNT0whpSgyOdT5ELYwdS8
	 /LZdcyga+HpObpiboZkqRQEKUEXPPR7f/If5/hEcCeYSWCPbEBMhl00VYLWI0KAtNr
	 peVeMTgU3NREUOrCgMLxsNBZDdpZUngT1bwsFoxLKCIVBudUlUlrdi2gAfL79ubH+4
	 wh+/ghBnx8jcmFYPgy9b0GkwdSj+XxEjheSwQDDsgF4t7BvYOletYFsKyc9I6lfT98
	 iy1tJLLalI93Dql7qF6LtG4ePC7EzJsl1mo903BuiGpWQdVRtyfWB9NpVYQ/fWMtWs
	 8LkgwiMh6Uvfg==
Received: from stl-compute-04.internal (stl-compute-04.internal [10.204.2.64])
	by mailfauth.stl.internal (Postfix) with ESMTP id CC9E6780043;
	Mon,  7 Dec 2026 16:42:47 -0500 (EST)
Received: from stl-imap-13 ([10.204.2.104])
  by stl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 16:42:47 -0500
X-ME-Sender: <xms:VygXa6NLimetVs1PkRz2pMFnEbovg1Hm_bDFgJSSA-q06EMKoMv9ww>
    <xme:VygXazx6qUXIEa7yPlsZ65ZNT-jvfpGvgLyPJx-M4dJLUon060t_EKFuZmqiSbAHO
    8M5bJnA2U4goGqAYW8xJLts2vTRLRAFzhSvPqT-tsW9MHkavhoCAl8>
X-ME-Proxy-Cause: dmFkZTEY6Jg6dYpnOxzQe2/BpMnxDBSEyPc/UoQq4hBkjfFsm4diyXbiOYKpx/gBjTBImU
    ehDLHx/PP5oJzaFnrXxEpLZ5qutCmaS87RAm3aosVzuJevtg3aova7h2xSQeT3ovy6fOms
    HslCneMO/4v1hkd/emjr7EguQH6x/kJ0Z2pvL/DpPBZhU3tKXNzqFKtzyrkrLySERJ0On5
    2cCNt8nSxqQ0ht4BNFPOrcu7GOEkSF30FMBjbydQ6cBnSixkNoreCRnDkl/VxgPVsGsX2C
    b8AAsypFRdEHE/7HXXyI0QzxyEVyHGWy52VdjrtgBjMuUQt7pAAe/rYXaAlqQy3iwlEHb1
    vSzQKMtpCv0TyxjzxJ6XBPOuOgCxsm1TZ0zPupnWCxjqOv7ueAIZ7w+fqRfKxvNZFDuQ2B
    8EhdEOuEKJyS3K7S+G/vgBnA029BPNHHqToXYW6oMrCLqhGUrtdNhOflUq3RCv17BC7vjV
    uR1BIRqjqeaO10nobaA8H3rVIAMXHB6CeiWGxhoa+1qDNpqwpYxY3463Frx8jfPU6+dtVl
    pml62COZMTv1VSM7dWa/XvMC2RjvC1N/x0fy1K7JeQcO0xgUAqUDOH5Yusq06VmORx7ipW
    SotuofBPealac19M8RaF2hT3GnS3S1oU9cQX+4VkuGoEtTeEIqbw1x/E7m2g
X-ME-Proxy: <xmx:VygXa0V_W8ABOizmPqEJxUiO8DPEvbujt0dDpHFTvW88XhvElQL_6A>
    <xmx:VygXa0BAMkQBo57Nax-tvL8l12gPjkO0lLBcCG1kA34pvf-iVHoS1A>
    <xmx:VygXa3EBEDr4K8slPX1qSqfwEqcxwzDxIvwHbaR6VBsEjM-PmFdU9g>
    <xmx:VygXawdS6sQijjXw7mTrdVB5tWz0O5t4cD_JJUNKndgHWoBrsmKRSg>
    <xmx:VygXa0-DNTZcy092UO2cndJyHNDn7Xc_-oawpeOtCN_XC_lG5mG_vkHY>
Feedback-ID: iccae4b50:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 9AB31F60088; Mon,  7 Dec 2026 16:42:47 -0500 (EST)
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
X-ThreadId: AaFrYcZdFvaR
Date: Mon, 07 Dec 2026 16:42:27 -0500
From: "Chris Mason" <mason@kernel.org>
To: rostedt@goodmis.org, mhiramat@kernel.org, petr.pavlu@suse.com,
 linux-trace-kernel@vger.kernel.org, linux-modules@vger.kernel.org
Cc: mathieu.desnoyers@efficios.com, mcgrof@kernel.org, da.gomez@kernel.org,
 samitolvanen@google.com, atomlin@atomlin.com, jolsa@kernel.org,
 ast@kernel.org, daniel@iogearbox.net, andrii@kernel.org, eddyz87@gmail.com,
 memxor@gmail.com, martin.lau@linux.dev, song@kernel.org,
 yonghong.song@linux.dev, emil@etsalapatis.com, ihor.solodrai@linux.dev,
 mjambigi@linux.ibm.com, bpf@vger.kernel.org, linux-kernel@vger.kernel.org
Message-Id: <20261207201254.15208-4-mason@kernel.org>
In-Reply-To: <20261207201254.15208-1-mason@kernel.org>
References: <20261207201254.15208-1-mason@kernel.org>
Subject: [PATCH v2 3/4] tracing: Reject event references on coming modules
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

A perf event on a module's trace event causes a use-after-free if the
module fails to load.

The perf event takes a reference to the module to keep the trace event
valid. But it can do so while the module is still loading, and a failed
load frees the module without checking refcnt:

    module load                       perf event
    ===========                       ==========
    trace_module_add_events()
                                      perf_trace_init()
                                        trace_event_try_get_ref()
                                        p_event->tp_event = tp_event
    mod->init() fails
    free_module()
                                      perf_trace_destroy()
                                        tp_event->class
                                          /* use after free */

The other users of trace_event_try_get_ref() have the same bug.

The fix used here is to allow the reference only after the module has
loaded.

As a result, perf and the other users can no longer use the trace events
of a module that is still loading.

Fixes: 1c024eca51fd ("perf, trace: Optimize tracepoints by using per-tracepoint-per-cpu hlist to track events")
Signed-off-by: Chris Mason <mason@kernel.org>
---
 include/linux/trace_events.h | 2 +-
 kernel/trace/trace_events.c  | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/include/linux/trace_events.h b/include/linux/trace_events.h
index 7a0aa23825de4..b46b1cd110f41 100644
--- a/include/linux/trace_events.h
+++ b/include/linux/trace_events.h
@@ -431,7 +431,7 @@ static inline bool trace_event_try_get_ref(struct trace_event_call *call)
 	if (call->flags & TRACE_EVENT_FL_DYNAMIC)
 		return trace_event_dyn_try_get_ref(call);
 	else
-		return try_module_get(call->module);
+		return !strong_try_module_get(call->module);
 }
 
 static inline void trace_event_put_ref(struct trace_event_call *call)
diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
index 60720d9236a16..396906a7c38e9 100644
--- a/kernel/trace/trace_events.c
+++ b/kernel/trace/trace_events.c
@@ -4238,7 +4238,7 @@ find_event_file(struct trace_array *tr, const char *system, const char *event)
  * This function will look it up and return it if found, after calling
  * trace_array_get() to prevent the instance from going away, and
  * increment the event's module refcount to prevent it from being
- * removed.
+ * removed. The function fails while that module is still loading.
  *
  * To release the file, call trace_put_event_file(), which will call
  * trace_array_put() and decrement the event's module refcount.

