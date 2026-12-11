Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025152;
	b=TB7HQopJWYrG6q2V3/cCtlONy/WU+H8DwOT2EicHZ0zER2kC4VcX0cTDEqKYUpSpxuya
	 0Bv95G9ECgfqUX/74dj2XZ7oZlz5v3rW0MP6Gl+QjYrYLoxmekXgelMHmOZz1yAePC2bF
	 bVL5FXGas6Yc07bvBM2JSxwSzDs3t92S5yi7jG6qBzdVP/hOfAGMZJtT64ezWp73Dh/ZN
	 YE5IePLF6Xumy9tO4CxVqWIaRAUmVrLSKSQYR5RhUK+RV82a0habhjlEbaidu4XgVFuLM
	 s+9THWd3Y7MIGozHwV0puk0ZGcxkjcE7/vsjuuZqvKuWY5YAmxPjDGBUeJfgGQaVdVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025152;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=EtH5QmvZxOTEg4y7ATL6wimodWw87C1dsy0O0Fk6yWM=;
	b=JZvqvKcPEZ6au6aDLjBOjAIcE9//IzoLgmgFgxd9yttraXmzN3tBJMTkjt4L47sC5tyi
	 pG5UOd7dGat+6389meDIIXpaiUU/qDBk9xMj38xUA7/rr4oA85vxm6y29fQ9nd9e5gtlM
	 lTcLdgm/J2VEsWTLx4BRf3JJGHGQWaHnPtVxRmJ6cLNrfefAgW+1OseSS6KikFWSdaA7l
	 BwM7MGeN1vpjFmz6qAN4tkya3i1Lk6is8qQR7sd4B6e52R7JcxNmxd9hE1wWC6Jq7QrlM
	 ++vj5zyBndonZjuuW6FnnTf809NVJz8ourdrFDaDYaHcAr2dEELTR/+73rCyhwPKhWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dwWE3rCU;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3456606A31A;
	Fri, 11 Dec 2026 21:39:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3456606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=dwWE3rCU
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A9304120B84;
	Fri, 11 Dec 2026 21:39:09 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id BFE4120024;
	Fri, 11 Dec 2026 21:39:07 +0000 (UTC)
Date: Fri, 11 Dec 2026 16:39:06 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Lee Jones <lee@kernel.org>
Cc: Masami Hiramatsu <mhiramat@kernel.org>, Mathieu Desnoyers
 <mathieu.desnoyers@efficios.com>, Tom Zanussi
 <tom.zanussi@linux.intel.com>, linux-kernel@vger.kernel.org,
 linux-trace-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2 1/2] tracing/synthetic: Handle dynamic string read
 faults
Message-ID: <20261211163906.4250acfa@gandalf.local.home>
In-Reply-To: <20261203152350.3832267-2-lee@kernel.org>
References: <20261203152350.3832267-1-lee@kernel.org>
	<20261203152350.3832267-2-lee@kernel.org>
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
X-Rspamd-Queue-Id: BFE4120024
X-Stat-Signature: rfe7ysn3dhky6gr79tbc3c9u6mo7qkrp
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+hkGisr6hsitqNw05ocN1vll8qYmbb/TI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=EtH5QmvZxOTEg4y7ATL6wimodWw87C1dsy0O0Fk6yWM=; b=dwWE3rCU5kmIDaW/+hgigMt23FUm/uzaeCH/6g8nIZfywm+mm/GfPmREMrs66KtZ8jlqUZD1EcfHeQZWJxjMDF//tjBkh9ePrgY8UbP5j7lI8Np7ga403bo1NjSkfNAOn3BHo1MLnhnmXIjLbwJcooJ7PwMyeLypQvt5ej/xC3U=
X-HE-Tag: 1797025147-616542
X-HE-Meta: U2FsdGVkX18T+Xc7q0x0RsgyH2Z6iZ16Noxdi3tBjKeYy9ZLKSK/vCp8Rse2jFDMsLEMszNgNIuJT/tc8R95qEECSSWRB+a4gN6Gb0MUR8VuWfOBzou3V1IcV+44pFKvS+gdSdANg1W/nIyyCjUBQj2kyDMoad2/3Oir9Nu712dhzX5KxJbR9cpZpO3xRoDvW7/lMYZWbgcn0bqwJFCJ42kRVyMf18AV5dyA3D8aO/0ispWBdsm4wInPjgpqKQCcDYmiJQZn7I8zH0bTERR8mgr9uSZHN2/ZwdZtRN6EwOvuuiu1bdkllwYISf6wXXyKfSkR9M6q8Z9enWQ/+hyvNOZ2tvCEqrcc

On Thu,  3 Dec 2026 15:23:39 +0000
Lee Jones <lee@kernel.org> wrote:

> Commit 0934ae9977c2 ("tracing: Fix reading strings from synthetic
> events") switched synthetic event dynamic strings to use
> fetch_store_strlen() and fetch_store_string(), relying on commit
> 2e9906f84fc7 ("tracing: Add "(fault)" name injection to kernel probes")
> to reserve and store FAULT_STRING when a string address faults.
> 
> When commit 4ed8f337dee3 ("Revert "tracing: Add "(fault)" name injection
> to kernel probes"") and commit 797311bce5c2 ("tracing/probes: Fix to
> record 0-length data_loc in fetch_store_string*() if fails") later
> reverted FAULT_STRING injection in favour of recording a 0-length
> data_loc on fault, synthetic events were left unchanged.
> 
> Consequently, a faulting kernel string address causes get_field_size()
> to add a negative error code (-EFAULT) to fields_size, under-reserving
> the trace buffer entry, while trace_string() casts the negative return
> value to an unsigned length and passes it to fetch_store_string() and
> write_synth_entry(), corrupting the ring buffer.
> 
> Skip non-positive lengths in get_field_size(), record a 0-length
> dynamic field in trace_string() when fetching a dynamic string fails,
> and print FAULT_STRING in print_synth_event() when a dynamic string has
> zero length, matching trace_probe.

Do you have a reproducer for this?

-- Steve

> 
> Fixes: 4ed8f337dee3 ("Revert "tracing: Add "(fault)" name injection to kernel probes"")
> Cc: stable@vger.kernel.org
> Signed-off-by: Lee Jones <lee@kernel.org>
> ---
