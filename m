Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796656414;
	b=F+KcrgmBRDmrehGu0TQbBQxSeTdyDmlAAFJDmgK2oXA/g9TBZT/+1zXjJd1k8tB6bCZL
	 sYkql93zLbl96Olecc0ZjQrhSmXIguVUxKSnkqLgC/snT5EZQNhw10pMBm1ocQyBNXNpN
	 DdNpVTNUgCPLVe6c7DkL0BYUK0XffYG4B4SdGHJyuAgwoE6gNPLV18FQ6iMI8Zu5IwEpF
	 R0cVndLUUhCddaGMW4mNAtf/jXBx86cIB6NvkJQjw2al9tR35+adNInNxeZegJwWeO83D
	 FP77remjRbSmj4BhprUwVoJ6IOW+UbCKQ83Ae0qOWluUfCbjGC/EuWYgoCF9W73T7mA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796656414;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=1WUV+GpZeCSCJnckGM96NY0DwBZNcRIfzwu8r0yR8DA=;
	b=AzUE8mAHiOSVMnzlayEJfG3hFRIxK8TLqCr7TSSteelgiSofmuq+H9yphURwxpqehOlr
	 /KUVC1Ln0vaUAwLIzEUMzT8KSdMrJefOTA7GE+Y7cDaXh/GHexGEEgWEh7H7aJhVOJcAe
	 UDyASZWraqUKkge9u5o0NFHKooyeWJOvi49o6R1Grt9TQ5NLCQYDq3IG9ITtFSX/teO++
	 6NTP3Yr6dzQ8Qo7GRGOchv0eoYlvokzmF9l5Y3mEMUj7KkEdf/a3NEJzyestxIaBygWTM
	 WlYI+7lNMTmMXUOPMTmuyzy3DwkGyocnmtq0yeWhIsWh8V7Bgd+7iB5Yir/3Pvn5PFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeOEsKf0;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0DC3606A6B1;
	Mon,  7 Dec 2026 15:13:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QeOEsKf0
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EFDAC1F00936;
	Mon,  7 Dec 2026 15:13:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796656414;
	bh=1WUV+GpZeCSCJnckGM96NY0DwBZNcRIfzwu8r0yR8DA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=QeOEsKf0dbRGFDA/NaGayerxzVO8lwhJ5XASQXvJDVb4dZUx1rK4DIhIwsqAAHLuB
	 fuP/OgAGdHPvWHRUpxd8eppIUbuLvDvqjNWK6vYUf5HRC+9qXdzNPYcQ+fxG7KrkIn
	 yPEbxVHy9PIWTkspdX53Eg+60WbfM3O8ym29JrUG9n+ZyFJ/g3Ob67lxPr6APdpv9P
	 gkyHUIcHagsmAY0HkXVyclDZL8eUIWvrcXxCYgtaLf/BImFM7EpIl3tpV/PtIOs0P9
	 uhG4u4Ur7F+ojwNSbmcaMSIGO2IB3ChQ2MsE8XVFjWqy6MNhbJVznOvRQN+7e7zdJ2
	 G78eq9bJTrQMw==
Content-Type: multipart/mixed; boundary="===============3926558726156543322=="
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <284da99424288e5dcf33a50343ad21bfbed312dc3dd535f14ca33cf3fac45527@mail.kernel.org>
In-Reply-To: <20261207143634.40150-3-leon.hwang@linux.dev>
References: <20261207143634.40150-3-leon.hwang@linux.dev>
Subject: Re: [PATCH bpf-next v2 2/4] bpf: Add log support for kprobe_multi link_create
From: bot+bpf-ci@kernel.org
To: leon.hwang@linux.dev,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,john.fastabend@gmail.com,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,kpsingh@kernel.org,matt@bobrowski.net,rostedt@goodmis.org,mhiramat@kernel.org,mathieu.desnoyers@efficios.com,shuah@kernel.org,leon.hwang@linux.dev,linux-kernel@vger.kernel.org,linux-trace-kernel@vger.kernel.org,linux-kselftest@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Mon,  7 Dec 2026 15:13:31 +0000 (UTC)

--===============3926558726156543322==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Add log support for kprobe_multi link_create

TL;DR: Nit-level question: the !cnt check in bpf_kprobe_multi_link_attach()
still returns a bare -EINVAL with no log message, though the commit message
claims failed checks are identified. Add a log or narrow the claim?

> diff --git a/kernel/trace/bpf_trace.c b/kernel/trace/bpf_trace.c
> --- a/kernel/trace/bpf_trace.c
> +++ b/kernel/trace/bpf_trace.c

[ ... ]

>  	cnt = attr->link_create.kprobe_multi.cnt;
>  	if (!cnt)
>  		return -EINVAL;
> -	if (cnt > MAX_KPROBE_MULTI_CNT)
> +	if (cnt > MAX_KPROBE_MULTI_CNT) {
> +		bpf_log(log, "kprobe_multi.cnt %u is larger than limit %u.\n",
> +			cnt, MAX_KPROBE_MULTI_CNT);
>  		return -E2BIG;
> +	}

The commit message says the patch will "Identify the failed check", and
every other -EINVAL return in bpf_kprobe_multi_link_attach() now logs a
reason.  The !cnt branch still returns a bare -EINVAL with an empty log,
while the upper-bound check right after it gets a message.

Should the !cnt branch also log, for example "kprobe_multi.cnt must be
non-zero.\n"?  Otherwise, could the commit message be narrowed so it does
not claim every failed check is identified?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47847360087
--===============3926558726156543322==--
