Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796734770;
	b=RilWhLcTVMvGecovHrhKBIFpX26LJ9uCww+JocgpiOOdTGOfjQERFy37SjCsXXL3dldT
	 E11e4AMa5fuKrUOXqFbE+xHz2G03H9WNvWyr76Ab52t3NeIpCd39pj1MRW/XtRFtPdnTm
	 IlH7fdGCVod34A5ljsnci531jdtjyDLLg7upDqVQ8nwuFgluFpz10QRmfl3pxdwPGSZI4
	 UXMgQTV03Tsb0WZeQsEKM285JYQMqsqX2ENFGqlXajKYPf34nLkeZxaOdQyg4EsS5Kvkn
	 JemIHmwg+jAwpk0y+eAxW9go9Pv2shF1m12k5yCoh+/aEF/2tuQRBi4NwYCuvRLdoRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796734770;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=WL+QCmmTGIMmtqhDIL5OcfW4m5bhCAvAUonF6LMh2yk=;
	b=CMZEQkfvqrvgXF0JAJgh8V2/A7b7aYSeqNKa96biRID9b/92mHg8Q6IVFwxlWYqoxpyp
	 U7rehbXopC9f881IiC5SzzRtY4TY9Qv1SkSGUYa4bHzoJlpW6z6cjrFa8OdV++SxCFipI
	 Amp41+KaD03Thci0guxuH3sfKEtnX1sKtudc+JE+pDyKzsY7swH9m8BS1donGIAxPu0Zo
	 cI9o4wvujgNX5qI4HmovD6hnu+Z0C0+dQUYBeWoWBrK0jPFC6qm5bx+IALVyQ5SmWx3ii
	 xfeH4OSMNLIkx8JOrjfMCrCItecg+djexOvXoJGAqAMMPi6HhtGNNmhUYlxu5tANPpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNdy2kNX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC1F7606A31D;
	Tue,  8 Dec 2026 12:59:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KNdy2kNX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1157F1F0092B;
	Tue,  8 Dec 2026 12:59:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796734770;
	bh=WL+QCmmTGIMmtqhDIL5OcfW4m5bhCAvAUonF6LMh2yk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KNdy2kNXN8fAVcHmirvSlxdDSNegHIQiz0U3k2yXsW7rxZgCS6WqM9IK+wAiTVIcu
	 arYO5rWFoRC7OCl8inXm2Qyjywq5HY/OYYvcQJ8L3kZb4zKdx01D6NypzJnPxTWSS9
	 9/zwPZOrydv8loGE5Wr3Qo6T/bW1POjivPX3QTppImDX9DKpXsLJO8Fb8Y9yOqZVQF
	 CE5UX59TNv+HIWNUgB0HNGELcHIlep/Vh8w1t0giMooAsUiWVwaSdvDFLiOivbqZ2g
	 ESS+RJdz/ESBVksWUZLPXjlHT15LKpr91mVtglJ1ydJ2PbW8pcgxe3M1ilrTf8kFIf
	 rHcnGU49hKgiQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Antoine Tenart <atenart@kernel.org>
Cc: rostedt@goodmis.org, mathieu.desnoyers@efficios.com, vmalik@redhat.com, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org, "Uladzislau Rezki (Sony)" <urezki@gmail.com>
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and event file removal
Date: Tue, 08 Dec 2026 21:59:26 +0900
Message-ID: <undine-1796734766408834873-9eec37b410d5c549@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261202162333.168965-1-atenart@kernel.org>
References: <20261202162333.168965-1-atenart@kernel.org>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

On Wed,  2 Dec 2026 17:23:07 +0100, Antoine Tenart <atenart@kernel.org> wrote:
> A probe being executed can race with its unregistration happening on a
> different CPU and lead to a UaF, which can trigger KASAN or crash the
> kernel.
>
>   BUG: KASAN: slab-use-after-free in kretprobe_trace_func+0x68d/0x7e0
>   Read of size 8 at addr ffff888173328390 by task hammer/1619
>   CPU: 32 UID: 0 PID: 1619 Comm: hammer Tainted: G S   7.4.0-rc1+ #1 PREEMPT(lazy)
>   Call Trace:
>    kretprobe_trace_func+0x68d/0x7e0
>    kretprobe_dispatcher+0x128/0x220
>    kretprobe_rethook_handler+0x10f/0x1d0
>    rethook_trampoline_handler+0x181/0x510
>    arch_rethook_trampoline_callback+0xcd/0x160
>    arch_rethook_trampoline+0x2c/0x60
>    entry_SYSCALL_64_after_hwframe+0x76/0x7e
>
> The race is the following:
>
>           CPU 0                             CPU 1
>
>   kretprobe_dispatcher
>     kretprobe_trace_func
>       file = link->file
>                               disable_trace_kprobe
>                                trace_probe_remove_file
>                                  // Frees link after an RCU grace period.
>                                  kvfree_rcu_mightsleep(link)
>                               unregister_trace_kprobe
>                                 unregister_kprobe_event
>                                   probe_remove_event_call
>                                     event_remove
>                                       remove_event_from_tracers
>                                         // Frees link->file.
>                                         event_file_put
>       // UaF.
>       file->...
>
> Looking back at history, disable_trace_kprobe used to have the following
> snippet:
>
>   /* Synchronize with kprobe_trace_func/kretprobe_trace_func
>    * to ensure disabled (all running handlers are finished).
>    * This is not only for kfree(), but also the caller,
>    * trace_remove_event_call() supposes it for releasing
>    * event_call related objects, which will be accessed in
>    * the kprobe_trace_func/kretprobe_trace_func.
>    */
>    synchronize_rcu();
>    kfree(link);
>
> It made clear synchronize_rcu was not only there for link users, but
> also related objects. The comment was lost during refactoring in
> b5f935ee1339 ("tracing/probe: Add trace_event_file access APIs for
> trace_probe") but synchronize_rcu stayed, in trace_probe_remove_file.
>
> Later, a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API") removed the
> synchronize_rcu/kfree pair into a single kvfree_rcu call. This works for
> freeing the link but the side effect of protecting related objects was
> lost, leading to the UaF described here.
>
> We do not want to put back the synchronize_rcu call as it has a
> noticeable impact when removing probes. Instead, defer the freeing of
> the link after an RCU grace period.
>
> The other snippet of the commit mentioned in the Fixes tag was fixed in commit
> fe58f457ad8d ("tracing/osnoise: Call synchronize_rcu() when unregistering").
>
> Fixes: a6ed2aee5464 ("tracing: Switch to kvfree_rcu() API")
> Cc: Uladzislau Rezki (Sony) <urezki@gmail.com>
> Suggested-by: Steven Rostedt <rostedt@goodmis.org>
> Signed-off-by: Antoine Tenart <atenart@kernel.org>

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

Steve, will you pick this?

Thanks,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

