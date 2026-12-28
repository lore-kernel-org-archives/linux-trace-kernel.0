Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798445658;
	b=Kh4bUDjoTU/4AGig1vQGTRvRGcZzgGXDk8RfnEpwH1QJ67pG/mTtMwde7dl4d+C3n8Ig
	 dqZBpQXvLEhiRGkMdp4ZMnzwycnw+Ux1jkPPOFEUu6D7nAPgxV7Du1PrkOQQxS7k1pw6l
	 qd86vCiZ2L6WORVzOG3MxJ+q6/8kXDuRQsdo3QCNWsLWCYLey+5Ut6nuInj/B8fyqMQUU
	 y1Z7NnginOHsxZLi0Ls8iOLuHeHGAz2Witu/HuzbKw9n0WjgBSMnPy6s0CxABY+y0PqNf
	 IpN5xKUsQye10ZDyc1PRm8/AprTYZYWGKFVH18aolnSCjDBElSBQMHCqhcJi8vppBvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798445658;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=S+OFrFmTZPNOyBddMg12jxpX+SNH7A/rTxrelW/rbSg=;
	b=09+yTVAz7Nv0aDUcxrKy+m2bfEO+PY+8zGv/+qdphRvxZ8vUvmm6yxfJhdoew6/ldEw4
	 mfSvokRae99f2nl++txiTSrg6cTdbfp1pYNdwtp8aGuFO5y1cgQuK8ptarKtmtQUAgS+E
	 UllQlefRqp2LoBydNaltJctxklWwxOAAYyPAkXcOZTAC1jB2eIUnog0S0gFrRFDitKC8Z
	 cBf8h3IUZZ+9XLma/VkqED5F1Nu+BLaWRu8Hrqs7Bv3SJxyRRiWzdc77k+74GLX30k9kI
	 EgoNpCUEOdJpLSP9eYq4fK7MgD5lCeQ3RgfX6qm23oRR9RlxhUl3PzzjZw7QeHZD9UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC4EIT+Y;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F031606A31F
	for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 08:14:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=SC4EIT+Y
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EF35B1F000D9;
	Mon, 28 Dec 2026 08:14:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798445658;
	bh=S+OFrFmTZPNOyBddMg12jxpX+SNH7A/rTxrelW/rbSg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=SC4EIT+YXFATeqYPYZijPwXhhKtLQMAiGkeAkWpXKe8IFYxuKMZXccfN+OyGhj5pM
	 USVwtFNyl6qYR1ngsmNRieMl6xKEqr4n8CfVgV8Lbg5CRM4bW+aoZ0Zj7BXaCcyQh/
	 pJ7PRQd+wZ+v8VSC7+/ND4Fp1j7VQn4RuD36lIsbRLtcOg/f8wpjQ4rs3Q2Oxy8e52
	 cDLIDJ4F/jS1F+wW1NgsBRjnq/YgIMsgtiCzOfPRR/5c0v+p2ztEBB/ytaPNE9e2RI
	 2Om562vpYyUdGQnD9qIJtRPkhcuYYM2WzlNYitPoiHmZx6in3kisKzmfsB0odUYRgH
	 SR+Cj5V+OLOYA==
Message-ID: <sashiko-outbox-290148@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: Free trigger reference on enable failure in
 register_trigger()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Cong Nguyen" <congnt264@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261228080031.3664881-1-congnt264@gmail.com>
References: <20261228080031.3664881-1-congnt264@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 08:14:17 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tracing: Fixes trailer cites 85f2b08268c0 instead of introducing
  commits
--

commit fae76ab207ee423f11484cf7b3557adb0a88d676
Author: Cong Nguyen <congnt264@gmail.com>

> tracing: Free trigger reference on enable failure in register_trigger()
>
> Both register_trigger() and event_enable_register_trigger() invoke
> data->cmd_ops->init(data) (which increments data->ref) before calling
> trace_event_trigger_enable_disable(file, 1). If
> trace_event_trigger_enable_disable() fails, they remove data from
> file->triggers and return without calling data->cmd_ops->free(data).
>
> In event_enable_trigger_parse(), the caller already holds a reference
> via event_trigger_init(trigger_data) (ref =3D 1), so init(data) bumps ref
> to 2; on failure, out_free only drops ref from 2 to 1 via
> event_trigger_free(trigger_data), leaking trigger_data.
>
> Call data->cmd_ops->free(data) in the error path of both
> register_trigger() and event_enable_register_trigger() when
> trace_event_trigger_enable_disable() fails.
>
> Fixes: 85f2b08268c0 ("tracing: Add basic event trigger framework")
> Signed-off-by: Cong Nguyen <congnt264@gmail.com>

[Severity: Low]
Should the Fixes tag cite the commits that introduced register_trigger()
and event_enable_register_trigger() instead of 85f2b08268c0 ("tracing:
Add basic event trigger framework")?

Commit 85f2b08268c0 ("tracing: Add basic event trigger framework") only
added the initial trigger skeleton and did not contain either function.

The missing free() calls were introduced with register_trigger() and
event_enable_register_trigger(), and 15cc78644d00 ("tracing: Fix possible
double free in event_enable_trigger_func()") caused the
event_enable_trigger_parse() leak:

  Fixes: 2a2df3211588 ("tracing: Add 'traceon' and 'traceoff' event trigger=
 commands")
  Fixes: 7862ad1846e9 ("tracing: Add 'enable_event' and 'disable_event' eve=
nt trigger commands")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261228080031.3664=
881-1-congnt264@gmail.com?part=3D1
