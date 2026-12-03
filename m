Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796325842;
	b=okVqbI7EQLmXgwY5tDO5icuoYS8VKj0di359/TBZA/nC4nqq8YARNR1hfCs9DrHgC5rM
	 RscIIQgnarBXbYovh/pl25lJB7cvjcQNRZCcYSwIBDJkx7xfXsUgUZWVdWR/UMXjC2/Tu
	 cfLTj0GLYFYaY0F3qy53cxkPsOR8eiwUBv5k+oiGvo6gbQ7K6KLdm94WZKhiATDVtZdUr
	 aXCxIgYJ0UsvwffUpLNxlyGl9mAYbCl8kMvqyAahJRx4GGZCei1qUZbb1QZ3OtgrjrqTZ
	 azfXccKhzWSDxmA34seF3l10hvfX9+QnJzECKKcWSe72h5YOLyqfrDM9rkjwI61tdxA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796325842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=L7SLdvlLzMtUSNyDHxpZYVgH9H+dWu0kZ/E3GNfEyKg=;
	b=ZJTi7+dACnhrKKRO0s6YSqI8JzUIYBJ9ZK7JEaNQ+k120Bs8GRv33w0E8zzM7Pgku6HA
	 AkMzE0d8gWN8JaUa8zbKgb35SWywnkDW9LnBuQbVQowQW8IhI6QQlYnjsV3JAVCytWg/x
	 1+ww+hfNxJ4xzwzrA3nDGCg3CS22OEtG9QCsgU2T0k3cs1b6Gz0U/NjNSRQrgqR6cYsrC
	 znoKsWNAnZHaO4B/sHJJ48spA8LtiWAXkNq4u8Nkjxz8T/y6rk+O6qrxo54dNb2nSYShx
	 1YfyZxvclATlIgxQ8jyiUmti5rEztp8V254/8xUFRHKZTIK28JfamfS1LzREJbmFdxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="MsHPV/5e";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4789B606A686
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 19:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=MsHPV/5e
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C72101F000C2;
	Thu,  3 Dec 2026 19:24:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796325841;
	bh=L7SLdvlLzMtUSNyDHxpZYVgH9H+dWu0kZ/E3GNfEyKg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=MsHPV/5eCmoKrxLsWcQfeOMFUXO7sF2WF7HVDX1xRUOvby3SSu0we8G146Q28TaUW
	 u98QEHikoXib50h0pfN3FpDGnMPrYukDBfQtna6pfxlGVIErv2JcZAGllbyh2+TTki
	 BLZbUg0nR+173q4g8YoTLi+BuXH8B+GSTfS93mGw7Mtij1ijdt5qNrr6CXoxTALbAm
	 tKlfvuyXGf0hZBLJu5luNrpqpDufilc2JHhOkpMWZFteDWrxUoZAgfwfHCK/k2x+Ov
	 8zD1yUXC3iGEJaQuWVdtyrsCqaLFmdPVV7Jv4dyCjs09sSO/YoDjUDmD1FZMpFnmLi
	 XFPr731o1xKcw==
Message-ID: <sashiko-outbox-248494@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v10 02/19] tracing/remotes: Release tracefs,eventfs on
 registration failure
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vincent Donnefort" <vdonnefort@google.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261203190007.2431041-3-vdonnefort@google.com>
References: <20261203190007.2431041-1-vdonnefort@google.com>
 <20261203190007.2431041-3-vdonnefort@google.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 19:24:01 +0000
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing/remotes: missing Fixes trailers for
  trace_remote_register() leaks
--

commit ec7aa1b83ec0316a5a0746c15a8cf3428cf168b9
Author: Vincent Donnefort <vdonnefort@google.com>

> tracing/remotes: Release tracefs,eventfs on registration failure
>
> In trace_remote_register(), if registration of events or the init
> callback fails, the created tracefs and eventfs directories are leaked.
>
> Release the entire eventfs and tracefs hierarchy on trace_remote
> registration failure.
>
> Signed-off-by: Vincent Donnefort <vdonnefort@google.com>

[Severity: Low]
This fixes resource leaks on the trace_remote_register() and
trace_remote_init_eventfs() error paths.  Should this include:

  Fixes: 072529158e60 ("tracing: Add events to trace remotes")
  Fixes: bf2ba0f8ca1a ("tracing: Add init callback to trace remotes")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261203190007.2431=
041-1-vdonnefort@google.com?part=3D2
