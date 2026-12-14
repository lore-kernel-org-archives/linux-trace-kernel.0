Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797280871;
	b=GX2YmSA3fVh1lljXz1uAMYmyg8Y+AMP3haQU7yIokIvlP4vYSaJSLLXqDPoVMpTu0o1B
	 dBlWeelywH3285jYWsHz4TKQg5hrXSLFM2w6BFCIojLm5dt3IemU24Cv+LGnmHfLPJ8/l
	 yY8ukhoXtE9VvQOtbQOx88DG+V9ecsnGdDtgmX6ZtGCAoQYCRfhHstL5o/8fOusZoG6Sl
	 5Tk908K7wBJBrhVaqThpTRKuNcRIDTPrvFz8OvlnCWfjG8hbXX2rCzx6P7pLRaTvowXQN
	 zcOX6xycXPhNGnh6aQnuDnTCrY524lNJlInBZJExt2eAlffxGxJEtQOwjPSRUBkny7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797280871;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=vCSBlbqQJvOZnWtYDH9NJSveUNJGAL4BZqKP07GePes=;
	b=BnG5Mfpw4/VgH/qp59pPEH7/8oKH4QztTHdYgaENqVFRb/vWrAPPqHsT5HVGXlHDuPXr
	 Ppx+rV65cjzqDzH8yEJXbcJg2moiUwiY0cuPfsjLACdq/KIVVOn88S04IedAf1D+0rbgM
	 K/9t+1wAiECZAW7q5QH/lFlJaprdjCh9VAPlQlkMMSxSo69F9jL/i7xSuU0oj6uSjIWkH
	 tGVzBCxw8whPqMWnIqQvfWTCDJ3JfVdhoXSW1Bh1dXddTfWZKQzuDKOfDPcoOroL62+Yo
	 +kpkvZItSceUmgtFBZ2dFC6bK5hCna2N1XiscI9WhJNSLhivAeEwHCZ+texJ/wXT+kA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jw8Rmuk5;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DCE7606A31D;
	Mon, 14 Dec 2026 20:41:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DCE7606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Jw8Rmuk5
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id D97B8402A2;
	Mon, 14 Dec 2026 20:41:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 139BF20025;
	Mon, 14 Dec 2026 20:41:00 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:41:00 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: <petegeeg@gmail.com>
Cc: "Masami Hiramatsu" <mhiramat@kernel.org>, "Mathieu Desnoyers"
 <mathieu.desnoyers@efficios.com>, <linux-trace-kernel@vger.kernel.org>,
 <linux-kernel@vger.kernel.org>, <stable@vger.kernel.org>, "Tom Zanussi"
 <zanussi@kernel.org>
Subject: Re: [PATCH] tracing: Compare field offset in compatible_field()
Message-ID: <20261214154100.4a64f7a4@gandalf.local.home>
In-Reply-To: <20261214195650.0b088a095af8734c@gmail.com>
References: <20261214154811.0b25605f2f163195@gmail.com>
	<20261214144818.0b75886c@gandalf.local.home>
	<20261214195650.0b088a095af8734c@gmail.com>
X-Mailer: Claws Mail 3.20.0git84 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
X-Stat-Signature: ym4ywiue7qoik3j899jb6h6jbu5f4fgt
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 139BF20025
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+c0eQfUwm5EJPUiUtZjRNj+u/9D1xFhAQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=vCSBlbqQJvOZnWtYDH9NJSveUNJGAL4BZqKP07GePes=; b=Jw8Rmuk5OlCdjnjpHOT6xg0ZFOB4/aFUHq/dcFZrOHrOH0mp/4UQD8c1hF5/AcBJa2VikeGsnLBktjSXmHaK/7YRdntXKu6OhpNidERc3MpSz2btpr3IffwBU6X/qHVc0xKGCj30NBDn7gmzq9Arze6SDGD+TAHN91hORsqncig=
X-HE-Tag: 1797280860-639551
X-HE-Meta: U2FsdGVkX1+ikvvKof5haqzpznRO7Nz7ewN79W8GEnaPOIO3fW/tzx1+dPUUSR14kD3OJege5/lImnneHWINJG0za/ibQbzq0+2tFY5GI/4cUVIM3iAwbOBFkBWCdfez54ZQsh8dvxYx8gmaAi6YMHwTMlnbISWxPpMSPVknx2ZUep7Ya5zprXS60skaIYRs6880yq+NxUmDSDFdBytWdLTXKRZY4sUoA0sBuSrJMm9RYsaMFmYtJsQB+u1UUfk7++AuYcMtA6LpoNdPDnw0ZeWiQ//ggPOJC7BawbvZbrDz1XK551JBuyrxV7lTFWP9WaK13SDKUQkh6r+rqvsJ59pl8QducHoP

On Mon, 14 Dec 2026 14:56:50 -0500
<petegeeg@gmail.com> wrote:

> Yes, good point. I found this through AI-assisted review, not by using
> named triggers myself. I'm happy to drop this patch, or to send one
> deprecating named triggers if you'd prefer that route.

Yeah just drop it. There's several things in the synthetic event and
histogram code I want to deprecate as I don't know of any use cases. I have
to see the best way to do so.

Thanks,

-- Steve
