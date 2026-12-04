Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796352936;
	b=nPaq30lwqah15EIeAfyOvetxzuNpsSbJxKQtmF8kgvd7PvCmMa3SMQEvB8Ea89vHGqMm
	 LAiZCNf2D8m6BcjGT/C+t2A5UgB4WBHJ8/oeRjHTv90KlrkYwG/px3sjboq6L4wHMOC2m
	 QUf+0cf9J2Fldhb0qU+w1uRX/mMo7jVPDXvyKXyD6dcCGpLwAfrzFAIp1+UXOX2bJutKe
	 rSmiG1pILmY5T278gniFBSYungt8x2aDRNSnYrJ3lLH3Ud41V73sklmtoeBv8FKYolTYR
	 nAODmBQSZ49HMKMplvhPHV7pk5SuH0qThcvD3MVE/Gs0mFBguBsy/1QuorGX1evuHxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796352936;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=4xUKZXuMoJqeO9W4zBqKmrG8Cyxw+uSrBOP8/ON++l0=;
	b=FpGhom5lSOFSZN30H2gcOVyk1Td1gGdUMQyRWLdoRyxjBquByLTx/zPUP/M4ZVjLGLw+
	 +KTEosJk00yLkTEoM+JYku1mXxjOrQPYu2a92iutQYZtICIFA/ePYaH6Ys/9/3EvT8KpD
	 4JQddEb5hcqVOqOmL0zwTd1TemtNbpJ4l/WYem+9T5KBV9juwA9cTA1sT2/b0/NeTKUDi
	 0Oa+sw8jtE20N6A7DRCw7Sl2w+oXfhf3mPV0u+v+Jwp+gdSZjuO7TZ352XF8ayGkf6O/c
	 m87ZpLR4ZEuJnkP3xT79tl+QG7dqnqW9MC4px5Bo2KkfV4DF4YmcsaDRb8wOOgWqkkA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=is6pT3jo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0841C606A32C;
	Fri,  4 Dec 2026 02:55:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=is6pT3jo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D2CAE1F00937;
	Fri,  4 Dec 2026 02:55:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796352935;
	bh=4xUKZXuMoJqeO9W4zBqKmrG8Cyxw+uSrBOP8/ON++l0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=is6pT3jo1Khygn6r8b08e+9P6ZdfTrjoucPBsgAe7lkIvuqBoN26FqIgGVx5KpdX1
	 4PmWtwphJw3Am1PkcmiMxWeVDf88yos4tOwxqhAUbL7ytcsMJKQLHMSR6DczsbSIwX
	 aRvJ3zDBBZv2ykx4xBzMUblVTy349BpwEO6TW78n0t9bKYpVL602Wp1BgDBonUVTIB
	 hPhJfug4JXqzRIssHoV7rwulDXC/BkqtxQ6FTwTakvJpnwNf8KnVtlfmL8wY2E2p7L
	 fBUWDas/eFTSZ+ZYNAlLpCBos46ml4X66zqPvDjpRMVK+r/O7cQbC9bRS8hFvhkYB0
	 W/5pKF1uuVGuA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH 2/2] uprobes: Skip remove_breakpoint() if UPROBE_COPY_INSN is not set
Date: Fri, 04 Dec 2026 11:55:32 +0900
Message-ID: <undine-1796352932866893258-e3718354d4495567@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-247557@kernel.org>
References: <179629192497.2709886.2379669650835098449.stgit@mhiramat.c.googlers.com> <179629194562.2709886.5573348043761281153.stgit@mhiramat.c.googlers.com> <sashiko-outbox-247557@kernel.org>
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

On Thu, 03 Dec 2026 10:17:15 +0000, sashiko-bot@kernel.org wrote:
[...]
> [Severity: Medium]
> Can returning early here leave MMF_HAS_UPROBES permanently set on mm?
> 
> Suppose a process has two uprobes on the same mapped file: U1 is installed
> (setting MMF_HAS_UPROBES), and U2 has a consumer filter that rejects this
> process so U2 sits in uprobes_tree with UPROBE_COPY_INSN unset.
> 
> When U1 is unregistered, remove_breakpoint() sets MMF_RECALC_UPROBES.  If
> the process then hits a non-uprobe trap, find_active_uprobe_rcu() clears
> MMF_RECALC_UPROBES and calls mmf_recalc_uprobes(), which finds U2 via
> vma_has_uprobes() and leaves MMF_HAS_UPROBES set.
> 
> When U2 is later unregistered, remove_breakpoint() now returns 0 without
> setting MMF_RECALC_UPROBES.  Once U2 is gone from uprobes_tree, even
> uprobe_munmap() will not set it, leaving MMF_HAS_UPROBES stuck so later
> non-uprobe traps keep taking the find_active_uprobe_rcu() slow path.
> 
> Calling mm_flags_set(MMF_RECALC_UPROBES, mm) before checking
> UPROBE_COPY_INSN would avoid this regression while still skipping
> set_orig_insn().

Good catch. Because mmf_recalc_uprobes() -> vma_has_uprobes() checks
uprobes_tree regardless of consumer filters or UPROBE_COPY_INSN, U2
keeps MMF_HAS_UPROBES set until U2 is unregistered, at which point
remove_breakpoint() still needs to set MMF_RECALC_UPROBES.

I'll move mm_flags_set(MMF_RECALC_UPROBES, mm) before the
UPROBE_COPY_INSN check (and switch to test_bit_acquire()) in v2.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

