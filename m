Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797946404;
	b=1vWoHs16tY0AK2yrctfcOlpnVWvH9PI1kk2Dv7dbysCClFVePYsi/9vBp9cXoQKKLRJP
	 1yLdyRe7hYmXie5zBv1SYPcoTAuCia0xLQnDJFtWRCR2zGKOCd0J6dW8oDq0nkoQ7jVWB
	 ivXkUWaLA+epycRp/Iyr0PeRsVh3Hju1wj58ayWLlz8vs9KDU3brCwYSsNpSR72nPbmSP
	 hR5x0Ru8k875I9mBgGlpV7frOKtrnFcEJpL23xlNXW7q5IXPOxNTzUioCooBqH6svU3bs
	 KuwjXFTwzlctzLvT+rTkiRd99xBvmYGzO7leQdjgeQuAlsVHvw8jyT0aBueg0aFrAUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797946404;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
	b=CGNRSPPB2IOc3xciYmw+N9W5GdrbG17/C0Om3Y4dnoW2Y+4KbyRwaQ8j3OP8b0kmTdwP
	 0BDXH2NWKmHIovJHijH0ejUeEhRatt5rs9XDCcI7yTqRPU2YgJkN3pbOZiUFtJBrVZpGp
	 J/mX1BFeYq6bKkQThys8h2OmteAfRnecD0Rd0I7kCtajoI2ONOFElbgg/1pISf1PD6yky
	 a+iweqVGLPSUsS+QkJT0Jwlpf/wmANRKirVxNEtv/5qiz5DuE6qxh1bd8R/nB+KoJobbn
	 C9Qq8/uGr+onSsEWieZj7Ky9rUhDiM9iM/3ugsoDuJLhD1XNXw4QBckm0C4Fc5abYww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3445606A337
	for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 13:33:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3445606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BiMHHIT8
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b4cd193b50so341898a91.1
        for <linux-trace-kernel@vger.kernel.org>; Tue, 22 Dec 2026 05:33:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797946403; x=1798551203; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=BiMHHIT8+6FRKerpyg8ZlYywi5/B76Y5PPfVissX/umjgkFh2V1InNYsUNpSxYAHJ1
         r9BB1aR0G6GqzIf83H8X2zQ5sic/Ktg1QrQVieiAE8+mIhxGQu83+qRiK+hBNurYPyra
         aqjYdwuH4OA4pjoegRcxmoe+oXlupjrQ/MbS+tyYwjZxaAPb8q86oRH/I0B1gIVMFj8G
         /r9EL95BeLzvfASkSTKbueUxia0e9efqb0NLyrk6WnlmYfnTB63E6BlbZSdrnVfeSjHS
         UoQ0gwub5A6If6Gj3Y/C1a+BVV7n0i2RvdX+TdKaS4BZ9fwejG+RBAA3X5qeWdXcBAH7
         uwUQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797946403; x=1798551203;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=O/9hUUjHUCCzWnXwcE2qYlSUf2rpz4kESVuGDp4FP7Q=;
        b=gVroac1o2e9Dsc4UGKn4kPHDWLgInHr63ClKV+ERs4td8w+uOdgDM9fX8PbuvO/XJo
         /EYtMIKgoSbTAQAG7mPUYP2APKPA59np4LS08XG7gd8Emb9z7MDf1gp5kScW0CAYup9F
         1bL9biWS8u8vkNCd7z8xvCkdrakUedxAidLxYRQNcTjbCOOgLvUWBIvh0hWl0GXKrBiQ
         ZGEgkT213by2PCRwPP+8WEcnl/GuVjNyGgXPfUOVQNYWQmJmqyyrI3R4rEMKRDPQqXyO
         z845wdans3hH/5y4wODMdzwZtGNmsN6FrceA/BdguVdcyvdL8kV7mMtjxQjB4gcFy7ho
         Zxgw==
X-Forwarded-Encrypted: i=1; AL+hErEVRLOoqpx+0vqmIrE+fGzVrcuMEMobADKsFmDUVJnAC2uFKVuuazisfo71EQLeEak3cP3CIkHbsrgrn8lA4q6y/qE=@vger.kernel.org
X-Gm-Message-State: AB4q+uGs0uTmKUwQqW8vad7mUVtOipcgGgtEvlipX6CstyO9EFtv7G5G
	1vq2AZBH8qiHH3oFWDQp5Eq+hnmOc/0Diu7jsyYyY1PmPM6g3X2hvGEK
X-Gm-Gg: AZFdTZfwP5+XtqjzuxIaj/3aMO+3GFpeH7VRmXUgoIj4uQChCV2/Elx5mfV7xGQ0nAX
	1d0H6twdOPC3ZyMS7mFalDFN9rOZ4EUSJy8t90khxrFq0dhJP1Arl+Wng8uDXfLPz2ibEWUsHUs
	nFXe6/FurSfEk0RVIyBW/U2nsCuRZP2x0W9KFGCm30WOvPknreP+vyofl4Yv1yef60i7CWIEqck
	zyFH27lATPQms9RN7vuImmAS3a8eEPka95OxSu8hJ3jBWNpSzEqFpkcHvl4T1Usut5ymvNndujK
	COi/WDgMJwZgTnJ3HDMnTAHZMnYfzzXBjwYWJMxi+SNl67jVQKAk1/xbqYHvUCx6yeVy0bCVkub
	KceyN7fKQC/Ll4vFwwAkhHgO9AiSK5eXOa3jkDUQ2nJZnOMkTXVyWH28u5ulz/UDfCR7xl2NO1r
	yCBZGyXe22jZQaEt6/pgCdpDOU6+CS9CM5FVdIHuo6iWcDc0vwObpCdqw0gaDwm0VoBHNp+0q9y
	MP51+9zKdMxD429qh+ZvPoHC42HJ76KAS8OX2gpMOR1+a6YnSHvyQLgtPbdH0dgv4oJVLGyukCW
	4n3yLNlCL3+jq9jFNk3VQ1bEgmQTS/xcI1pP9H3Zm7ug3d15/wbJ/RiuekPejYlOjk2v4tYqWqJ
	saxY1N3WUQl3tZHD9AJhBAC2zy/YfT1UcX+5oJ3RDUzX6dWeXD5jPCwflWtYrhFXLTxCgLAS0xZ
	WAcLIp0OmkjainGRyNntyiGpwzBsMzCZP4w8Gai34=
X-Received: by 2002:a17:90b:3b8f:b0:3b5:dd3e:92a3 with SMTP id 98e67ed59e1d1-3bbbbbd1f99mr1900233a91.67.1797946402698;
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
Received: from gmail.com (61-228-86-194.dynamic-ip.hinet.net. [61.228.86.194])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b9a6a30cf5sm18453235a91.2.2026.12.22.05.33.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 05:33:22 -0800 (PST)
From: Kunwu Chan <kunwu.chan@gmail.com>
To: Zhouyi Zhou <zhouzhouyi@gmail.com>
Cc: Kunwu Chan <kunwu.chan@gmail.com>,
	rostedt@goodmis.org,
	Masami Hiramatsu <mhiramat@kernel.org>,
	lance@osuosl.org,
	rcu@vger.kernel.org,
	Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
	"Paul E. McKenney" <paulmck@kernel.org>,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Prevent Tasks RCU stalls during trace event updates
Date: Tue, 22 Dec 2026 21:33:07 +0800
Message-ID: <20261222133308.2162799-1-kunwu.chan@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261218021005.3859623-1-zhouzhouyi@gmail.com>
References: 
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

On Fri, 18 Dec 2026 02:10:05 +0000 Zhouyi Zhou <zhouzhouyi@gmail.com> wrote:

> While running RCU torture.sh (QEMU without -enable-kvm) on PowerPC VM
> at Oregon State University's Open Source Lab, I observed a Tasks RCU
> stall. The kernel under test had KASAN and full preemption enabled.
> 
>   tools/testing/selftests/rcutorture/res/2026.11.25-01.47.53-torture/results-rcutorture-kasan/TREE01/console.log:
>   [   33.880621][   T85] INFO: rcu_tasks detected stalls on tasks:
>   [   33.884442][   T85] 000000000305f20d: .. nvcsw: 2/2 holdout: 1 idle_cpu: -1/0
>   [   33.888292][   T85] task:kworker/u34:1   state:R  running task     stack:26784 pid:91    tgid:91    ppid:2      task_flags:0x4208060 flags:0x00000000
>   [   33.898029][   T85] Workqueue: trace_init_wq eval_map_work_func
>   [   33.903505][   T85] Call Trace:
>   [   33.905300][   T85] [c000000007ca75c0] [c00000000031c7ac] nohz_balance_exit_idle+0x58/0x1e0 (unreliable)
>   [   33.908446][   T85] [c000000007ca7610] [c0000000002aea3c] wq_worker_tick+0xac/0x418
>   [   33.913225][   T85] [c000000007ca7690] [0000000000000000] 0x0
> 
> The eval map worker can spend several minutes walking the event list
> in trace_event_update_all(). With CONFIG_PREEMPTION=y, cond_resched()
> does not schedule. Preempting the worker does not count as a Tasks
> RCU quiescent state, so a grace period can wait for the worker to
> finish the entire list.
> 

Thanks Zhouyi.

> Use cond_resched_tasks_rcu_qs() after processing each event to report
> a Tasks RCU quiescent state even when the worker does not voluntarily
> switch out. 
> 

This looks familiar! ;-)

I just ran into a similar Tasks RCU stall while testing long bursts
of expedited waits in rcutorture on x86 KVM. The writer was getting
preempted in do_rtws_sync(), but Tasks RCU still listed it as a
holdout.

I ended up making the same change in the writer loop, and the Tasks
RCU stall went away in my tests.

> Tested on PPC VM of the Open Source Lab
> of Oregon State University.
> 
> Signed-off-by: Zhouyi Zhou <zhouzhouyi@gmail.com>
> ---
>  kernel/trace/trace_events.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_events.c b/kernel/trace/trace_events.c
> index 49d135bc2fbf..876d40f86064 100644
> --- a/kernel/trace/trace_events.c
> +++ b/kernel/trace/trace_events.c
> @@ -3770,7 +3770,7 @@ void trace_event_update_all(struct trace_eval_map **map, int len, struct module
>  		/* If not updated yet, update field for sanitizing. */
>  		if (!updated)
>  			update_event_fields(call, NULL);
> -		cond_resched();
> +		cond_resched_tasks_rcu_qs();

Reviewed-by: Kunwu Chan <kunwu.chan@gmail.com>

Thanks,
Kunwu

>  	}
>  	up_write(&trace_event_sem);
>  	mutex_unlock(&event_mutex);
> 
> base-commit: 6628e7d4c6b25c8d18f1345e3a20d21829aae7e4
> 

