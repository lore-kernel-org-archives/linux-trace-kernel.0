Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796838858;
	b=beS8aQZSOUYEsAnQWkyxd72w+9O55/aSNtGejZ/z0qEjkmji99VaRu/jLyko70M7Ra2V
	 rEjW5ZVKlDG3//6+T4mo2VWbqB0QgcIdcrD6GAmPgk2c2Z57sNpF8bZbBZ4hIwhc/SAOA
	 ecyrCfq38+LvIfET0Ln9JOv8rn3Ky3Nc6JVPQJKy4v2HqN+zwLDdP76NljzKt8tJQjfjz
	 Hh7SNLangYB3pBHwMIT7S+1p5XSlB04asxzlDqjPcFDFOhczGMa0HUGVhGoyGkdvn8U43
	 jdqhWfCD0WDkE/SmuPJWvQuxk4NBprD1YXx1RMnvLoGtCTT3YDNlRd8F+5NmzJkzchQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796838858;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=1QIzAaHYlhhyrLfCXpylfkeya3w8uBzZb0fSCLASUuc=;
	b=n0qI6UoK7xNsl7ZSdmzO1Q8yp7pwJF7BeCWf5PRnvsejAYZFUlLG7AAjX87pM66N6Vuj
	 S9JGbawwW08nXmXau8VyU4cbS85+cR2RwBgsUo5c+ga5OQC5+FIeGbMiOcg8ktCx9GR7Q
	 h2MYPjkTmsr08FTEBAKyIUlB4Xh42kfrw5/D4upBa2fFte3AswP+PTdX2qmG2w3WfdD0P
	 UdTxuHvvKUun3zqFgvKip3Gb2Eb9E7E7G9AQi90+Mk010tzPlmKIFpzUYMbiWkJjVTU6k
	 SnCeE+EmvV99ilaOg4DGwGIj8nSitPxcKAk6hmhE4av0oeTXBshI6Igyg+DEpyql+Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RFrrxqVF;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD39E606A31D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  9 Dec 2026 17:54:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD39E606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=RFrrxqVF
Received: from omf12.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id 4E513804C7;
	Wed,  9 Dec 2026 17:54:16 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf12.hostedemail.com (Postfix) with ESMTPA id 9EDE317;
	Wed,  9 Dec 2026 17:54:14 +0000 (UTC)
Date: Wed, 9 Dec 2026 12:54:13 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Hungyu Lin" <dennylin0707@gmail.com>,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/2] filelock: add a tracepoint for refused
 delegations
Message-ID: <20261209125413.45d378e8@gandalf.local.home>
In-Reply-To: <sashiko-outbox-258742@kernel.org>
References: <20261209122806.87651-1-dennylin0707@gmail.com>
	<20261209122806.87651-3-dennylin0707@gmail.com>
	<sashiko-outbox-258742@kernel.org>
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
X-Rspamd-Queue-Id: 9EDE317
X-Stat-Signature: d5r5f7wx48n8o8h4ydxk86xkt34bukip
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX19cwiaIRCvI8e1/rbuy+wf6ui5zNpXRcn0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=1QIzAaHYlhhyrLfCXpylfkeya3w8uBzZb0fSCLASUuc=; b=RFrrxqVFA5jiKPXbNctGYfYzk3nLfUJFnzALojwN150JkjIFjrvbAGKHJ3pJ4eEC54vMHfzxEKcNRn2jPQnbbV7qxiOvwlZ7YkXmKciTfnv7LenI4ZNWmXkElSZc8xKvk4W7ch9a5iM4p1COdD9MQKif5tR/WgFUhkthTioQEzU=
X-HE-Tag: 1796838854-279857
X-HE-Meta: U2FsdGVkX1/wdFkULndC0rFdJgquLm6QyHrQojfeMBJbWa0V2/DtngfYuyez0ICD7qMXI7l4NznrwRvQWqCOm49/tzhZtHnf3Yh37J7KpSDJN0DtfKVcJWBOB2XKInWrWoVVC1OTU713rCdHzrI0c/ng8Wtvt8Xk39BQZZ19tXo6Ey6bDZH5NNWLTc+Fm7RMbEvun7f5anuURrFCKRE5KbKZm/xaYff1IXV+67yhCe8d8+QvCVAMIkesCRN7vgEysm1Im1O9fMnhGxKX4ODVp5+KULwjCsKrnA324jwDH+ngniKuzmQrV8nZcEbcEXfqj20eS8TYgBcuSIJWEJiUMN8XUNhwIb8I

On Wed, 09 Dec 2026 12:37:28 +0000
sashiko-bot@kernel.org wrote:

> > diff --git a/include/trace/events/filelock.h b/include/trace/events/filelock.h
> > index f11284be01eab..4b2099466875a 100644
> > --- a/include/trace/events/filelock.h
> > +++ b/include/trace/events/filelock.h
> > @@ -275,6 +275,28 @@ TRACE_EVENT(leases_conflict,
> >  		show_fl_type(__entry->b_fl_type))
> >  );
> >  
> > +TRACE_EVENT(deleg_blocked,  
> 
> [Severity: Low]
> Should this tracepoint be named filelock_deleg_blocked instead of
> deleg_blocked?
> 
> Tracepoint names share a single global namespace across the core kernel and
> modules, so Documentation/trace/tracepoints.rst and the tracing convention
> expect new tracepoints to use the subsystem_event naming scheme (here with
> the filelock_ prefix) to avoid collisions.

This is not usually an issue as the name is unique enough. There is no
requirement to name tracepoints after their system. It's just one way to
make sure there are no name space conflicts.

-- Steve
