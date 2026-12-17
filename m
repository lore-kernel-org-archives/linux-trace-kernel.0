Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797472511;
	b=40ddIpxpidhEPrDo+NwA1kQXpb3qpYTJt3Cn7fhimkEmPR6oKkauNXOb4+pIrL7kZdVI
	 q1g92U4La3JhvMXjQuIu6mdL/sCDAl2vjqcKn0gKmd0/lQrBHGq9K0MhANq6ZTLNWP9Qv
	 hBSzTOf7xZtWsGYVk+KeTNmIPcfgYS6vA7O8oc2ZWHbPrc4LJKhMJuYNs3XFPEkT4FyN7
	 12BXnEhnIR9IxCfnXlAuJmDnUsNGWAVBXUzH5LlVyGg33v8jkkauWCAgHMpp8kx/ERR9Q
	 I23O6YPJK/zHuKksJvX4BDG+6IsRtBeYj0wN5/JErl1nSI+R6D80tJuOWIO3gCZqouw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797472511;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=gEyU7NQXoj7lyNwgntu9srPYTrZ+bq77tuNTqQnu9qo=;
	b=zaQCqjIskAQ4rLPDnvfj8cmin9U06eCsLsgl+fLbJqfc63fj0E/yFrOx8PTHlkRiNjxJ
	 Bpml8T3u9TmQEe4lmHfTS3xDvzn+ilncGPzli2Nkkcc+GTeHz/zIS+VXHf/uHcV9hmB4d
	 sykFx8Zd7DXe+2PEaNIrtos6L09v/J/yAQsenyovpB5Dj5CtyQWlmKaDeJzanyzxXnQc2
	 ytBzYBs8YwH8fs7V1k1kCIr8FN4RMEdPBG9MBkc2JIKv3zhCHEuJ8cLzsPDOMtiw5U/ax
	 s/tLHxC1nlKXSh7QHcULylSOJlt9FBUb113WNYiaYtBFGtED/YJaxiopCp7b77O03XQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWN3Ud7h;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3A45606A33A
	for <linux-trace-kernel@vger.kernel.org>; Thu, 17 Dec 2026 01:55:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UWN3Ud7h
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BD78B1F00936;
	Thu, 17 Dec 2026 01:55:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797472511;
	bh=gEyU7NQXoj7lyNwgntu9srPYTrZ+bq77tuNTqQnu9qo=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=UWN3Ud7hXr7XU+X00cbMi2LQxbESjs/pSUbsVWLRmLSJag7nDYQMPMPpLjbo7kcnF
	 MGEfsYu1ihSCqiPmSviucodf3BfLbKSujyLi2lUJIpWc9sROqVdORwqwWmR3oAA9DC
	 U97tqr2e+ZYgudnfUg1KfuWwqT6AqYaB4xc5wcWQ2Fkiye67INxyBzdnXSJiSIqfyw
	 QpcdiB4g7Sy6Y0wThZPWnAhv/QBNFjC/TU0qIwYeXA+BxdWiwhex5iK6htherqNubz
	 RE1MahvvKUwql4pzJfck62ngFzYPFPf2FdCydCp/kEoQAbTLM87afKFuGwxxGFoEJH
	 3HQZ+FNqxtLYA==
From: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
To: sashiko-bot@kernel.org
Cc: linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v4 5/6] tracing/hist: Do not call event_trigger_unregister() on hist_trigger_enable() failure
Date: Thu, 17 Dec 2026 10:55:09 +0900
Message-ID: <undine-1797472509152447193-f629ae8b3cbb0e30@undined.local>
X-Mailer: UndineD 0.1
In-Reply-To: <sashiko-outbox-273538@kernel.org>
References: <20261216144524.46878-1-mhiramat@kernel.org> <20261216144524.46878-6-mhiramat@kernel.org> <sashiko-outbox-273538@kernel.org>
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

> [Severity: Low]
> Is the Fixes tag accurate here?
>
> Commit 92383cef6679 ("tracing: Undo the registration when enabling the
> histogram trigger fails") did not introduce the refcount underflow; it
> called event_trigger_unregister() to pair leaks that existed before the
> earlier rollback patches in this series.
>
> The -1 (-EPERM) error masking in hist_trigger_enable() came from
> 067fe038e70f ("tracing: Add variable reference handling to hist
> triggers").  For the error-code propagation fix, should this cite:
>
>   Fixes: 067fe038e70f ("tracing: Add variable reference handling to hist triggers")

Keeping Fixes: 92383cef6679 is intentional for accurate stable branch
targeting:
- 92383cef6679 was backported to 6.1.y (41f41ee7e2bf), 6.6.y
  (880712b6f481), 6.12.y (c7ee2d573357), and 6.18.y (51b07104d563), and
  is in mainline 7.3.y. All of those branches need this patch alongside
  [3/6] and [4/6].
- 5.10.y and 5.15.y do NOT have 92383cef6679: their hist_trigger_enable()
  still unlinks the trigger on failure, so [3/6]-[4/6] do not cause a
  refcount underflow there and this patch would not apply. Changing
  Fixes: to 067fe038e70f (v4.17) would incorrectly pull this patch into
  5.10.y and 5.15.y.

So I will not change this Fixes tag.

> [Severity: Medium]
> Does splitting this out_unreg change out of the earlier rollback commits
> break bisectability and stable backports?

As I replied to 4/6, this is intentional.

Thank you,

-- 
Masami Hiramatsu (Google) <mhiramat@kernel.org>

