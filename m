Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797348505;
	b=S9Zgb8dO86fwwdVTdE4iYnFrRIHlOR2KSXpjoo8VcHDL+35yI9BNTNfmSCD/LHkwSFeC
	 Hz8P/8M9Svapj3SZPn75mroANeNRhF2FHglIkkkqV9GEFmq9kfknZrFzqymYrL5sYCqGm
	 JsgpzL4kMGgTmpUIJ/T8rxgK7ShUKP7WKn3gPy262NTVoc9yYJ72FxeLM912wdo+C3gbB
	 MJ/gdWdd8KBeVo1Ml/ds4P00JmjqjN+s9ErNyFeB7Q+NjTTcRuYVISQ7h7pQFcVJsF/8V
	 GYZhYxUzgD9czmQ3r4w5nYMekB0yBSdYWwlSuVUI+BuHwdQFkImYemxhsSRviEnpeUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797348505;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=3yiT1U2UOP641fIgymuLZvwHiunl63Vc5qqNyR9ljzc=;
	b=16Ivj0AoivWMz5C53K4/tZOgNPXM4K3qcWgA0ii8b4VXe65qneR3htbzzWc4N7sZMRT/
	 E2HirIj97VMBtVf3ahgO//4ofEyo002xHPH3lOckmhCigZhcs8oCii58w11+tt8Xw4w43
	 Y7MizLZ62U3bjObuAtygFRJj/pkfXLZIm0YQkg5hZIT10bjJFyVO7O+z6ktakxfurkLPe
	 WgbhnfzjYcS3uKO7JbhM7S+xBG6Iq2+I5b669K3mszglXxG6O+DAOPp+JHI5kmMVrJBgT
	 rFkGc3JVQ6GVl7tP3Ya0Bp0Ht7RR6X8fBxz5hC/M6hbbzRTeFTlnbZfAX8RoqR3fwbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=rsjrpnyu;
	arc=none smtp.remote-ip=216.40.44.14
Received: from relay.hostedemail.com (smtprelay0014.hostedemail.com [216.40.44.14])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF619606A329
	for <linux-trace-kernel@vger.kernel.org>; Tue, 15 Dec 2026 15:28:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF619606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=rsjrpnyu
Received: from omf05.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay08.hostedemail.com (Postfix) with ESMTP id 4ECFB140984;
	Tue, 15 Dec 2026 15:28:23 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf05.hostedemail.com (Postfix) with ESMTPA id 96E1720015;
	Tue, 15 Dec 2026 15:28:21 +0000 (UTC)
Date: Tue, 15 Dec 2026 10:28:20 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Chaosheng Qu"
 <quchaosheng000406@163.com>, linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] tracing: show tracepoint_string() strings from modules
 in printk_formats
Message-ID: <20261215102820.6476ca2a@gandalf.local.home>
In-Reply-To: <sashiko-outbox-270805@kernel.org>
References: <1797343937.113119.213280381830014@163.com>
	<sashiko-outbox-270805@kernel.org>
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
X-Rspamd-Server: rspamout05
X-Rspamd-Queue-Id: 96E1720015
X-Stat-Signature: afxp4g44a3kn8ir57ch7cwzxpz4fwehu
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX188at2ksZ94qx+khkxnC8JWEtY81dwqzFQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=3yiT1U2UOP641fIgymuLZvwHiunl63Vc5qqNyR9ljzc=; b=rsjrpnyu+AANVKCKGt+k5p89eYeKnkgVimfCTshCNh7J53LEsVV2CBJkZ8PxVBFJm8fumJM5oWBfVpg4wZ0/2qMyn62rvbVtznUo3ZTy0EHcyaWi9TRv9H6BP7uWDm2vq7O+gz+a79vQvnZ71n0OFXIwS50enEw2gkTlps7c7s0=
X-HE-Tag: 1797348501-320538
X-HE-Meta: U2FsdGVkX1/yUw/CMNHFpvbXNGk9HDAJKLukKuh0/U5FzNSG6EKew8uxkIERbwbvHVtpjkulWkvq5Lr8072ItP3+0KiIakyAWiGVCKEUQn3S43zcY/elrkFv4BB0zMq2OP5mXUOkl3kXzTrMj2NsDmv3TIdXoEppdc//cux6D7gWOv/5oKwgZyqtIMkpN86aOJsA+N9kNeea51keCBuXu4DIrjP3qrlC5tDoTekT+wPqwl0Z8a0ia2FTtR1E034OSSLXbwRQVKXr+VoJN9WqfdzFTjWCVDPveZYLArnYrB7P/mvLg2AgWOxwve0PbF1o1H2jfHXBngRZdZVjC57yeqQ1NKQcMjVF

On Tue, 15 Dec 2026 14:26:46 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> This looks like a bug fix for missing module __tracepoint_str support.
> Should this include:
> 
>   Fixes: 102c9323c35a ("tracing: Add __tracepoint_string() to export string pointers")
> 
> and optionally:
> 
>   Fixes: 9a6944fee68e ("tracing: Add a verifier to check string pointers for trace events")

It's not a bug fix, it's an enhancement.

-- Steve
