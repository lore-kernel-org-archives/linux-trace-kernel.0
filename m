Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797374066;
	b=F5IWLogZMvaa91u0IGwZCLJCxvap1phkb0IqRHz8j0g2SC/Ek6ykAxC4ygaogLNfAuTm
	 bi/wEirBrQrn5qojxd7WTbJd0sT1cXjn5iraHBjPrwZl7KKGKwp5z9RTuuKH8Hq2Jhdo+
	 SkiQC5pwNKAJHP+tOVEoEAATH01vJGZbKqzq5gaR32BuKNw34ni4/tuJ0ulvuJdu0h8cJ
	 nFs4hNaa18I06CXoUSiGL59xFDzMyPjZWmRfbsX9acQJHzCZgf8N3Dm3nbJNrk8POuJlN
	 vNZY7FQqcqb1R3gcMYTXyClwXWXQqLKdoxfkRTdIqNYDzd1+vOjOapq2X7dtDXdFUBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797374066;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=mRR0WXtr6G4/5zljUGl37yEKiBzfE/Izt4gsz38UneI=;
	b=HkkT8Nh9ASp4mlUl6CQjbEVyqrZHF5zeMSiBXw2bUZ+RfOSNemM5OvztACeuroTD6Wbf
	 CO29DEXHKu+TLIfimUYmbifIv5jICr545STpSxcdss0Nm9C2UUcyJcrhI1+f158drVa2Q
	 Wr4oIHio0h8sg/CxbgxVSLZYiqHyuC3cHuD8Wx99K75otiAjlRPZ2ktJZb1jeOZ/yg95E
	 UjL4IqhuEEdtszKzVS2JDO6iNBxWMoQWasw+S4EqzzAZPGOwGGZOLrhVpFE+IGyzzSv9m
	 2uRZMVZTE5lFCQo7sIIa4S3yJ4iQt6J7tU9h2W0Wj7rVwuGy+Th1she9RBT2btssJZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcW9+8Sr;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9DA36606A31D;
	Tue, 15 Dec 2026 22:34:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ZcW9+8Sr
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F04581F00936;
	Tue, 15 Dec 2026 22:34:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797374066;
	bh=mRR0WXtr6G4/5zljUGl37yEKiBzfE/Izt4gsz38UneI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ZcW9+8SrZ/pYZ8ddD5LSDr+4G5EXXgdsiNYbuyeGRs+R6QHloWqp9LSUJw94Ya+eb
	 bylw6A5RtK6jwJWUtCeS3vwUzzgOGFjLVnVHFTMLqT8sZ4Ns84sERfXPA0+li7HJkU
	 LJ+tRJdZ65h47fQsYMR2kXiS+Gm1ryC8Unq0JAAzk5pIuClgfg01YZ4Umxb3MmA2p2
	 pqrI8qVzZC7Xi6zlKW7xYQxs9rA50bkFaZX/40+KEcWdGNNYUGrNOOwUFiIP3T/41U
	 z2I7L/9VBtpBsUC3SYnv6mnOKs+/AhuXehYX2qdatKrsZ+UQIX09AxSQHkjUohypLB
	 l6Dz6YxuWFI0w==
Content-Type: multipart/mixed; boundary="===============8013128116684391077=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <c50e437d7c0ea7ef2008742ad1d2d2dcd8b23771a1f575ef8a03b4a54396ae52@mail.kernel.org>
In-Reply-To: <20261215215837.43356-2-od.bjerke@gmail.com>
References: <20261215215837.43356-2-od.bjerke@gmail.com>
Subject: Re: [PATCH bpf-next 1/3] bpf: Fix uprobe_multi pid filter once the thread group leader exits
From: bot+bpf-ci@kernel.org
To: od.bjerke@gmail.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org
Cc: od.bjerke@gmail.com,bpf@vger.kernel.org,linux-trace-kernel@vger.kernel.org,linux-kernel@vger.kernel.org,jolsa@kernel.org,oleg@redhat.com,mhiramat@kernel.org,rostedt@goodmis.org,mathieu.desnoyers@efficios.com,peterz@infradead.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,emil@etsalapatis.com,ihor.solodrai@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue, 15 Dec 2026 22:34:23 +0000 (UTC)

--===============8013128116684391077==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Fix uprobe_multi pid filter once the thread group leader exits

TL;DR: Commit message only: the Fixes: tag may point at the wrong commit
(46ba0e49b642); the buggy mm check likely came from b733eeade420, the original
uprobe_multi pid filter support.

>     bpf: Fix uprobe_multi pid filter once the thread group leader exits
>
>     Since commit 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic"),
>     uprobe_multi_link_filter() accepts an mm only if it's that of
>     link->task, the thread group leader. The leader can exit before the rest
>     of the process, for example when main() calls pthread_exit(), or when
>     another thread calls execve(). Its ->mm is NULL from then on, so the
>     filter rejects the target's mm too, and the target gets no new
>     breakpoints, whether on attach or in new mappings.
>
>     Compare with the mm of the first thread that still has one, as Oleg
>     suggested in [1].
>
>     [1] https://lore.kernel.org/all/20240827104052.GD30765@redhat.com/
>
>     Fixes: 46ba0e49b642 ("bpf: fix multi-uprobe PID filtering logic")
>     Suggested-by: Oleg Nesterov <oleg@redhat.com>
>     Signed-off-by: Odin Bjerke <od.bjerke@gmail.com>

Is the Fixes: tag pointing at the right commit?

Commit 46ba0e49b642 only changed the check in uprobe_prog_run() and added
the early pid < 0 check in bpf_uprobe_multi_link_attach().  Its own commit
message says the check in uprobe_multi_link_filter() was already correct.

The line this patch replaces:

    return uprobe->link->task->mm == mm;

came from the original pid filter support for uprobe_multi links.  Should
this be:

  Fixes: b733eeade420 ("bpf: Add pid filter support for uprobe_multi link")


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49659866043
--===============8013128116684391077==--
