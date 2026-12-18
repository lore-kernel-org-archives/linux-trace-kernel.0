Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608821;
	b=N0tSnCbDTM7f7ADMEvIvexKaY+M9dQLsO/NL1v0W9ernaLVTepdfvfP7tFEQibxPdLg8
	 eyI55xQ5YeICt/jFRj7EvqmjCzdA14Fe8IG6JRoaktjbhRtbHOW9kSWWvl4HJXmwt+bUA
	 KMgW+tUbyIgm/TI0IOKMifa+gHx0201wFHO5NTr6iITMd0dvOXvecOzAJ7fzFau0mXimA
	 W+MVU4c7nsqGmqsi2+NDtfkFQBMV9kT3Na/KdMvMBcUwY71urx36O24+akLNFIv7f3UQr
	 88ep5Duvz5kXTRfFB85BySuCnJq5vDPKFRuQwILi7DOirwl98doZp4jp8hfwYGRdycA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608821;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=+M4VqtGua4dUTNEcAQ5FOK+VcOD+ea2jajF+j3IAOj8=;
	b=CfYKdoMEE+VNlylM1rWalvNHwUBKwJ9jQWV0k670BP0z4JWpgbdGoEWUdMTaQGc0CAah
	 5wOycCbodC2ZrTIy5dusOThw0hAtNhGy9fnssydVRtFbwoyWJVrscZDUkLJvDCqzumrep
	 fLVinNtFOs3mOhLsmttXwZS6wMBKBJINjKNJGWtW0zHfHivh8V2qmtBz7+o02iCmgnlTj
	 15tzqgRujG6gJDapevyspXzBAPMFi8Q3auuUFgNWZrTzSyXUoN6+6t2LVtc5LUx/nbQwb
	 7bYWUCHNmieCQbmkyoubkPO+VRHQK0dt/6XLmjA0WsSZiBDH/Lo/afKRL9Bgug5g3Tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LFCKL7v6;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DF8E606A331;
	Fri, 18 Dec 2026 15:47:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DF8E606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=LFCKL7v6
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay09.hostedemail.com (Postfix) with ESMTP id A7AAC8082E;
	Fri, 18 Dec 2026 15:46:58 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 9552920029;
	Fri, 18 Dec 2026 15:46:56 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:46:55 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: dhowells@redhat.com, marc.dionne@auristor.com, mhiramat@kernel.org,
 linux-afs@lists.infradead.org, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, mathieu.desnoyers@efficios.com
Subject: Re: [PATCH] rxrpc: Remove unused drop_ack tracepoint
Message-ID: <20261218104655.61ce577a@gandalf.local.home>
In-Reply-To: <20261218065451.5821-1-sowmyatorra@gmail.com>
References: <20261218065451.5821-1-sowmyatorra@gmail.com>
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
X-Rspamd-Server: rspamout07
X-Rspamd-Queue-Id: 9552920029
X-Stat-Signature: 4phr3c76iwuibhwcn7ry9sejrm38nz6q
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX18G/xPxSnX5JCOrLmT2/4OeLSmGSQuDo3Y=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=+M4VqtGua4dUTNEcAQ5FOK+VcOD+ea2jajF+j3IAOj8=; b=LFCKL7v65SqTe9XJrNZia0pQNe9x5LByplAawQWSanM1y6N4LjeeZ9dFNjFoK9KpZNtSnTVS6a0Vd5AHJA2Y6UX5fS0A4jfiJ+kquWStjjXb2QiOi62hp7cnmquEcneqd4v5fyYZ2iCGRPxIO+V7kRXd7nvW3fbN7WQgkalpaEE=
X-HE-Tag: 1797608816-230580
X-HE-Meta: U2FsdGVkX18bhOgn54zquWkyCMGrzYxF/NZKCZAA60tIjM939qoFw2hVMuAme6BtT6qI+QruCaNw+Li1KniFRM/X8FSsOi9wLm8Lfdg8ZNAgUnm6tN5DROPB5PV3gWlvCkrDP6++lPRh+GcHwLsRt34kKhKIExM6V5gfhWWeLLf1XSurh3hVR+WvI+IW06iZh7HP1a+wPdLYr8Rn+FqqUyEjZsDalJbU+gLSrc64tFThLhT84wUSquo1muj/oYw8FaeScJsnAmTGSuZMccFYQnLEcAJH4O8Vph6XGr17sRknOMlW8fpgaBP9unNu1wjZB/6YVHTvcrmzSlpJtj5HeGfYh6485ZqWPGADx9yVw2VaF3PBOG5npO8RDOwEQUdB2Ay+sVnR9zevfA+yDWbOXw==

On Fri, 18 Dec 2026 12:24:51 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the
> call and local processor work") removed the only caller of
> trace_rxrpc_drop_ack(), but left the event definition behind.
> 
> Remove the unused event.
> 
> With the tested x86-64 configuration and CONFIG_AF_RXRPC=m, the
> change reduces rxrpc.o by 4310 bytes: 2302 bytes in text and 2008
> bytes in data.
> 
> Fixes: 5e6ef4f1017c ("rxrpc: Make the I/O thread take over the call and local processor work")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
