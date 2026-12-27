Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798351441;
	b=WVqgxBvIermc48B7OVSJs9Wa1ZH2D0Ii6CxMKLXnrCGVUS6itofYqDPm0owPl0ZRRJuc
	 z8FY32Tzxn1x+KNvKtBATERA9xrnU5wwOeDs53piWzyUwSQLIIePVOpzGymFD7dswyEOu
	 b1Sp3bsxj4K/7pcJPg8aH5ZxSvDluqF8gcgJ3UtiXDBMHu9o1cvqt7ZOyyAgA/+nDl/jf
	 0vmZlwX1sgTEM+aq6t2Gf1QwSivggJCVuR1DVelFW64qWYDPJjYfUk0jb1KFf2wMBjO9p
	 P14kOa0HGFPFGljZn2NaGxQzqbDm0dj4zbYVRRjJVlVL7gM+CQtmch7Jim7vjaxFfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798351441;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=yuva9uLe4RZCToYMtnz8sH/+8gjjY31/V4x00YHqyZA=;
	b=RUgOLdC00sW+YxdDVdWADP2mx+a5VOEOtwySJv23EZEostRvKJXFQOqVvlIG9QtMhN+G
	 uu2oxih2t8lAUwycgk4ExZYKWvIbMoxPJnDSMRZba4Q+K4nSU9dMuDt9y4JTb8WBeK1Dy
	 aEtEEZ0H/mrqofywEsuDxvIRTU0WBYCYkjV+xuE1EeiHKDSOzfl1YHKU3H8H2dhx2HYA0
	 NGfeTHpB5Cmkz76fXnKZgn7nidX+kJtkx95xTTh9nvhPCtPhd4i9IrJRGZfq7QrqLzQpa
	 ui1AOYCORyMlCeYxhNNm2exjQkm5WZp4DFRv80VAT1yrm9ETkR2WLDm0NqEuZNE2kDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or92cB4a;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2D4D606A31A
	for <linux-trace-kernel@vger.kernel.org>; Sun, 27 Dec 2026 06:04:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Or92cB4a
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2BECA1F000D9;
	Sun, 27 Dec 2026 06:04:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798351441;
	bh=yuva9uLe4RZCToYMtnz8sH/+8gjjY31/V4x00YHqyZA=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=Or92cB4aJxW2NGJvzbYEblr7A4X41UihsolNKRP4EAomgRFSJ9cvTVR3ZxprP49Zf
	 S2DtLe14cI62834JYIvsAZWWbzWUU6dUfS9lvm9+CQ4O95R75WloZ/yLKOrN81IbAO
	 RqyrG2yIQ0Ph0LcEWHQQUK0FuiKFLbif5X9bo0+YU7HG9mp5pnWNAogNNsFKbF457b
	 PloOF6nkUEoRVOkHzpZSbGD4I0OpX5Ornsg/j2twr236LaHVL6pfDPPoZPo6tvB1Vu
	 OJdroPCLRKXPYaoiLmIxnLk5aWo6RmjsK+boulKv5etqvtOgUhrqdb3I2AUDbUTkZ+
	 OK2UPKFHfX9oA==
Message-ID: <sashiko-outbox-289430@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v6 3/3] rtla/tests: Test cleanup on SIGINT and SIGTERM
Reply-To: sashiko-reviews@lists.linux.dev
To: "Chaosheng Qu" <chaosheng.qu.linux@gmail.com>, linux-trace-kernel@vger.kernel.org
In-Reply-To: <5c69ed9c8a74a9af65335b9a3589f3f0d7986f6a.1798350957.git.chaosheng.qu.linux@gmail.com>
References: <cover.1798350957.git.chaosheng.qu.linux@gmail.com>
 <5c69ed9c8a74a9af65335b9a3589f3f0d7986f6a.1798350957.git.chaosheng.qu.linux@gmail.com>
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
Date: Sun, 27 Dec 2026 06:04:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] rtla/tests: commit message contradicts set_timeout_signal() use
  for SIGTERM
--

commit 0503e9f500a33f08c0d48fba962606a4561d6ce0
Author: Chaosheng Qu <chaosheng.qu.linux@gmail.com>

rtla/tests: Test cleanup on SIGINT and SIGTERM

This commit adds a set_timeout_signal() helper to
tools/tracing/rtla/tests/engine.sh and adds SIGTERM and SIGINT cleanup tests
to the osnoise and timerlat test suites.

> timeout sends SIGTERM by default, which rtla now handles through its
> cleanup path.  Add tests to osnoise and timerlat that run the top tool
> without a duration and let a 10 second timeout stop it: the SIGTERM case
> uses timeout's default signal, the SIGINT case uses a new
> set_timeout_signal() helper.

[Severity: Low]
Is this description accurate for the SIGTERM test case?

Both osnoise.t and timerlat.t invoke set_timeout_signal 10s TERM for the
SIGTERM test, which passes an explicit -s TERM along with --preserve-status
rather than using set_timeout() or timeout's default signal.  The commit
message should note that both the SIGTERM and SIGINT cases use
set_timeout_signal().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1798350957.gi=
t.chaosheng.qu.linux@gmail.com?part=3D3
