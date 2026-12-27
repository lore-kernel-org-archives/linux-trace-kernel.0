Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798336004;
	b=NbD8viFouG7icIyTmi2hZ6S3lwovel3BNXCYIXmmKt6Ylm0xFkUwNKcaNxa1TqSS0ZAz
	 yfAVAB396B/uKKK2Qhqd3hc+s+0QUTktAizQC7SiUuYS9WTlQori5YGeRaydaqAbokVkf
	 cE9kg7iDA39fWZbIKm7oadTxTAavJ6o8XFVMtFbLixHWubNDeNyec2jdxPVPwa9NC9/Pk
	 A/QupqBtQ68Fp5ylhipqNBL72V7kg0o2XkU8+H40KmAnsGEFMq3dHF2IFueW0VX+FDM9E
	 VKDYG2lhxKXb1On76eW/e8Gn66GlgtKEEssMr7M1PPBbke6cX/dcc3C/+HHSqyNnRSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798336004;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mB2BAMqx67cIRnZrr6WYi7ye8KyeO9kAi5pKTCtRVz0=;
	b=ZHppM5KMUjR0Cd6p0MDn4/sMucL9I3Vi4yI8lilNsTZmwx2EvnI6CWh7hqqu9X3tCvj7
	 +xcwWCwvL6TglndnSUnPZJC/ph+52onr70I8H5hYJ1R8O3iEXkZ8dnJ3/bGXUVBVFA0WK
	 zZjKImedhNeDQEjZzk3Ia8Lc0YeCODfPJ7+jDflawmiEInxS2Ivr5wpeeKsltF6VjeaJY
	 s0XwKXrzi4j3OUSRecns3bmIUd8/U+GtHEquf+FjpruYsJmGuFrOAluTxv0J57x/+SX1g
	 az4iyV9YbivpHpqv1TQMFRSI8I+709LyOfVDXMe26EajDlx4uf4FK15MV0KgapYFeEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9DJMGDz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 930E3606A31A;
	Sun, 27 Dec 2026 01:46:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K9DJMGDz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CF8E61F000D9;
	Sun, 27 Dec 2026 01:46:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798336004;
	bh=mB2BAMqx67cIRnZrr6WYi7ye8KyeO9kAi5pKTCtRVz0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=K9DJMGDzmRcESndJQlJRtHiA5qUZwh9eq2zXAa0h4Syq5uTKw85BxqoqVKFxmM2D5
	 impVPR6L6iegJxQd+7JDonSS6hTYCW8uYXWogPNU4wZCSP7Pe+9Wlx8WhlQfodR/zu
	 vvQgjgGq+tPYZflOBnlxHBwkICOB+Sn7FF4dcSKIHINZpG2HiAOVwI2aRRV7oiB9Qq
	 UEso428YPGIvZTcS++BYaJAoaXasXWNGZSxOZADq8aNeUfLlMw+gMYlM/7Ol5Kuouh
	 rTFS5vf8215T1p5fBCB23pBQ3SqpJJ+yIDd+pN/wwNqEsHA34odstnqOIRLMAKAdwc
	 1NmHqHR1oqTGQ==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: David Carlier <devnexen@gmail.com>
Cc: rostedt@goodmis.org, mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: Fix inverted boot snapshot instance check
Date: Sun, 27 Dec 2026 10:46:40 +0900
Message-ID: <undine-1798336000454321836-d7f6d06afe2cc174@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <20261226095737.517185-1-devnexen@gmail.com>
References: <20261226095737.517185-1-devnexen@gmail.com>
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

On Sat, 26 Dec 2026 09:57:37 +0000, David Carlier <devnexen@gmail.com> wrote:
> tr_needs_alloc_snapshot() has its strstr() check inverted: past the first
> entry, listed instances get no boot snapshot and unlisted ones do.
> 
> Fixes: 9c1c251d670b ("tracing: Allow boot instances to have snapshot buffers")
> Cc: stable@vger.kernel.org
> Signed-off-by: David Carlier <devnexen@gmail.com>

Looks good to me.

Acked-by: Masami Hiramatsu (Google) <mhiramat@kernel.org>

> ---
>  kernel/trace/trace_snapshot.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/kernel/trace/trace_snapshot.c b/kernel/trace/trace_snapshot.c
> index 1d1edebf6f3f..dcbf1d13fa97 100644
> --- a/kernel/trace/trace_snapshot.c
> +++ b/kernel/trace/trace_snapshot.c
> @@ -1044,7 +1044,7 @@ __init static bool tr_needs_alloc_snapshot(const char *name)
>  		return false;
>  
>  	sprintf(test, "\t%s\t", name);
> -	ret = strstr(boot_snapshot_info, test) == NULL;
> +	ret = strstr(boot_snapshot_info, test) != NULL;
>  	kfree(test);
>  	return ret;
>  }
> -- 
> 2.55.0
> 
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
