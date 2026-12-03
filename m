Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796263598;
	b=3QvaqkwHkxXfA20GNRyOe9nzx9PNepVA8whRXlEtI09cGQuXRxFRHcwQ1/64e5I+e8d/
	 S56umuN6SPHGDlAW0P0//IBDTzNsTzLI6GIxkyI0YptsO/QAzRjuXPxD02jb3uH366nFv
	 QdO04aDVuSXkSb+mOoZNY5NUyBBvMKMuINLMbdYu6KAo+JgAyuziyljvmaDVjN1udcNg7
	 t7FPzMZTNBQxO72HoHl8X73lV1D1aQLf0dQEaOozw6udWpl7R+o2L8FTO4p81x3v+EP2S
	 OAJD2836RvDLb+6DnJJtKx/crBsqvwBYjpeEo7u6CD9gL+KsFlKKRVcnAJ7o7ZSEYGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796263598;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=zlSB+lmzzDn0/8+KdZ5sdGgkBqykrXRuB7kE8+H5uVs=;
	b=KcM6IdSGpZzK1MOwkHwfpe/6+9uG56sZ4YZjMNbeC5JgZLNnKSuw87mGQM9jKHhxU+u0
	 SfozOL4/E3acitogHAkYCIBp+G0Z5LKPBHqat3GFom8J5bRDkMU9QjMc9orZBNZnSWmaF
	 9qsi0GYPZSIFBC+U2cc7sTWYHvXg5j+tv4V904RS+IcEY182CaOqRiwTedL88R+jccris
	 KwRvVQ0tb2fVJjLDD1IoSs+iFBK2i2fUl6ZTH1N7FtEgyTRKexDLdyMcZPwyQf3s6HXmo
	 I/t4dt9SLEymAw5u65spgr1UPlzSZhAJh0oeTrzKIZPtijYCG1oiR7fr9L8qxJFdU8w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=PjQtWXF5;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72BD1606A32D;
	Thu,  3 Dec 2026 02:06:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 72BD1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=PjQtWXF5
Received: from omf18.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A817E12056B;
	Thu,  3 Dec 2026 02:06:35 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf18.hostedemail.com (Postfix) with ESMTPA id 4A0332E;
	Thu,  3 Dec 2026 02:06:33 +0000 (UTC)
Date: Wed, 2 Dec 2026 21:06:31 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: Antoine Tenart <atenart@kernel.org>, mathieu.desnoyers@efficios.com,
 vmalik@redhat.com, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, "Uladzislau Rezki (Sony)"
 <urezki@gmail.com>
Subject: Re: [PATCH v2] tracing/probes: fix race between probe execution and
 event file removal
Message-ID: <20261202210631.556a1ba8@robin>
In-Reply-To: <undine-1796260833367088696-43c903a19e497330@undined.local>
References: <20261202162333.168965-1-atenart@kernel.org>
	<20261202113356.744159fc@gandalf.local.home>
	<undine-1796260833367088696-43c903a19e497330@undined.local>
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
X-Stat-Signature: efmwr4zgomti7r8x19j8cm1obkpwy5fi
X-Rspamd-Server: rspamout02
X-Rspamd-Queue-Id: 4A0332E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18thgjTCw5voKL57fGgEeTmol3avcP97IY=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=zlSB+lmzzDn0/8+KdZ5sdGgkBqykrXRuB7kE8+H5uVs=; b=PjQtWXF5dy1lNSc+Ly0J7Su25O/WeTSZggVTtI6EhwdeUvUk0CChpxbmaRKcfsBx88uRdSq1iGa0QqX/T/GSfXj38vgTfZIN3+sJROx8+zAKWN6NekEApSTHThOipeu6Z/Da9G6tyrcq9ys6WxheYI0BD1U640xAc6op6HBud2I=
X-HE-Tag: 1796263593-340976
X-HE-Meta: U2FsdGVkX1+/OhgcCGnS/eKwC3ZauW2KmAySGZK6/9lxXV1eebBw4Rk8FTmAMzyxkZpNs55vSGtKinX0FkzAZm3vlzkQCwh+BGV0iw9Fjl88JVKzLBsONiQZtzei9TrelSmGJaAfR5HAy83wfgccPvmQ223lcmBZ6B7utQqvPiIi5cLLQl5/RwN3zemY1GSmdYQPMywTRXCkvqATkzYnMRx8mc5ngNZBpIu30Z+PPaRUeuhDeh9zfpdy95BbcUJ77X4bqHfiL81CwpM4OfFyFoD448pLEuueTfSjvI5JzcIJtA/xXWsxfdbJbjnQmp9MJglcSFeDQAo3P1QjGZnpr/7NS3ykDc0lyUIHJWFREOmfUHcHtBHWF7kSV8B85nk1eegfACj5yRjTMGFTS0gIwA==

On Thu, 03 Dec 2026 10:20:33 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> On Wed, 2 Dec 2026 11:33:56 -0500, Steven Rostedt <rostedt@goodmis.org> wrote:
> > On Wed,  2 Dec 2026 17:23:07 +0100
> > Antoine Tenart <atenart@kernel.org> wrote:
> > 
> >   
> > > Since v1:
> > > - Do not add back the synchronize_rcu() call and use Steven's suggestion
> > >   instead (freeing the object after an RCU grace period).  
> > 
> > Masami,
> > 
> > If you ack this, I can take this and my patch through the trace/urgent push
> > I'm working on. Otherwise, you can push this through your branch (if you
> > have something already brewing) and I'll push my patch through my branch.  
> 
> I can pick this but it still has a sashiko's comment.
> Should we wait for v3 to fix sashiko's comment?
> 

I believe the Sashiko comment is a separate issue that could be handled
separately.

-- Steve

