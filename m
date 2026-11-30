Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796071354;
	b=uiDYmxYJdOTmRpyEcNNOebya8v4Wf9a74WS3e4yxLqY5Do3vdZjPIc2cUJy3pkr+RzTj
	 FtVZFm7sLxS7yWpc28r2uiAlI/Zb8Btat/ZpNd4Bq0idM+xO0jowMmQwzso3jqwCZvuUv
	 BoCBMt2idUBUZs1jwRzS/wUXutNAqBlX7VeEPypABKi0/QTAaYoqeressfsFK6nizrSPe
	 fbVrlYAmGbkRwaTQcyPV6EpiW/7ATZlbu3h7dj/RRWYyNxzl8GY8lyCoLVzUm/e2sTEJl
	 B9Ub1k6v3orpYQUkHMSutu1E3Z+1lLJmdSJLWATX/I0hibzFGN1CEvrSEUSzdF0ZHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796071354;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xux74CyM3y3zYuU2YjW5urcYoHPapUzwIONMi7Koimw=;
	b=J4Sstld0bk/+9gigPA9o031pRvLE5KvmHpW727NTjbG+hiTMwhYEk7/++vzsYyS62RYV
	 0o3jH/P5gwlWyAyJvP/j8ZSn7scuLkkItOHTBeOrLRmw7yVkkdFjWOqIA+A0GnjyDSeC8
	 IV7JTk/Au4ao2OaneYfoSNXR0vt62vnZgQ5Nyxr5e6Wvx5P6MrWkDkYIBuzox95X0SZ3f
	 UbZFIAhtuMPBzwNBfuByMXqGbA+DFFJEoXOGO8lQdIK4N8Y967QBfGkc5d2IGWlG6AyJP
	 l0jN+6PKvY54YLUtpxabtamCeOUfYKSwz+QdaUB0ebFHjSWa3tYEPK8kHN/PlBn44BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+0rbCRX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC75D606A31A;
	Mon, 30 Nov 2026 20:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a+0rbCRX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8AD1F1F00896;
	Mon, 30 Nov 2026 20:42:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796071354;
	bh=xux74CyM3y3zYuU2YjW5urcYoHPapUzwIONMi7Koimw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=a+0rbCRXv1e6ZrK/LXXgXWWfkwwB79YzuuAVKvbwcgjg3/LlENrwLeQ6wh73lIXLE
	 Z7wwT+NMGvsve/RmHXU+riM9xYHWa8WA/Qyp4xkDKgJ/9qsxVmIb1Mndb8BIprKtMl
	 hF6HJ0pQZ5UR7Ags36rKFmbji6/A6K1dLplk4qOajttNPIFceWyaGs6Z9kpRUUjySY
	 UIkwzGiNaTG7902vOo0ppLXLVp9Ik0/idBW4/0XKKUnyOkdrxFgIxT3tG6fbGl06CJ
	 rTIEpZcLGoDUIU1UI0/E16VdR8IJIGQYSIiVZBOSoAnbi3F631tFc3o8f5ju9lRc1T
	 urdd+BHJvfjfw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v20 01/11] x86/hw_breakpoints: Add arch_modify_local_hw_breakpoint_addr() API
Date: Tue, 01 Dec 2026 05:42:31 +0900
Message-ID: <undine-1796071351397466384-d5ed14c0923bd96e@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-216226@kernel.org>
References: <179480675130.38065.3086970856119381693.stgit@devnote2> <179480676405.38065.17662254533654266956.stgit@devnote2> <sashiko-outbox-216226@kernel.org>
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

Thanks for the review!

> [Severity: High]
> Can arch_modify_local_hw_breakpoint_addr() corrupt hardware debug
> registers or prematurely re-enable hardware DR7 when host breakpoints are
> temporarily disabled or switched to KVM guest state?

Good catch! Even though vcpu_enter_guest() runs with IRQs disabled
and wprobe_trigger() skips NMI context, synchronous tracepoints
(trace_kvm_entry/trace_kvm_exit) or fprobes inside the DR-disabled
window can still invoke arch_modify_local_hw_breakpoint_addr() on the
same CPU (and similarly inside use_temporary_mm() or local_db_save()).

I'll update arch_modify_local_hw_breakpoint_addr() to read hardware DR7
via get_debugreg() and verify that its enable bits match cpu_dr7
before touching DR[i] or DR7. If it does not match, it returns -EBUSY.

The core wrapper rolls back bp->attr.bp_addr and
counter_arch_bp(bp)->address on error, and wprobe_trigger() records the
missed update safely.

Thank you,


