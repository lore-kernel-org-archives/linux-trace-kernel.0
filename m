Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497558;
	b=Oj6nX0o3C+Z9AttkuBkS5VM9cqwWXjR6/V6sP00PWP0SN4TQHKw/qJ0lcZzz4UvuJByr
	 s2boIi6isuKfeYBBt0Wi5NiUiusuPBNw5N2wlgzwZpUAyFSNT2N6vQlps96ILXPUYfI9P
	 f+qOkU/j/Jk4Xwjg7qirY+aB6EiB1pD11stjN+kmf23W1P2g/SuGDc3y90G/xcYeRKXOe
	 U+5EBTlWdzteo+uW04KPDxzljMQ8ZKV45vxY2I2KyBssb27O5a/ZEIjvOCxjbyuEYlOzG
	 GsIvLnj/MaWaqzYusHzzMGsRn+fnlDNUnU+RZrOqfLB1Ebb/2MpknXIrvgStTOxp9iA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497558;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=C2ym8JKrqxSeMhI9XlQrquNQ4bnVxOJ12PnKHc5HNmw=;
	b=TERM78jvr9DDp6Dgx5w7qdu+CRk6+igjB0L1Lv+8RGbzmpPRVi13Q2O0F0ChYpxo4+fH
	 rhga+zizkgbMJOXdGxhWn9+GJEAp9UOmXAvVaA0sX6FR0+L9kNMnxze+n1UpZbnG9nsXG
	 fTkrlohtiUdZGCe8k/bpZqSv0xah6VOPA9Gf+91HCD2NP9PC4oD/mtV2+46BagHdQ/sY0
	 6caw6HpVM0ZkJ7/d6HuFiuWHi+RI+qvmfmgEdhyL3ymbN6s2n69IBK1lYDgewnagL5GOs
	 M89wm3AvvO36HBmAEWPYCc2gZnWrmirr57S09FLpJrjeewSfHN3u4tylyi+wy5GxiYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miSS2xUq;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8C60606A31D;
	Thu, 17 Dec 2026 08:52:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=miSS2xUq
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 738AE1F01564;
	Thu, 17 Dec 2026 08:52:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797497557;
	bh=C2ym8JKrqxSeMhI9XlQrquNQ4bnVxOJ12PnKHc5HNmw=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=miSS2xUqN4hCza9UM9grwoTrPBNDunVN6WXi+rXtEgtHNpreJIp/uLfckNR58W5O8
	 yxw1O413Fzm0wKsk4Pn++AdlLWYOD7zwHorOnnXY/2jtKUdlKgXt9xjFOD11kn0vZM
	 xEWKq9lSEepqyCZYb02O64/uLc1FxL5hK5TvCJEWhsmu7fINyoWzFiUtz1VgmH3Tne
	 dy7jIkCzlnpLCbElnyk9jQvrJV1wHt2wtF2h0YEmpKkWNLL3KLb4NmGU2JntqKg2f3
	 /yzCXzJ4Tblu95O3UPUhEnAUEf4xHmM6/++0zskZP+rxJyXiVMbVs0vaiD3zk/EajM
	 hEFkGMKQ6WPiA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: Tianyi Chen <hi@tychen.cc>
Cc: Steven Rostedt <rostedt@goodmis.org>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>, Randy Dunlap <rdunlap@infradead.org>, linux-trace-kernel@vger.kernel.org, linux-doc@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] docs: tracing: Explain how uprobes handle file replacement
Date: Thu, 17 Dec 2026 17:52:33 +0900
Message-ID: <undine-1797497553272090978-cb8440b5469f913b@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <11e7c5d637ab86af2942bfbc2942a74886cc44f6.1797433998.git.hi@tychen.cc>
References: <11e7c5d637ab86af2942bfbc2942a74886cc44f6.1797433998.git.hi@tychen.cc>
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

On Thu, 17 Dec 2026 00:13:18 +0900, Tianyi Chen <hi@tychen.cc> wrote:
> Renaming a byte-for-byte copy over a probed executable leaves the
> listing in uprobe_events unchanged, but running the copy does not
> trigger the probe. Re-enabling the event makes no difference.
>
> Explain when the kernel looks up the pathname, why a hard link to the
> original can still trigger the probe, and how to trace the replacement.

Thanks for updating!

>
> Assisted-by: LLM

Note: Actually this tag has been obsoleted. See commit 1e035297ffda
("docs: remove Assisted-by references"). Please remove it next time.

I'll pick this to probes/fixes. Thanks!

> Signed-off-by: Tianyi Chen <hi@tychen.cc>
> ---
>
> Notes:
>     v2: Explain how to trace only the replacement (Masami, Sashiko).
>     
>     v1: https://lore.kernel.org/r/20261214050808.2913602-1-hi@tychen.cc
>
>  Documentation/trace/uprobetracer.rst | 11 +++++++++++
>  1 file changed, 11 insertions(+)
>
> diff --git a/Documentation/trace/uprobetracer.rst b/Documentation/trace/uprobetracer.rst
> index 01f6a78..83752c9 100644
> --- a/Documentation/trace/uprobetracer.rst
> +++ b/Documentation/trace/uprobetracer.rst
> @@ -18,6 +18,17 @@ current_tracer. Instead of that, add probe points via
>  However unlike kprobe-event tracer, the uprobe event interface expects the
>  user to calculate the offset of the probepoint in the object.
>  
> +The kernel looks up ``PATH`` when you define a probe. Uprobes match mappings
> +by inode and file offset, so running the same executable through a hard
> +link can also trigger the probe.
> +
> +If you rename a different file over ``PATH``, ``uprobe_events`` still shows
> +the same pathname, but the probe applies to mappings of the old file.
> +The kernel does not look up ``PATH`` again when you re-enable the event.
> +To trace only the replacement, disable and remove the old event,
> +then create and enable a new one at the appropriate offset in the
> +new file.
> +
>  You can also use /sys/kernel/tracing/dynamic_events instead of
>  uprobe_events. That interface will provide unified access to other
>  dynamic events too.
>

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>
