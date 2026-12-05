Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796473604;
	b=LNGT7OtzB+Pd6xL61r1QMfBTkAhMR/rd2V+W98FLYcWtFxVI/933A52RTah/6S2aZMlr
	 DqctZx7zmwR2VzNGi80KsDdKjzj7c7n00epUAQ4b809ItMLUnhY71Oe3tb2txlHPp8iw7
	 81syXcRQshmQeHuLAJn455/TQrp6UOr3PwxS4c0agmgMN0gM10wnsLyJrQRXsOd8CLm/N
	 DrzvhMwK8QRihsPRQ/l2sSVpLtBDZkSAKjLQz0oo3MWS9bl4NCaYjkwiNZ40ox1D5S7lp
	 G3LVUHK3v9YbN/OJwEXmzD/7ZYzQKma2VEEhwjtgseVnvBtdGjRmb8NJq+scU3+UleA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796473604;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=EbWoDfYVNOBpKVqGQqheZjzkzHs5L5hmGKKGDinL5bs=;
	b=CmIK5cXEF83K+sUwyVVkqnzoRVBA/5kqL2JXnj7ut31fDz0/Kz8n6lRGikcMrhph3DNq
	 qOmnke6CzjN13CDUY04WKoQCLjpuViI5RaWaRcjCwTUObXkGEetbykY8NG2imq/xU0g4H
	 2FW6oHFOUJ/PQIxrbpo9VYauwFF2OqbteCzRxLdXskk6J7Z141KxfhyeM4MuuUie24bzO
	 hCoQnI5TZ/GxZB2xy3xUSarE7Vf9ip35X8ZJcfFIw8nW4kaQk13J8PYBFlbUhIDH+VEQR
	 1z6GhGb7UrYbbksHtVmYKL6i08/pbOKXgr6tY/QmD0IgUNXl7ZOJRCkaO2SKZ6GBnZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQsuAGJn;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 751C1606A322;
	Sat,  5 Dec 2026 12:26:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KQsuAGJn
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B2B31F0092B;
	Sat,  5 Dec 2026 12:26:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796473604;
	bh=EbWoDfYVNOBpKVqGQqheZjzkzHs5L5hmGKKGDinL5bs=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=KQsuAGJnEAPZNGUMfMtOi2578bR2P1OOirmKVEH4rGeMKpfF1bvqGtOTVyGOOwjgl
	 O8GH1j7OoUwrmcnYPVIhSpV1uHty8XhTPKlGE5n+LjJK223wchpvQAFsTMq2OGhCC1
	 trXiRmFWZPoiBzicEcFyRJaUJlUK1+hPgK8HdKtuCYpxkNOO4zFp8JbR+Cj61n+bsD
	 yuBollTzhl71N16+7Dlz+mjCTFdll3/QJYy1XU915q7LyZZNPJoq73PSFoeZgJJqyS
	 UQK/4jb7heNWXALnrVq4d5YLyZlph8cXn4ROGvOcWGfVvZh1BGjvGq6iK/Fi13IX7r
	 nrOAum23ENEmw==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: "Rosen Penev" <rosenp@gmail.com>, linux-trace-kernel@vger.kernel.org, linux-perf-users@vger.kernel.org
Subject: Re: [PATCH v3] uprobes: Use flexible array for xol_area bitmap
Date: Sat, 05 Dec 2026 21:26:41 +0900
Message-ID: <undine-1796473601281107087-be1238702b5937a9@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-212235@kernel.org>
References: <20261113052948.2668076-1-rosenp@gmail.com> <sashiko-outbox-212235@kernel.org>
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

On Fri, 13 Nov 2026 05:34:23 +0000, sashiko-bot@kernel.org <sashiko-bot@kernel.org> wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] uprobes: commit subject claims flexible array for fixed-size
>   bitmap
> --
>
> commit 1d1d15ef8335187f18a7637def6f83ac3b705261
> Author: Rosen Penev <rosenp@gmail.com>
>
> uprobes: Use flexible array for xol_area bitmap
>
> This commit embeds the XOL slot bitmap directly into struct xol_area as a
> fixed-size array instead of allocating and freeing it separately.
>
> > uprobes: Use flexible array for xol_area bitmap
>
> [Severity: Low]
> This isn't a bug, but the subject line still says "flexible array" even
> though struct xol_area embeds bitmap as a fixed-size array
> (bitmap[BITS_TO_LONGS(UINSNS_PER_PAGE)]) and the commit message body
> describes it as a regular array.

I think this is not a blocker. Let's pick it.

Thanks,

>
> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261113052948.2668076-1-rosenp@gmail.com?part=1
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
