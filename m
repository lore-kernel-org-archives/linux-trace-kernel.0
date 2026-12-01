Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796130914;
	b=NkiUIofMU5HSHyJscrhPDKXvfBKOM5YjZpzgZccWwGO8Dmv0fWaKwDYenvxbnYWlDyW/
	 9IPkLAvqzYU49jduqg34DV38FCjcLJO3XuSYp0+dmh49+sJonxA3S7pWsV/MxZ4cO16fS
	 ZYIIfac2M7uwSNJpy1DXfXvLOd0W45JYtwng+o+lFZ0L+fHH4Rz6AId3k1VdcSP2rdxuW
	 wHYqK6xHUyUWSF3lcZmD6STVSNSQfVTG1OWtAQvHyG1FmQ7Z/10ztvIgTTYRm3E9zI8Ul
	 UoG2/WnGXRMVWSNSBJOGvoZUF4z7v1r29AjU59qzlZKAY6QcT4ncbPm9fnb4UswcPww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796130914;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=HUSmWaDOvu7djSZKhPaMCsnnftpBd/iXiSG8C7++r5s=;
	b=AyRx6UbOZqzt2JF+1bX1lzhu269Ctf6JxQvzUKPFk8b+J6GPsCpqjl9Ra3gHbPyWii1N
	 hDaHzGmwpuuJacM3Is7pPB2GoOhBiQJd+xYc5AM3prQ1wWeHkrvje3vvAdEjm4/EwFlgn
	 7eCacSALd4hHniSJ4eYGKS9BXLF0EYI4suDqqN4GCKKEUGRQtk0qChB9ngSPoRegfxh1y
	 Ku3wGBigihZ3qi3Y7hRVunNd3RMGhsgc2UpuGq803cNdn+uNtpYCPl4mUqv1mmuMC6peE
	 BEd03VL90IMfmwuzTauQTgVeOZ6JWaZ4r05WuQE0aSLEPa1USxifyMmL/x80jrjvl8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt1dcAz6;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 26C70606A32A;
	Tue,  1 Dec 2026 13:15:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=dt1dcAz6
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 07F7F1F00897;
	Tue,  1 Dec 2026 13:15:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796130913;
	bh=HUSmWaDOvu7djSZKhPaMCsnnftpBd/iXiSG8C7++r5s=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=dt1dcAz6+xo+M0esPlFH6RIAsxz0l8W7s/ABcDJPkcO+doWTWazMqW3svSlgOE5eX
	 asmfWZb1c1KmXbfFi0z1OU+DuUylA2cWlwjRok6voFHoBX5NovG/U17N6reDvQOi5o
	 tMtJk/AEzAoPP6A0QP1ZeNxnpf2fQrsJNbZKHFzR3VXSfxXEV0+gBo9Y9iaLmGAovU
	 TDsD9NaC1Rovd6ctWYzjy7C3jTLl8eLMyvZhvRKARLRp2GKfzg3zDEyCTH/6U5+2Q6
	 /4KDQfRj3sqBhUJHGUsBsAmuTg1hxyONFFw59J7Fou9tImLRgX1RF3KhP+plIeEaHp
	 bbcvSfNKqM7VA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Eric Curtin <ericcurtin17@gmail.com>
Cc: linux-arm-kernel@lists.infradead.org, Eric Curtin <eric.curtin@docker.com>, Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [RFC PATCH v2 42/43] tracing: Use PAGE_SIZE_MIN/MAX in the uprobe check and undefsyms page
Date: Tue, 01 Dec 2026 22:15:09 +0900
Message-ID: <undine-1796130909921256725-183858d181324141@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261201015240.1017259-43-ericcurtin17@gmail.com>
References: <20261201015240.1017259-1-ericcurtin17@gmail.com> <20261201015240.1017259-43-ericcurtin17@gmail.com>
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

Hi Eric

On Tue,  1 Dec 2026 01:52:14 +0000, Eric Curtin <ericcurtin17@gmail.com> wrote:
> From: Eric Curtin <eric.curtin@docker.com>
>
> With arm64 boot-time page size selection PAGE_SIZE is not a compile-time
> constant, so it cannot be used in BUILD_BUG_ON() or as an array size or
> alignment.
>
> In trace_uprobe.c, MAX_UCB_BUFFER_SIZE is PAGE_SIZE, so the build check
> against MAX_PROBE_EVENT_SIZE now uses PAGE_SIZE_MIN directly. In
> undefsyms_base.c, size and align the static page[] with PAGE_SIZE_MAX;
> the memset() keeps using the run-time PAGE_SIZE.
>
> No functional change for compile-time page sizes.



>
> Signed-off-by: Eric Curtin <eric.curtin@docker.com>
> (cherry picked from commit f68b4569af533a62d3da83ffb3141256868d1c70)

Please clean this cherry-pick line.

> ---
>  kernel/trace/trace_uprobe.c   | 2 +-
>  kernel/trace/undefsyms_base.c | 3 ++-
>  2 files changed, 3 insertions(+), 2 deletions(-)
>
> diff --git a/kernel/trace/trace_uprobe.c b/kernel/trace/trace_uprobe.c
> index fb7991543db7..d7ae99294bd0 100644
> --- a/kernel/trace/trace_uprobe.c
> +++ b/kernel/trace/trace_uprobe.c
> @@ -1019,7 +1019,7 @@ static struct uprobe_cpu_buffer *prepare_uprobe_buffer(struct trace_uprobe *tu,
>  	ucb = uprobe_buffer_get();
>  	ucb->dsize = tu->tp.size + dsize;
>  
> -	BUILD_BUG_ON(MAX_UCB_BUFFER_SIZE < MAX_PROBE_EVENT_SIZE);
> +	BUILD_BUG_ON(PAGE_SIZE_MIN < MAX_PROBE_EVENT_SIZE);

OK, but this drops the background why and what this BUILD_BUG_ON() checks.
(e.g. if MAX_UCB_BUFFER_SIZE is changed, this may not be updated.)

We can introduce MAX_UCB_BUFFER_SIZE_MIN right after MAX_UCB_BUFFER_SIZE
definition, and use it.

Thank you,

>  	if (WARN_ON_ONCE(ucb->dsize > MAX_UCB_BUFFER_SIZE)) {
>  		ucb->dsize = MAX_UCB_BUFFER_SIZE;
>  		dsize = MAX_UCB_BUFFER_SIZE - tu->tp.size;
> diff --git a/kernel/trace/undefsyms_base.c b/kernel/trace/undefsyms_base.c
> index 37310baf706b..01b4f1913d61 100644
> --- a/kernel/trace/undefsyms_base.c
> +++ b/kernel/trace/undefsyms_base.c
> @@ -14,13 +14,14 @@
>  
>  void undefsyms_base(void *p, int n);
>  
> -static char page[PAGE_SIZE] __aligned(PAGE_SIZE);
> +static char page[PAGE_SIZE_MAX] __aligned(PAGE_SIZE_MAX);
>  
>  void undefsyms_base(void *p, int n)
>  {
>  	char buffer[256] = { 0 };
>  	u32 u = 0;
>  
> +	/* PAGE_SIZE may be a variable, which the hypervisor provides */
>  	memset((char * volatile)page, 8, PAGE_SIZE);
>  	memset((char * volatile)buffer, 8, sizeof(buffer));
>  	memcpy((void * volatile)p, buffer, sizeof(buffer));
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
