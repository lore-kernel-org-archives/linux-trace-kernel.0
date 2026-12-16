Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797435370;
	b=JKowchghnOFFe02rBZSxU6qVK+uAyIzLzSYL3FMBo2jxs8/sjYBJi2AoQ+wCtxmPPD1L
	 vtOJZyctCCkR4hY0ENqiquQOmGj1MxwqtkC/WgfWft4H4uETnLFhKmHa94c7mGDz9pW85
	 UyejIMhhwh93cRL2bm93AnDz1U6vF7YdKfkpoBPjR9cVq6qBQY0cJEGiq/A2HrL0MLza3
	 iLSg9iXEQsu2wYwu4foGxSjrdv2gJ5ismDwsmVQYMXuPZ2nWyFmbCiSl8vsfzfNUXMsji
	 +NbT/hr0W0918En/XQC+rR18c6GVPol1sItUTnCQyAgrTkjRbitKWLfL7HxWdwjq0gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797435370;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=XanKW9VQqggO3E2/MT24yAHZ4sZlvmWyE7Ghh+cwjHE=;
	b=CYPuDXOwh5G1YsBfjJrLzYSjUOa8fWS6E/xTCACzfDi6kFKeQY3PXtXdWVCG0DyZkGyV
	 kBbTl24Lnx8FwXJ0NIn7vY2k30B4UDDAssSNYfPFtx/fkW1RjWNPqWIQIn9q6WknT94uA
	 SMVGO9RtEHeNtT5rn7N9j5umfNZL55hrxaSAv+h2yuF707NGDVt44viItpQ1OS8g7DsFX
	 dRncQgZeVE9jTxXNtVbAzNteEuhX9jAoXpsmkmYGPrlzkrP0/EunkHLGunKaTcGQDCGO9
	 u3wB51LCzn8d3EtMCcaUlJSzIS5oHP+C75DqpQvlEoMss0ffJChPo9vxawMLsvdrIqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zcHwfYLF;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64AE7606A321;
	Wed, 16 Dec 2026 15:36:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64AE7606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=zcHwfYLF
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id 0FB771C43F3;
	Wed, 16 Dec 2026 15:36:00 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id CFFE433;
	Wed, 16 Dec 2026 15:35:55 +0000 (UTC)
Date: Wed, 16 Dec 2026 10:35:49 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: David Laight <david.laight.linux@gmail.com>
Cc: Lawrence Lin via B4 Relay <devnull+deduce.gmail.com@kernel.org>,
 deduce@gmail.com, Masami Hiramatsu <mhiramat@kernel.org>, Mark Rutland
 <mark.rutland@arm.com>, Mathieu Desnoyers <mathieu.desnoyers@efficios.com>,
 Petr Pavlu <petr.pavlu@suse.com>, Nathan Chancellor <nathan@kernel.org>,
 Nicolas Schier <nsc@kernel.org>, Luis Chamberlain <mcgrof@kernel.org>,
 Daniel Gomez <da.gomez@kernel.org>, Sami Tolvanen
 <samitolvanen@google.com>, Aaron Tomlin <atomlin@atomlin.com>, Stanislaw
 Gruszka <stf_xl@wp.pl>, Krzysztof =?UTF-8?B?V2lsY3p5xYRza2k=?=
 <kwilczynski@kernel.org>, Yaxiong Tian <tianyaxiong@kylinos.cn>, Tiezhu
 Yang <yangtiezhu@loongson.cn>, Mitch Hen Chez <mitch9654@gmail.com>,
 linux-modules@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, linux-kbuild@vger.kernel.org
Subject: Re: [PATCH RFC 0/2] ftrace: Drop weak function entries of modules
 at build time
Message-ID: <20261216103549.2be70931@gandalf.local.home>
In-Reply-To: <20261216153142.043ad2ff@pumpkin>
References: <20261212-ftrace-mod-weak-buildtime-v1-0-65531f7459df@gmail.com>
	<20261215155952.40471032@gandalf.local.home>
	<20261215222547.2715a8a8@pumpkin>
	<20261216092130.58e4b857@gandalf.local.home>
	<20261216153142.043ad2ff@pumpkin>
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
X-Rspamd-Queue-Id: CFFE433
X-Stat-Signature: ukidmfj4ynyrsggijsp3wx3uux8wtf6x
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18/tBmllfw39mgbAfS3Ysov8lt0JXYQ9FQ=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=XanKW9VQqggO3E2/MT24yAHZ4sZlvmWyE7Ghh+cwjHE=; b=zcHwfYLF8Kx0TKQaA3HhI+aszTGukmWkFPFzsBkvT0kmtz1nM7rIWL4Rm1m7oy/NYALWpdHru6hxDvHs5TiyB1k8lvE6sDECdQVsFu1WX1CBMde0kW2FbkGsA7Zwh1PvX/T1PcxIwsg2klZjdX6CCn+lEVFD2SV3+vaMhRIbV68=
X-HE-Tag: 1797435355-274438
X-HE-Meta: U2FsdGVkX18103i6QU4tCX7m+WXEFhTiOF/TQ7/zGeEft733KLNpbMxMvYOnLNNkzFveAiPB6OZ7C+ccv6La62w8oVh8Q0sc30iOSRKduthxjHChUeUSNCd87xa80Xcu6aH+0xN0CZhWp4Qx1EQ/6DAQFHjbH3tNGA/IlbrwY90cf6VF+ZRrXhmVSXWE+f8+wPjt7h6Nri4lMQ79E7tMQCVyWImLg48fD6ElcJzu2pjhY32wioMo5HkSvT9qJtoqwr9lWrceZV3WzKUIiTEs/Ynn9if2aqq8Bt+uQuhUP1IYvwKEAi7q830lOeC86rXAEZoKCxAWANxV0EsQ9mISJ6IefgSyDDnvA+O0BLn54phc7A84UhNJjomR1HKSou1aSngLQFw70XKAnnrV9AALIw==

On Wed, 16 Dec 2026 15:31:42 +0000
David Laight <david.laight.linux@gmail.com> wrote:

> On Wed, 16 Dec 2026 09:21:30 -0500
> Steven Rostedt <rostedt@goodmis.org> wrote:
> 
> > On Tue, 15 Dec 2026 22:25:47 +0000
> > David Laight <david.laight.linux@gmail.com> wrote:
> >   
> > > Is it worth putting that code into the module loader?
> > > It processes the symbol table, elf sections and relocation information
> > > while the module code is still writeable.
> > > It could probably use the relocation info from the mcount section to
> > > directly patch out the calls as well as determining which symbols
> > > (if any) they apply to.    
> > 
> > You mean on the user space side of the module loader?  
> 
> I've not looked at which bits do what.
> But I thought most of it was in kernel since 2.6?
> 

Do we really want to add ftrace specific code into the module loader?

If all it takes is marking the weak functions at compile time and checking
them at boot up (since there's very few of them) then just let ftrace
infrastructure handle it.

-- Steve
