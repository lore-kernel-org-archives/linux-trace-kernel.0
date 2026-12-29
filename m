Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798551752;
	b=jA+cRrRJWl9oIv/lVY+W1iQLzbGwS372BfayCGdWt/+Ft6aL6OxtXOLpvOEa8PQC0JJP
	 tYO99N2/kx3TSr9bK8G4KSMpmuvcLIIwCXtMc9siKK3n0IKPpeAPH9Lzu8p9fRpr9sMc1
	 vpzZpokVDEmu+XmSxiHocxCeJLI4y2KQSaukBRG3wX+dGR+Y34YkErMJURN99XOndZ5Q6
	 Nmg8LJtbhrYnFezH60EudW3OF5zPZa/CkS641vODsdIKkJfnInGPOnIHQMOK5COy/I08t
	 jVR2x8v2+rh3rFJRwCxZ1rHKCLesTu2SEyOPUVpaBz5wMaVzi36LzgYWLjH/7qNQUkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798551752;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=t+vTQDcfBIhhO2IItna/xvKKxbcyNUq+bPCyFF74miQ=;
	b=nufXytqsUTji+vZqYV4CnQBc3WqsaRq1rlJbE3XNF+rFTVF9LpnFovh5qnwnV+kpQzu0
	 Mchn3i/ZGszFWFz47ECMTQqPCn5RQZUwl39lP2MDZWQfVhp0FYZecuEm874FaeVhnrOel
	 D/+4iZ/ZYel4FPwYxMNtsAsfoD1ngzVs7ZgyHLIb4bDw0Yb6xObfVDJs4n/ZV2fYNRZjM
	 QCuZ0g0f4emMXw7MfYLPjgCS4Bekt/5z3sw/d6QWDFdboHFLFtkzShLUs13Ij4jM7IIkn
	 of/VSPGddazxHF+m0r0ujR2wBgXZ4IxPzSl10W8bTdy2N/hIX1+u9NX9ma5oyWWuaUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=protonmail.com;
	spf=pass smtp.mailfrom=protonmail.com;
	dkim=pass header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pEdnMGn8;
	arc=none smtp.remote-ip=185.70.43.19
Received: from mail-4319.protonmail.ch (mail-4319.protonmail.ch [185.70.43.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CEC1606A335
	for <linux-trace-kernel@vger.kernel.org>; Tue, 29 Dec 2026 13:42:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CEC1606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=protonmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=protonmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=protonmail.com header.i=@protonmail.com header.a=rsa-sha256 header.s=protonmail3 header.b=pEdnMGn8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
	s=protonmail3; t=1798551749; x=1798810949;
	bh=t+vTQDcfBIhhO2IItna/xvKKxbcyNUq+bPCyFF74miQ=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=pEdnMGn8ZcsOszijK/KLEqu0eN8trAW9zIYPrPrZgoHNIh2DwFe2OtQcO8Ow2CoGa
	 Cl3XHj4tPY+JB2qumqcdjc8BTgXsmBfTzPw1JPfakGK+xGzZCRADgJh78qxdJDSjYk
	 l1x3cFzxp3fa1OFouz3umUwtOWtD0SNiqS6Qgmt9IIeF+c+DqiY0FDskpdKNRMcRoT
	 DHcikkzV988eBQ+6QxtnFrng6ZRl0ytIZxoXwlLx/nx5k+BgBUbZBlm/t1PvZj0NOO
	 nBHykOJYYkTwpH03ecZigkjg9kmxdmpxfItIn97SJu5ApBcZvQq61zz/uJJaUT/F2k
	 IRQ8WlI2YHHOg==
Date: Tue, 29 Dec 2026 13:42:26 +0000
To: sashiko-reviews@lists.linux.dev
From: pikammmmm <pikammmmm@protonmail.com>
Cc: pikammmmm <email@pikammmmm.xyz>, linux-trace-kernel@vger.kernel.org, "rostedt@goodmis.org" <rostedt@goodmis.org>, "tglozar@redhat.com" <tglozar@redhat.com>
Subject: Re: [PATCH] rtla: Fix hang on broken CPU lists
Message-ID: <wASbmQHsD1sr2PV43cdEVk7dG5GYjaPI-Ij5fwe24npasYlCOQmjEmUftAgo31nX-zutLuSzcObCgJ65k_wIvzaABIN2GFGZuf90qhYtl40=@protonmail.com>
In-Reply-To: <sashiko-outbox-291578@kernel.org>
References: <20261229-rtla-cpu-list-v1-1-a2e02fefbb5c@pikammmmm.xyz> <sashiko-outbox-291578@kernel.org>
Feedback-ID: 230599204:user:proton
X-Pm-Message-ID: ec69faf459987e1e5e64927a5cf0a35f8cffeb90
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
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 29, 2026, sashiko-bot wrote:
> Should *p be cast to unsigned char before passing it to isdigit()?

The existing isdigit() calls in rtla do the same. I tested non-ASCII
characters and got the normal "not a valid cpu set" error even though
they are stored as negative values.

I can add the cast in a v2 if the maintainers want it.

pikammmmm
