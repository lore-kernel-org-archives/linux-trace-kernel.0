Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797577364;
	b=c9Gz0T2R+/mY2XSaWHq3ASeGilh/Z8Z1c0ffa40CPQ+v8rGu1T//6x+I1uuGud32atBs
	 II/lMkuLm152MfUSaSl3dXp0XHE/LBSuoVJcw56C3/CpzCyc8Y6UX10I38CCiZJeh/R3j
	 MPSQ412+LUGtNNr846jXidUA6KU2Y+HHshzaR75xy6KFfy8RTp0op7gvrA6i+n6up9LwG
	 TT9vrnDkzyzrzeMj6Yp1lJoGg/CM55ffYhSUu9tr6I6tib72/JhWnihdnkutp1zvUQkil
	 eVFE0A49QJ2uZp5ToVnKuvyeGdHzkwAAiSe1IX4A+Mx3sgkiknRYbaMkx6l3r7QHZEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797577364;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=IpQRmBBEz8RTScWTrRTXnKBMhou80ZPGhS8atPkHy88=;
	b=yBM5hgvbtsi0q2PxWFrAzhNQ5SrzUsK86xEAlXsUQQFce2ywa/vBF7XznzgD/5r3P1UB
	 5RYJuQV9lrpJO0KPp9PQ3mVcEMzxlsbNxsYMg4r5I7syBit3lMVbgVoijKxWZzru1oINj
	 SvHxqfV5dQt02qR3in39rKJvR2utx0qy7c4odL/yrstlLLyqwaeFWBWjACC/+lJQdfRmf
	 iSvIPm3ycqauPZm7wB0homrNCbKxaohEWHPN/FY8SqhGeLZI/cuqrx+I4Skfyeq0/kAdZ
	 mJgUbvZ6VQs10/biRWCZlbnEopD0FtQy7KgKtH50GpzUZzseODFa27etQtVHMouD7iw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHc0cdxN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF996606A32D
	for <linux-trace-kernel@vger.kernel.org>; Fri, 18 Dec 2026 07:02:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=PHc0cdxN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3033D1F000D9;
	Fri, 18 Dec 2026 07:02:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797577364;
	bh=IpQRmBBEz8RTScWTrRTXnKBMhou80ZPGhS8atPkHy88=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=PHc0cdxNdobcQxqMqGesHs9vTuDaZp4POdC08ozPfxiOr32zDr+z561eIK5ZJUjm6
	 G2aqfGiDtOOq7WUFuWQa9OfqNVbBwd/zvZRNFtAkhE+O0w0z4M7zMEvixasq69Dp5P
	 UULLWDM4ewC+tcxW6dwsHdzYk0tTKafMXhkuq44FHe4JIHQYwAJfUtw5/m2aus4OZ8
	 7kVHEDAXRc6lTlzqEyKY2x+TR9WSp3mBC5QXuPVLM5yzThdTJAS+r3mEougLzyNpiq
	 vh8bdNxn6JXMsbcVM9B24TOpOxfYti9eAj5dujhGc08k0FPYgkMrVzIMgU0xs37Bow
	 7jPO4CR8FRCiw==
Message-ID: <sashiko-outbox-276864@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] wifi: mt7601u: remove unused trace events
Reply-To: sashiko-reviews@lists.linux.dev
To: "Torra Sowmya" <sowmyatorra@gmail.com>
Cc: linux-trace-kernel@vger.kernel.org
In-Reply-To: <20261218065156.5637-1-sowmyatorra@gmail.com>
References: <20261218065156.5637-1-sowmyatorra@gmail.com>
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
Date: Fri, 18 Dec 2026 07:02:42 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] wifi: mt7601u: inappropriate Fixes trailer on unused tracepoint
  cleanup
--

commit 67833a8a936fa0ce7af0e39fba6de90a23dc5282
Author: Torra Sowmya <sowmyatorra@gmail.com>

> wifi: mt7601u: remove unused trace events
>
> Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
> and mt_tx_status trace events, but no callers were added for them.
> Remove both events.
>
> With the tested x86-64 configuration and CONFIG_MT7601U=3Dm, size
> reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
> and 1360 bytes in data.
>
> Fixes: c869f77d6abb ("add mt7601u driver")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

[Severity: Low]
Should the Fixes: tag be dropped here?  Removing unused trace events is a
cleanup rather than a bug fix, and carrying a Fixes: tag in wireless
queues the patch for automated -stable backporting.  Commit c869f77d6abb
("add mt7601u driver") is already referenced in the commit message body.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218065156.5637=
-1-sowmyatorra@gmail.com?part=3D1
