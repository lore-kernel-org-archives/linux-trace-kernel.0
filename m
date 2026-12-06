Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796530692;
	b=AXqlrPwm9zgjasPksejt9zcGw20/13o7kf7IYERlLkpaMywweCs+aP4WNN15pwAQe2S3
	 9YotYOXmyX2w4D1aKr3Ee9l7k5OqiR51FqgdEoueGKOBuuIia2Xub92WY6ypWVOVkDVMG
	 XaNOld+m6aMfWiTPkI7ZnJ5PTPB4f5EFdDLC2e0K9I4+JtQ9NZnWYu2KDkI/PyQbLk9e+
	 U4qd70h6ZVL/oyVIlsJQwUoYhC/umG9wZPiSqpQ9oKI26SKCCEjxy1ruaOP6yI78AswT/
	 x7JXMkO4T5wXnNe7xqxhg2TnAPyibCHfkXRxsg2y/WtVvZX9QGaAHheSCLekmDqfjjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796530692;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=ltN5339kiaNVqQb6OnY3ju3HEGePDlzP7iSdmfFeJBQ=;
	b=IY+VcD8QeZPMGyubKcu4UccR6pMaYUDCi8EoxoJazIGR5DmyNwL2irzkienXJogArXwk
	 EgrhxqWlRu6DjOglPvTaP//VHH0p9epqFlposK/diOiO1B698Y1JahuTW2RDrF3ZDG6Sw
	 n96SNW69lD4teozjDr/LQ3WjdfBAzrCqimy25osOl5kZi9FNFIswuUvePRRexo+Hq0p8d
	 4VPW+f8xdJhzavesMS2aHNv31rRBBJ0S/YjugNzsKbC+IzLNnTu1eJNSufFPShU7aiBUA
	 OC3XVvpK8L0upBW55plb33USdfY/CyEgepBVKx1823X1yqxkxRuEjOperfhihRPPgfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdtGYqhk;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D96E606A31F;
	Sun,  6 Dec 2026 04:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=CdtGYqhk
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 9918D1F0092B;
	Sun,  6 Dec 2026 04:18:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796530691;
	bh=ltN5339kiaNVqQb6OnY3ju3HEGePDlzP7iSdmfFeJBQ=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=CdtGYqhkLOnbpaUO1QzwrK4UUw3x9y22vTwmlHZTDsen+PZapZEj1NtXG32id7Sy2
	 C11+3js7nZJeOFRRnHlT6eSRiBHBscBqmaOUq/0UDQADGsC+/CKF/ssGO5UMSY2/L1
	 bbXBHVdOVxhIHZvVZPOXkJPoLduW2tyJh7czhkhjE+BweV8Q5/2rwsLYiO4d+Yol/d
	 ZfLlnqQ1XSPRO7HTKzUbnTV/jYlXKlbpEzjR23A+HOma6JbP1kQiiQZcmGvzYtn3R6
	 zUm99dWT1aW2J+1XJkcVh8zWQ5uKfsHGOkPYtkmDgu31xMx3vNK6swF2vl5swPJZOT
	 ki+RiPBiLZu4Q==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Yifan Feng <evanfengff@gmail.com>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] rethook: link the node before replacing the return address
Date: Sun, 06 Dec 2026 13:18:08 +0900
Message-ID: <undine-1796530688909648146-b5c7d6691b4b3d6f@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261127184037.71903-1-evanfengff@gmail.com>
References: <20261127184037.71903-1-evanfengff@gmail.com>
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

On Fri, 27 Nov 2026 10:40:37 -0800, Yifan Feng <evanfengff@gmail.com> wrote:
> rethook_hook() calls arch_rethook_prepare(), which replaces the return
> address of the probed function with arch_rethook_trampoline, and only
> then adds the node to current->rethooks.
> 
> A stack unwinder that runs in between, from an interrupt or an NMI,
> finds the trampoline address on the stack but no node for it.
> rethook_find_ret_addr() returns 0 and the stack trace ends at the
> probed function.
> 
> Add the node to the list first.  Until arch_rethook_prepare() has
> filled it in, give it the trampoline address as its return address and
> a zero frame, so that rethook_find_ret_addr() skips it.

Thanks for finding the issue. Yeah, this can happen and need to be fixed.
However, as Sashiko pointed[1], this still needs compiler barriers.

[1] https://lore.kernel.org/r/sashiko-outbox-238117@kernel.org

To fix this issue cleanly, I think we need to split setting return address
from the arch_rethook_prepare() and append WRITE_ONCE() so that updates
are done by correct order. e.g.:

To properly resolve this issue, I think we should extract the return
address setting from `arch_rethook_prepare()` and add `WRITE_ONCE()` to it,
ensuring that updates have done in the correct order. For example:

1. arch_rethook_prepare(node, regs, mcount):
   Only saves the original return address and frame into node->ret_addr
   and node->frame, without modifying the stack or pt_regs yet.

2. Link the node in rethook_hook() with explicit compiler ordering:

	arch_rethook_prepare(node, regs, mcount);

	// I think this should be implemented in llist.h as __llist_add_ordered().
	WRITE_ONCE(node->llist.next, current->rethooks.first);
	barrier();
	WRITE_ONCE(current->rethooks.first, &node->llist);

	arch_rethook_set_return(regs, mcount);

3. arch_rethook_set_return(regs, mcount):
   Replaces the return address on the stack / pt_regs with
   arch_rethook_trampoline (using WRITE_ONCE()).

This may requires more changes (adding __llist_addr_ordered() and
arch_rethook_set_return()) but safer and cleaner.
(Note that the latter change can be done by just one tree wide patch.)

Can you update it?

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
