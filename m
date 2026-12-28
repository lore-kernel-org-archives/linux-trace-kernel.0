Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798463147;
	b=lNWCCSY/vsju+Y2oQ2/ekPrAC6y9dcEs0Dhf7EzudYHfej3El8VAdR4ACARJXcHe1YXZ
	 8C4M/4pXVGhqrPViAO+5o154seUn4gMAg2KRAZiLyv9HcFB0QqAmR/Fg9aCI3x2OmjqTA
	 4QPGYHcmzGrmGn+Q+chUwBL278IZ6pF1RS+Wdt1uOTboLyM3w4cA4wDO81DfUWB9vq3GP
	 YV/26/w0TTPp/cFTmdlPQdnojpZFqXAfZLBo3KROCw+OE9T8LeMzKJlKWoqGrJsLcQoWD
	 MvBaHn7hCsU2HDUvwCWY48pSPfEI/YhDtBWWeSAti+vedI8MQH7yCYc12WvfrT4iz6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798463147;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=6RBaHx5pZ382jguJuXiYkVpsctw8DDhSJkIJno3qxBc=;
	b=kiMz/Zpc5btvhv+ZtcFK1f1GNL/EDOXAR9EWzEO1X3YVB3El9WBa0alsQpr5svaKMk0q
	 HExiEAF9PmgHGDf0l01OeH3rgeaZHNSMctDJjItJkF8Ws2/kH5Dmv1eRyrO6Oy2hSO8z1
	 oKOH1OOzB9/KkLRt2TjAI+yaDhr0aDRR7Wcv7OO9OSvRlFgfAQxe4UZISug93LURilYIJ
	 0eK0u9Sq9RueDUudJ/LJmpj/8PVDJphxmFZ1re3tv/aw1NzsJMZQHGCODMcguzH6g56nN
	 M9aAVWzLpZFcSL5hQrpcX/31xdNlhijiRxu1N+fpEB1q/52D/EK4D6DqXTiRvZua9pg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0qHa0lX;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9635606A682
	for <linux-trace-kernel@vger.kernel.org>; Mon, 28 Dec 2026 13:05:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S0qHa0lX
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2C8761F000DA;
	Mon, 28 Dec 2026 13:05:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798463147;
	bh=6RBaHx5pZ382jguJuXiYkVpsctw8DDhSJkIJno3qxBc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=S0qHa0lXAYQ+xw9p13ZjyeFY94J7yMRjeJMmVGTrc4LdakFp9zXCCYPovfGCAsLx2
	 vlMgqAHEKAQcVnZGi1LZgoxFcy65t0xKiI5rdbhIx8E0kA0Z6HIsf9iZs5FZrFXvog
	 hUTazgr5dW9DxyZuxtvoT6MwikE/9MorIMI0OU1fr/QxIbCms+ENyMhfsvFpicABiK
	 guKUJuAfrI9RIWySolYkTYbty9MhiWVRwmJELB8SmH1/QpMJwzModqNYVrQ8/Rgpev
	 7gDYXzl9SmLbRKR4Ru2/BEjAO7+zPxJrd8wPCBWsfLyF3xWVk4+ugJROf+PKTnTFph
	 vlabWtAMdPTCA==
Message-ID: <sashiko-outbox-290419@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v3 6/6] rv: Do not send the trailing NUL to userspace
Reply-To: sashiko-reviews@lists.linux.dev
To: "Wei Li" <liwei1412@hotmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <CY8PR19MB7009FAC441E7514C0107DA1FB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
References: <CY8PR19MB70093315D7763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
 <CY8PR19MB7009FAC441E7514C0107DA1FB722A@CY8PR19MB7009.namprd19.prod.outlook.com>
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
Date: Mon, 28 Dec 2026 13:05:46 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rv: missing Fixes trailers for trailing NUL read bug
--

commit f782778df80d72f61e4a302081af919f4c6500b3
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
monitoring_on_read_data(), and reacting_on_read_data().  Should this
include:

  Fixes: 102227b970a1 ("rv: Add Runtime Verification (RV) interface")
  Fixes: 04acadcb4453 ("rv: Add runtime reactors interface")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/CY8PR19MB70093315D7=
763568F917867BB722A@CY8PR19MB7009.namprd19.prod.outlook.com?part=3D6
