Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796398408;
	b=mILwAVbGXekKS0qzy3f9U7qglp2MDX+DYxLZrQiixv0Rcl+UqRkolBtxj0B+O/d5iWZx
	 2ln9bCXZCg0lWQT/8uP4OVtFMihoYPLr+dlp1GFiEDFtlISruSkHPjvJX/Co2PDbJXDpa
	 LbIW0pCApMfUcmdSscj4/LM1xc9F5TOrrwUtYx6nSJ6PrSvfnTF8hNqGUkE4cnHCWHHac
	 NjIdzyOZR/BJOTBHcX2UJqWC0xQh35TFB756iv6EFbi0SrqdGEyaHC1w5wkFAk7fWkAiF
	 UQQJi7PRxejg86CxW32cTFeqcfy7j/2+MuYCsrzTzMgJ+qIxd69usy9dr25npenpExg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796398408;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=xCn7jY52q1c7tm3cNHu9zY9mWYp/Mys90cemLxqQxK0=;
	b=mKtSTbCCsnmWzgFfbt/0NBja/p9oN7Oy6nBfEi3EuQb3Jrwuxr+NICWDTEpqf0P2F8LT
	 20pQFk613WjxWMQqSaUQPDh48j1ug6UzZY3MKGUtEZwuyRsN3qg9tCmYlhpwM0wFsbT8O
	 mo597A3F5p8cn2pSANLwCkfo2faOviPU8rejUwwoPxXLYUAxxoAioHvsLv2eKqaLjgw3C
	 EVqsObF9z2Q4K0RMiWTEf2+EYMlJMyjEBu3w36ef4QNWt2LWP0I6b9/aE3SnwIf0O5Igr
	 4F0/qNZkCGEXXDG/FoJsY9FlRnJlw4BjAbQHuZDMurxUcDxjRHOJ4SkM35tnPZK5K+g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="BZHyB/75";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFBB5606A322
	for <linux-trace-kernel@vger.kernel.org>; Fri,  4 Dec 2026 15:33:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BZHyB/75
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B79401F000C2;
	Fri,  4 Dec 2026 15:33:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796398408;
	bh=xCn7jY52q1c7tm3cNHu9zY9mWYp/Mys90cemLxqQxK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=BZHyB/75eIVGhin7l4hFet9bUmlYYZAf+GeprRnqA9HEueNMlQH3eust9sTsIQqmH
	 btMFLMMsOSPnpkEv0qwrCAzTPyALv8ynOnHIwb0xplTAu8Oann7nZ6Oo88pHIrCAgR
	 jX4RxR/+AzQbVWNrBbZArjLIGvDICdhCDXCZRVAO/vUbRJ/fkr1tHGegU+gJ/n7UZg
	 CCx5PVMmr6k/LwOs5yl3BWaDJeLqFdCG/rYn3CzJ9/6uS3mTTm5JIfT32kUr+yzOtx
	 NpSiZzUiVA8Y91UHOwLovihPwMhrBM1bJu+ZEAk13QG21UqXSXS84m9Swu2fDOipcf
	 9Fv0copx0ZARg==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org, "Steven Rostedt" <steven@rostedt.org>
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 1/3] tracing: Hold file reference in splice buffer_ref
Date: Sat, 05 Dec 2026 00:33:25 +0900
Message-ID: <undine-1796398405768880279-7926701cb5769487@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-249204@kernel.org>
References: <179636440238.1289712.8372580891085333773.stgit@mhiramat.c.googlers.com> <179636441309.1289712.3872630578310009929.stgit@mhiramat.c.googlers.com> <sashiko-outbox-249204@kernel.org>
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

On Fri, 04 Dec 2026 06:19:46 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] tracing: Fixes trailer cites wrong commit for
>   ring_buffer_free_read_page() UAF
> --
> 
> commit d437840eacea8fdaf6388c3810c823a11b795543
> Author: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> > Fixes: 0c8916c34203 ("tracing: Add rmdir to remove multibuffer instances")
> > Cc: stable@vger.kernel.org
> > Signed-off-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>
> 
> [Severity: Low]
> Should the Fixes tag cite 73a757e63114 ("ring-buffer: Return reader page
> back into existing ring buffer") instead of 0c8916c34203 ("tracing: Add
> rmdir to remove multibuffer instances")?
> 
> When instance rmdir was added, ring_buffer_free_read_page() only called
> free_page() and ignored the buffer pointer.  The buffer->buffers[cpu]
> dereference that causes the use-after-free was introduced when reader page
> caching was added.

Hm, indeed. Steve, can you update Fixes tag when you pick this?

Fixes: 73a757e63114 ("ring-buffer: Return reader page back into existing ring buffer")

Thank you,

> 
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/179636440238.1289712.8372580891085333773.stgit@mhiramat.c.googlers.com?part=1
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>


