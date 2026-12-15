Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797343556;
	b=BCYN+zyymXSY4vqkwH36V6qWgEVchXsbPOPUuaO46vQk/UcwTJyWwsg2Q77por4YiagJ
	 q9BPZyUu1CATxIfBo+dWaUVcwpHlvNQyaDUCRJbVYj5D1kHGozGX3bTqRZjEp3we2q1C6
	 +YIGJ8sMue06ntFu8etk+Q5A/GAQZ/XY56CV9KARXzd3mKoD3vNfupLt4avhV1B2a3r7d
	 M3B0DEpS6xYEc8Npi3avSmQCMgGccHk7VRZaJk6gnM2+imDT4YQLeHDJTPsfPnlPREY1j
	 IWc2GYJUV+M8aWPZy6Y8kcIxSwgrMd/Usiu0CjXgQ6D2fWjifAnuZnWVMrENCF8QBVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797343556;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=f65cBwDiYmpeah79zBlHTOXApWGIaLER8ywKcWPBGZo=;
	b=gwDjZ3FdwEeJW6AU92xcT+YeLEif5hzBrhWzosjNgP8ApsgNKlI4Pl2RmKAyAGA2hMNb
	 p6qQYL58Imatjo3O7IKtrx76Dms4b8I5zH2zJuwRqgU+lU5dnp9sUKfW1SuqH5G853flT
	 PKl9mXvWFuAKtSB5iacegeu80Or82ikTPnMRBs4v6z5uABqWzZxc+nW5Cqt3AAiFGtb+5
	 oz4Ekh9ZLLbPPiAD8x4X7mtKcMoDoKByTHjCQ3gDWJ3am7MCmbcIqKfZJn2+ayBHyggC3
	 jx6/0GpMPumFJuQMR13V7aC/jqJxSDqfuGM+qa9aUwnlTQJTTLhWVmW9iEWdqGNs9Pw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=x1MrKMh7;
	arc=none smtp.remote-ip=216.40.44.13
Received: from relay.hostedemail.com (smtprelay0013.hostedemail.com [216.40.44.13])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D32F606A31D;
	Tue, 15 Dec 2026 14:05:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D32F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=x1MrKMh7
Received: from omf19.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay05.hostedemail.com (Postfix) with ESMTP id 8BCBE4071B;
	Tue, 15 Dec 2026 14:05:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf19.hostedemail.com (Postfix) with ESMTPA id 915DB20027;
	Tue, 15 Dec 2026 14:05:49 +0000 (UTC)
Date: Tue, 15 Dec 2026 09:05:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Gabriele Monaco <gmonaco@redhat.com>
Cc: Tomas Glozar <tglozar@redhat.com>, Chaosheng Qu
 <chaosheng.qu.linux@gmail.com>, Daniel Wagner <wagi@monom.org>,
 linux-kernel@vger.kernel.org, linux-trace-kernel@vger.kernel.org
Subject: Re: [GIT PULL] RTLA changes for 7.5
Message-ID: <20261215090548.23cdb515@gandalf.local.home>
In-Reply-To: <a3f42828ddcedc53161ff1bd62b0ffdd83f6bd58.camel@redhat.com>
References: <20261211125813.1140637-1-tglozar@redhat.com>
	<20261211102346.6101d5ae@gandalf.local.home>
	<CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
	<a3f42828ddcedc53161ff1bd62b0ffdd83f6bd58.camel@redhat.com>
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
X-Rspamd-Server: rspamout04
X-Rspamd-Queue-Id: 915DB20027
X-Stat-Signature: prja73ddww77hy6koiggso5o8r41rbst
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18wBE/uBFjuwYruhuBqQFfXdhm+M92ZhlA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=f65cBwDiYmpeah79zBlHTOXApWGIaLER8ywKcWPBGZo=; b=x1MrKMh7WNwxnpyLvjN8KFejp7GMr0ti5lmT75Htf7k5gEe4Z11z20XwWS+t4uz75dtweUmZZlSAUK8BOMN0oz1HypIKLbsVb514/3SIXfM2KmJQtnVnFFhoPMSyKU05NBVKPufwwzF5qbyLagE6gipxXlIZCs3/azXplxOEcIo=
X-HE-Tag: 1797343549-834526
X-HE-Meta: U2FsdGVkX19NgjYcezgEn3zarfxPqARzvdp2ItGNUcbURpGR7bProRH+lmqx9PB70dK8V7n1F9rNDLqLx60RdLxsLWTwOLHWKfZVB/cuyJUIuAW9NZF/m0UY3Tjsc9PGSoneh8Eww1P9Eb5TJERgLGD28PCNAsNZJ5/3D4WexsW4X0H0yolVAhuxmenTq1t0yruswOVuqQGSIL33Klm5uiGRqMVaOYCSjWMq9VJPTW1CArumUBHlbWwvA5ZCehdB2sxvy6uHDxE6tbUtn5eHLbaCFqt6S3+UzmIIF6AqpMFEwFnr1k+jMIgQ3tK9axuji7UGGLhaH4dS9LaJBhG6UqowKxF4NgMT

On Tue, 15 Dec 2026 10:11:44 +0100
Gabriele Monaco <gmonaco@redhat.com> wrote:

> That's because libcheck isn't using pkg-config and assumes -lcheck, which is the
> case for fedora but not for ubuntu:
> 
> [fedora] # pkg-config --libs --cflags check
> -lcheck
> 
> [ubuntu] # pkg-config --libs --cflags check
> -pthread -lcheck_pic -lrt -lm -lsubunit
> 
> The following should fix:

Awesome. I applied your changes and the test now continues.

Can you send this as a real patch?

Thanks,

-- Steve
