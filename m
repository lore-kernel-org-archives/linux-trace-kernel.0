Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321550;
	b=CbR892YEzBXcA/tikkiY2B/DLbA5D3haebJ0ooJpCgSft9POMNHZmif9M6HaGfuCF3Fw
	 f5LbWsMRCxa3jGoS6RZyXVmyJDz0X8/f0SO2D/dg0+ZdkzSjVCkJaT90GJpbezO9hkT4y
	 WH2PdYqUAy1sFQHz/wWrdcM/dZ7DlaEYK8lmOIjNQXEI/860pcprNy50TgmEHm6P0c1y9
	 YwGOp9ApifkI0XbBNqq1p8LxPTsmwAC7eGIjl0/hca7/POnpND3BWhFZqPCcMNiZYP6Do
	 h6ZxdRb2ma1+lQlpAZ4lw2gGnrGsp4VugWeJKAfInNK2H12PsOIncNRoChUGJkGGagg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321550;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=etS9Y1q0S6vfFqwaKtKJWew5YzMUSMLGmK1THPpm6hk=;
	b=geOY+DGBCSKVNEcgT1c9EOuRV1vD8C1G8uzHlZyAziri2qISaPBXjNJmZHpKpdqXIMu2
	 P6Obw6zQ3aedAwIlHRAy6Oupdas+Vx4AXFZeI6ZT1ddIk9npbZlwKEL1RcDX1h8Y0lwxh
	 bbQL9jq60cPbZur4WDrVyQDsLGGS9P1csaBwt5bVj7ujiVxAjRRgvaYHVqkzL1lkJ/Q5V
	 Yi+tXI18splyKxhcCpQI2eV2vk98CPqVQrymBBZeMiAAhXi7b1iO2fdhLDHCQRNtJgPJ1
	 KPcnjORptOiYs4wUGjQX3+2Sil0VeFecWSb/nhzJXecuDGhmSk1CaYoZr1cEVkn5Xgw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="GMx+0/5R";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D08B606A322
	for <linux-trace-kernel@vger.kernel.org>; Thu,  3 Dec 2026 18:12:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GMx+0/5R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D4CC81F000C1;
	Thu,  3 Dec 2026 18:12:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796321549;
	bh=etS9Y1q0S6vfFqwaKtKJWew5YzMUSMLGmK1THPpm6hk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=GMx+0/5RUmf683h2J4JehuTv6r3c/01do1WP5aDvHVFv8a2ETGaFwHewQq54N+5np
	 Z8C4z7b6rT1WTx0lG9aAVljIa9ObKSbw1p3ni1O5l/geBQyiZErdbldQBOgvhYYb7d
	 N8nqhoLIl/bFSv/Kf4ew1O9+Dr79XGH7PKnPvGhxTOCAQXSdK5bfnsudG4x6apZAKk
	 ZufM6oO0dPXswNvI5aBpGOsaS7je9qrsDH8iwpebbk7t5JJBgoDE8n5wdDj3+6mDg5
	 nrwnfkBkaPqItUEc6uMqMt+YV4fKW+sgTjfkoq8PK5skZwFSWbxtBLeXaFj5yfe06t
	 XaJPA+Or6dOfA==
Message-ID: <sashiko-outbox-248354@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] tracing: scope named triggers to a trace instance
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kyuwon Cho" <kyuwon.cho@skku.edu>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <179620737571.2194197.4278377734144085291@skku.edu>
References: <179620737571.2194197.4278377734144085291@skku.edu>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Thu, 03 Dec 2026 18:12:29 +0000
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
- [Low] tracing: cold tr field pushes list.next to second cacheline
--

commit 691921d27308db5056e717b3e5eb378c3c9b791e
Author: Kyuwon Cho <kyuwon.cho@skku.edu>

tracing: scope named triggers to a trace instance

This commit records the owning trace_array on struct event_trigger_data and
checks it during named-trigger lookup and pause operations so named histogr=
am
triggers are only shared within the same trace instance.

> diff --git a/kernel/trace/trace.h b/kernel/trace/trace.h
> index ff08474d6e798..67e904b8bc033 100644
> --- a/kernel/trace/trace.h
> +++ b/kernel/trace/trace.h
> @@ -1935,6 +1935,7 @@ struct event_trigger_data {
>  	struct event_filter __rcu	*filter;
>  	char				*filter_str;
>  	void				*private_data;
> +	struct trace_array		*tr;
>  	bool				paused;
>  	bool				paused_tmp;
>  	struct list_head		list;

[Severity: Low]
Does placing tr here push list.next into a second cacheline on 64-bit
kernels?

struct event_trigger_data comes from kmalloc-128, so inserting tr before
paused moves list.next from offset 56 to 64.  event_triggers_call() and
event_triggers_post_call() only read earlier fields plus list.next, so each
active trigger now loads two cachelines instead of one per event.

Since tr is only used under event_mutex on the control path, placing it
after list alongside the other named-trigger fields (name, named_list,
named_data) keeps list.next in the first cacheline with the same 128-byte
struct size.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/179620737571.219419=
7.4278377734144085291@skku.edu?part=3D1
