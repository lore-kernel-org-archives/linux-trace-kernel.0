Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797077953;
	b=i33ftEThQhh6zlWXzEIPWcN447Q3bet+yl5y+GvfU/f1J47JJ/jBohRp9J5PXWHz8WGR
	 307cxF7VtQmvC8+B5kmmWqyeBCPu2Aw45IPX751v3ZikLLHxKcsVLRMJZwJLl6rOL2XAm
	 Ni4HEsQV+A1903jyqORTi7jviCuhLAEV/zlSenPUVtixGl5FbjOD9AN/k+/TQnxrtL/1q
	 PtBDzjjTyUYBvp50u8xDbocraPCmx+pO8zbiJIzJPNzRAw66QYK0tx/AwmczFXiIkCnti
	 C9eIcE4XcVDjNTRLeYVh8tDeAdac8/fy/AwWAVhSlQkpMxvoGWtQaVmQK6L9/08q1zQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797077953;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=x+cJZLobEU850+yDV/+QOBAJ9Jz/pTK7BTJUgiUSadk=;
	b=qwt+jZcPCjLdnYISq5j+MEiIsKgPfPcRa92tHZbFULn7/vTws9v1drdLl71S+vpGKA2E
	 A6AzaSIBVfpglyojA1rHnjfo7rIpP4hnzgIlbqhTaZt226zcc/nIZoh3WibaZtwnXPhls
	 Vy87o1ad3fxb9mqu9IfEXLF9zosKK6GPb5VIwsBEFgTIBGxUyGh8/dAwwfw33cGASJTa6
	 a9NKUKSd8mME+mf+1EH+vyv0JXsHVkkA8IEsLTR3gVMI2AkJ0KuwzmCYuTA7bNhuzWha+
	 lBWii8wE3/U2i1NBPJHYvNTjSL1NjOC3zYGxqEJCG0ieAUYtUob/YHbNdRrijKKM2aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN6YNdQX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0CB13606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sat, 12 Dec 2026 12:19:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=aN6YNdQX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DFB1F00936;
	Sat, 12 Dec 2026 12:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797077952;
	bh=x+cJZLobEU850+yDV/+QOBAJ9Jz/pTK7BTJUgiUSadk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=aN6YNdQX3gNb5le1o5O0fExZAzbNKmXp82kSZj8OIts4j6RIfzaqxIx7+MRzJYiDs
	 zNEz437sRQksmQ0BPQyNPLigxo6cSDpDstfHwZpajxyPGuyazEyqBoONw8sxC70sa1
	 zR4SPyaUl5PnVyVCKuLXvc0fINRPB6Twdb9c50gDgB8IBZGrar93FKe3Vh7cBMYhcB
	 iBsDHlsNgWE1puLTx+jV1PlN0Tesz8oNkzxLmH6c/kKQUTR31BY2zPkpN2v2yVHYez
	 MSDhiypjZpj3N4yIXkTdQZ8053bXD1AeLegQQOVKOsbUmOFdXer8GDj7FzkyugSs9N
	 v/c2+tozBzZCA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v5 3/5] kprobes: Clear KPROBE_FLAG_DISABLED in enable_kprobe() when disarmed
Date: Sat, 12 Dec 2026 21:19:09 +0900
Message-ID: <undine-1797077949896949775-f1831f2022b42dfa@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-263995@kernel.org>
References: <20261211154039.55657-1-mhiramat@kernel.org> <20261211154039.55657-4-mhiramat@kernel.org> <sashiko-outbox-263995@kernel.org>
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

Hi,

On Fri, 11 Dec 2026 16:42:29 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Medium]
> Can holding kprobe_mutex across synchronize_rcu_tasks() stall module
> management and trigger hung-task warnings?
>
> Under PREEMPT_LAZY or with long-running CPU-bound kernel tasks,
> synchronize_rcu_tasks() can block for seconds to minutes, which is why
> 06e0d3b89da1 ("kprobes: Make optprobe optimizer multi-generational and
> asynchronous") avoided synchronous Tasks RCU waits under locks.
>
> While kprobe_mutex is held here, kprobes_module_callback() blocks in
> TASK_UNINTERRUPTIBLE on every module load or unload, and kprobe_optimizer()
> (woken by kick_kprobe_optimizer() in flush_unoptimizing_kprobes()) also
> blocks on kprobe_mutex after OPTIMIZE_DELAY, risking hung-task timeouts.

Good catch! Actually, this feature is only used via debugfs, so it should
be used as an emergency knob, or debugging feature. But anyway, to avoid
hung-task timeout, we need to release kprobe_mutex during a Tasks RCU grace
period. Since we need to aovid cleaning KPROBE_FLAG_DISABLED while waiting
it, we need to call wait_for_kprobe_optimizer_locked() in enable_kprobe()
and __register_kprobe().
Also, an important point is to serialize arm_all_kprobes() and
disarm_all_kprobes() with a dedicated kprobes_enabled_mutex in
kprobes_enabled_set() so concurrent debugfs writes cannot interleave while
wait_for_kprobe_optimizer_locked() drops kprobe_mutex.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

