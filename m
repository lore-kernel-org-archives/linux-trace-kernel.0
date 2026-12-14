Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797279685;
	b=JKQL1K1UOmBDyoG/j6R3z+HA0Ch43tMpg04CFGNnuDlN6gck1OCKCvJzCEVpRyFL22ug
	 9E+qExrWqCB+X10Eq9CHYgsNHzBwZbYinbEUMQqdylhnWAa3NWurlkznk5c0XYav5yR2V
	 8FA5c5scq6bn9NWFGMx4Pg70t1yc1mkGAaxOqsSBzRO9O9/Iut5A/7vAjz9lvqf1dBtip
	 ntGpc4DzpEpWo2LSMxzrLAB19nlEb2ttsrNJZZ5OQ6U6zAlTxg0QkUwR7h/q28USoWI37
	 tN0QQRsa0ngUZpkxWyz5EmYRoCR+4roUOqYcCJ4ZqeTK/HtvyXWLRghkHqYJh2CR3vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797279685;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=t/C3/mOVt1tOVaZkJ4YD+7tWk5LbaEC6lCy6DuEXMpI=;
	b=Vy4aNgQ2pqKfvai09uF+9kwRf7NtRcOGQX4s1jqyu7/xgIPlGFaqOo0fWbMzC8p136Ec
	 GeHRdJV9i3JY1wChroh7TxQtinPjzUNpnkzVY3UXsNz5S4i3PZ8m6sdY/CXL2DUXiRBas
	 HbhP8vTgYMeblNyjbPgp5iAm6W7GeqYW0rzHzXXgWSiwn3CUoNhQCPRlmjeX0iIf0SFRR
	 wjD4/O4rdVq0Z++903xx+drz+bRTrEvs/PObu1PG8be0Ma2Ifn5iE91Sma2kqcTYc5R0w
	 sAbU/QVScaA8eesxoPk7bYOP+FDqheCdbVW3WIyv7guzPxfC65a4ORmHFqhVtywFpnA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=MZet3uS0;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76ECC606A31D;
	Mon, 14 Dec 2026 20:21:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76ECC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=MZet3uS0
Received: from omf17.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id E869780539;
	Mon, 14 Dec 2026 20:21:22 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf17.hostedemail.com (Postfix) with ESMTPA id 40A0617;
	Mon, 14 Dec 2026 20:21:21 +0000 (UTC)
Date: Mon, 14 Dec 2026 15:21:19 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Tomas Glozar <tglozar@redhat.com>
Cc: Chaosheng Qu <chaosheng.qu.linux@gmail.com>, Daniel Wagner
 <wagi@monom.org>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [GIT PULL] RTLA changes for 7.5
Message-ID: <20261214152119.356cc34f@gandalf.local.home>
In-Reply-To: <CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
References: <20261211125813.1140637-1-tglozar@redhat.com>
	<20261211102346.6101d5ae@gandalf.local.home>
	<CAP4=nvR34u8==JgL57SpHMXOdNgLYh7wxFTxK8reCWZCqtOT+w@mail.gmail.com>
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
X-Rspamd-Server: rspamout06
X-Rspamd-Queue-Id: 40A0617
X-Stat-Signature: j7tw1t4i7ud9szqgj4dmmpmfzororqmh
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/AOWMWGZbwx2BtlvjXETisK/VXrJgSdik=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=t/C3/mOVt1tOVaZkJ4YD+7tWk5LbaEC6lCy6DuEXMpI=; b=MZet3uS0x55yldM7wQZNOUA11NxSjdlqTrCDMi9U+7d2n7fpacC/92AsdGV7O1uOFFzt39eWxBOpruyEjjP+4T6I09+xd6TkLERV7nlCXMkQu9vH2WpHQfnnze3oF5VxAcTewAoXDxeeLjglXRL0DBs5CqVOmVJJ6RJ0kjvF66g=
X-HE-Tag: 1797279681-885616
X-HE-Meta: U2FsdGVkX18fLnrSvFhbZwLIn/yYtTwsT5a3Wz4wrcfP130OMi1pBa5pG8uAVzbPnkmsn8UvpyL3OolPNans2N04varrPCR3k6pg25Sf3AfGPPOCsraolqZHp+zv8vuMcwSWFc1tTPeGgOK7zpt0LsMs2c1e+PeOJDlJbm/8/ab0+eygWI5ENDumSTRt6dzzftiHIr3jBzNWfATsE5htgT+bCd/IA8cuDHstuS2wgWBvExju94lcJzKbQkgJP0EqcqmnocczTgY4bUxR8tb/UH37/81r44mUGlGTSypHFZN5+zhW7jBnPAcYFXLjmLjlOQXz1lU169es2mIdrv7+rc+FKmVFdhlF

On Mon, 14 Dec 2026 15:36:33 +0100
Tomas Glozar <tglozar@redhat.com> wrote:

> In a Ubuntu 26.04 container, I get the following:
> 
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check.o):
> in function `tcase_create':
> (.text+0x1c6): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x1d9): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd:
> /usr/lib/gcc/x86_64-linux-gnu/15/../../../x86_64-linux-gnu/libcheck.a(check.o):
> in function `tcase_set_timeout':
> (.text+0x6ba): undefined reference to `floor'
> /usr/bin/x86_64-linux-gnu-ld.bfd: (.text+0x6cd): undefined reference to `floor'
> collect2: error: ld returned 1 exit status
> 
> libm seems to be missing during linking, somehow, on Ubuntu only; on
> Fedora, this is not an issue for some reason, for example, the rtla-ci
> script builds unit tests without issue on both Fedora and CentOS
> Stream containers [3].
> 


Yeah, but it should build and run on both ubuntu and debian. Can you look
into a fix?

Thanks,

-- Steve
