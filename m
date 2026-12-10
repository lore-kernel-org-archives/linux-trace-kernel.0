Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865267;
	b=ThXA2xDGVJOVMs/Zqxul7TaIba65NM5PQ/DX0c7EPUTvERqoU/oSe1BsMMcDJYubko+j
	 rt+QEV3nnYeM6uINhDCprjaDfYrmFeCb2i21D2AL2nFqU5QbpUn23LJ9lYfsTOYby3gx7
	 X4B/XJWJPi5vMfwNINg2wxKGgDIgwNkpnpm8iH3e5SHMCMdK/yjx3Lk7fDtBw/v9jFbCF
	 rA/QegC6OlkcKpNq9xWe44IBt6+DME45ZqHC+EoSlnFnZxGjjwQ93yt7XPRW6JchdhoFP
	 qTRvdhQ8uQ+PhhzH98B4HhvcKJgOkxxaTaZk1AV5RL5Ia1f7GHoB2wFGsqPCaJKifYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865267;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=avdzv71Ujg9qrh9edxEUkzL7G7VaBnTygIPCnU/ou2I=;
	b=gu6XlHBWUJn8PIVLa298TD1keita8/W5y0BAM3sYoy9KaAiHQePylqKU8d7bbcQKSTT/
	 EdVycnnuIF4xGQSsj7ZbVCzuuC4UssoV/Pa57rsJXO935kb4ug1Q3xdoH52glfWyNjtcc
	 YgqN6KdDxscvzKoNA8JfHfVkUW6wp2QwdQHyOycF9Kk5Z/sKYbQ+yaRPqa/fCetw5eBno
	 KwaBWWame9RYEVWSyvdIHkHsYhgIlFCexuoA8suuozy8YB6nP9FScAgRppjjhVIpMC3rx
	 eX23wPxI9DwBaWQPMMHhMttE/wMrP/ubD92qSWQRCEqwWhr7on/XgTpUAgXq2xPu1lQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=l8EClCQU;
	arc=none smtp.remote-ip=216.40.44.17
Received: from relay.hostedemail.com (smtprelay0017.hostedemail.com [216.40.44.17])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 081B5606A329;
	Thu, 10 Dec 2026 01:14:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 081B5606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=l8EClCQU
Received: from omf03.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay06.hostedemail.com (Postfix) with ESMTP id BFEB2A81A2;
	Thu, 10 Dec 2026 01:14:18 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf03.hostedemail.com (Postfix) with ESMTPA id E0DDC6000A;
	Thu, 10 Dec 2026 01:14:16 +0000 (UTC)
Date: Wed, 9 Dec 2026 20:14:15 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Mathieu Desnoyers <mathieu.desnoyers@efficios.com>, Antoine Tenart
 <atenart@kernel.org>, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v2] tracing/probes: Guard kprobe and fprobe dispatchers
 with tracepoint_srcu
Message-ID: <20261209201353.4ad17d2d@robin>
In-Reply-To: <undine-1796862658715462113-d5ba0c2ab76b1139@undined.local>
References: <20261204161150.21170-1-mhiramat@kernel.org>
	<undine-1796462574527977604-0da2a90da49a73cd@undined.local>
	<20261209143108.6bb9688c@gandalf.local.home>
	<undine-1796862658715462113-d5ba0c2ab76b1139@undined.local>
X-Mailer: Claws Mail 4.4.0 (GTK 3.24.52; x86_64-redhat-linux-gnu)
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
X-Rspamd-Queue-Id: E0DDC6000A
X-Stat-Signature: qw75hrukgtj4hi8b1dt9ro14pq6mzp57
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19+q55rBDorvJY1eQQqBDQxk1L83mWOvUA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=avdzv71Ujg9qrh9edxEUkzL7G7VaBnTygIPCnU/ou2I=; b=l8EClCQU5dPhmDs6slKpj63h3C45OHSvl0QE6qCfpCcHR2lQfeunJ/x7+sGPEVyh4us5Aoi9iNzzauexinLZipc4lvjwSCw4dv+wmTR7CVAI9gNiD8gr8tedJKEA0eaLXpFdrkecDmoUQnUwrSapCDT70ueETYxie6hfolyswE0=
X-HE-Tag: 1796865256-945409
X-HE-Meta: U2FsdGVkX18FiD6YHfTqKEu45K/3rE0Emv6g0Rpt9bSSUHbVSz+3kXxqtCQAZJg+7FWrdIqRjOWgsXkQfndcZIn8g+ksiM9RTz4JgFcaZZBOmrFVgIvxwS4MLzgNATzdrfKsRy5qmL/McZu5izLBsQ3HHjN12nFopT6heXwQV9YnrAqM3WpKutBLrBXFdvY9jx0LljJCFBiwseMViB/nMGnJQN1p1kjDQXw+uIepumDrkarc6DEYXxYD12u6DuwikhBuLdR4NKXJYbPwIRkZpJ7UBYdsY6au1dUdu0mvN+CHATvBhf7FXNGvYVhGp/eXsvczMoarkRi2cgUsNQ2YyHxWzbbfv0alsUF1CqdXxh4hD4gAWzyYt6Ts00BGT8b/jdNS9Y9K1jQn+u7YdR2LgQ==

On Thu, 10 Dec 2026 09:30:58 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> On Wed, 9 Dec 2026 14:31:08 -0500, Steven Rostedt <steven@rostedt.org> wrote:
> > On Sat, 05 Dec 2026 18:22:54 +0900
> > "Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:
> >   
> > > Hi Steve,
> > > 
> > > Since this patch depends on the fixes in tracing/fixes branch: 
> > >   
> > > >    https://lore.kernel.org/all/20261201155010.3f9d268d@gandalf.local.home/
> > > >    https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org    
> > > 
> > > I think this should also be picked with those in the same branch.  
> > 
> > Hmm, this patch doesn't apply cleanly to the fixes branch (which has also
> > been pulled into Linus's tree). Can you rebase off of v7.4-rc6?  
> 
> Hi Steve,
> 
> Let me confirm, did you apply Antoine's patch at first?
> 
> https://lore.kernel.org/r/20261202162333.168965-1-atenart@kernel.org  
> 
> This patch depends on it.
> 

Ah, no I didn't. Let me apply that now

-- Steve
