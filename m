Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797217007;
	b=AJWBdMX++8tgF73/kGVU7XX4EI1mdh9ODGDaKhr0BGaomUuggwUhrpX/9x6ByaAPZg4t
	 jNQxSdOu1nGNUM/Z4SIYsA83OW7PpYTlLmalbPEor/WeGH/FucH0T0Ke4UkSN7JtIHgdK
	 BEKf41O6rGzjhmX191yv4QahAemAOU1xJ8Xpcxs9xrmhRYJRRREkqnUEKMfItyqy1RusY
	 WoA3YPQlv85LrhPdonwcHZeAnc0abqQL1hWpxIVgEhOhcpalCQ8rCxLn4GtiaWVMKwOd6
	 GeoGqsOOVsd0yqSLtnFrFjFg5yxZg0c2ydfnAWy/E7XhEQKGwc7ke5vhnF0Tm5bfG9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797217007;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=TVT+I1sJdzcBy2j69MlkmzialypM5Oq6aMjwJnaQWrc=;
	b=nv4cRYZMQL2xFyEzt0iLqFA30AjheLqhpZS0NWlFhNk28NErKW84rzGYWJO9Wnx4zD8a
	 TTiJKUBifQFvEQOuVBMmZoVJ/pdOxJDegabtOXJ63qZvdZb5f1treyqejC5ts/1cn0IWc
	 +X75zolhl9ugbjA5f1byJ6LQ0uTfCw6tD9beF7euP2Qm/Ks+BQmKnONN3f36AmnQKgGD1
	 PkpIe2sFGHtNb7jOhI+zcX0R63B4gmWlWRLwgq2/c44qLH/U0dGuy6ExU0dT8UDt7oLhm
	 yAH62KUIzqyfvkUYSScDpSuzXhfas29TD+xY7zPakrGswh1mzvlydVhhxsAyz6jxZNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INrqQs6T;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62D54606A31D
	for <linux-trace-kernel@vger.kernel.org>; Mon, 14 Dec 2026 02:56:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=INrqQs6T
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2ADAC1F01564;
	Mon, 14 Dec 2026 02:56:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797217007;
	bh=TVT+I1sJdzcBy2j69MlkmzialypM5Oq6aMjwJnaQWrc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=INrqQs6TYlGM873p3L51hnsfTczzsYAYqxVeBuK6SWr8FfhwwdwbqRT8P3EUEmlGo
	 1B+sc53FWxl3eLgOpLAABPjLLRglx4zwvc7cIgBbByNopjYB4BjPZBmQYsYHaKODSp
	 lCz5fXJtApI1d/+8Dqa4cKR1+ss9qYf0QBsVjN5Q/MkYGbXaw7yEuY3BNHrOoRECR3
	 Eejs0hPUjcodx5QM4BCMJjXaQoDEXcG2/I4Wp8CSSbewApI3i0SsQ1ftxPNDG/YE24
	 ZVT74BO9fDhMWl46kXGhh7HLr6E4OWzOKBZHksxBl9WTi7KfUYDm7rYbHQcDPxfz94
	 YWz5jaUx4dSfg==
Message-ID: <sashiko-outbox-267710@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 6/6] rv: Do not send the trailing NUL to userspace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB70098C290DE11DC20340E0D9B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093467ABAEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB70098C290DE11DC20340E0D9B7502@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 14 Dec 2026 02:56:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: missing Fixes trailers for trailing NUL read bug
--

commit 4069e96e251460749f3a87245d86f15fee9ffcc8
Author: Wei Li <liwei391@huawei.com>

> rv: Do not send the trailing NUL to userspace
>
> In the rv module, there are three read handlers that pass
> 'strlen(buff) + 1' to simple_read_from_buffer(). The terminator byte is
> not data, so the read returns one extra byte. Pass strlen(buff)
> instead.
>
> Acked-by: Gabriele Monaco <gmonaco@redhat.com>
> Signed-off-by: Wei Li <liwei391@huawei.com>

[Severity: Low]
This fixes a user-visible bug in monitor_desc_read_data(),
monitoring_on_read_data(), and reacting_on_read_data().  Should the commit
message include Fixes tags for the commits that introduced them?

  Fixes: 102227b970a1 ("rv: Add Runtime Verification (RV) interface")
  Fixes: 04acadcb4453 ("rv: Add runtime reactors interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093467AB=
AEF18BCAA4E953B7502@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D6
