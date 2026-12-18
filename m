Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797608951;
	b=TEoqFqdSTFaWCm0E/L5g9uKxjRCSv5RSkmH+2paoCHf/ifdcl1qIz+U2Ytvr5WNMXHBe
	 NKn8gXQPzNanLhOtG0fukwjAk5/Ab8mtY/ygG9ZtCE4dhuy2MzayHaj4RkANOAEjrdGoP
	 EyaKuUSEkYdCpSCjf+9GM8flHxWB01PE7a89H0qikJq4UI7kulIhH3SviKZAgSF04d2cl
	 taIYXxivqflWzoDT2VG/yfst739MwiIeAaRhm8SD5iY0EBrDsVk3oMra7KqU8II61Mh61
	 2OUf2HcczEx3W2I/6uHkm14wFkD65SseV3a+GIjfRaSm8HZrdt5oKyBwETknvjtITqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797608951;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Rspamd-Server:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=de/R9rjJfqDYCd3jqB7aI4J0QA8Bhv6LwUzWwmrVd9Q=;
	b=pERs1/y1GjgFPkTzhafQmnALf8qxCej2E/0//jaGvYUkifwAgMVPzlr1812OhuFv/ZpX
	 8WwFZLNE99CEXoSGxIhSGG3Y4pib77OYCaLEN3mWvOpkPHGTsFJaVyw1AIK+sX8H0ffB8
	 Lzsf7wTW8xKJwhmD6w69bV2PKGJg+B0LUJ5upib6BqYmnP3vGHaP1JXG0YlCl8zODa1Q7
	 DViqsXjly/Y71QGnCAJZ2RB8pflFu5Qejt7zSPFszx/bynuR2kZbLBrb2H0D/0xzqEKkl
	 yipxLEne68VvvcEhkAGsjEB3ei/lrS5mOq23Ztasza/BiaYvUpR8oclntFMUZW7DsNQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jVbUboFv;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 526CC606A32D;
	Fri, 18 Dec 2026 15:49:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 526CC606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=jVbUboFv
Received: from omf16.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id 597F4C0886;
	Fri, 18 Dec 2026 15:49:09 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf16.hostedemail.com (Postfix) with ESMTPA id 1A7232000E;
	Fri, 18 Dec 2026 15:49:07 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:49:05 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Torra Sowmya <sowmyatorra@gmail.com>
Cc: kuba@kernel.org, matthias.bgg@gmail.com,
 angelogioacchino.delregno@collabora.com, linux-wireless@vger.kernel.org,
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
 linux-mediatek@lists.infradead.org, kvalo@kernel.org,
 linux-trace-kernel@vger.kernel.org
Subject: Re: [PATCH] wifi: mt7601u: remove unused trace events
Message-ID: <20261218104905.0a552465@gandalf.local.home>
In-Reply-To: <20261218065156.5637-1-sowmyatorra@gmail.com>
References: <20261218065156.5637-1-sowmyatorra@gmail.com>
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
X-Rspamd-Queue-Id: 1A7232000E
X-Rspamd-Server: rspamout08
X-Stat-Signature: iey6jh8xfx4j9h7ny1phokikndswb9r5
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX198m5YOgoF2X/KENiyRE2GRlptz990joS0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=de/R9rjJfqDYCd3jqB7aI4J0QA8Bhv6LwUzWwmrVd9Q=; b=jVbUboFvXZbkTZlYw+yGmffZTEVNEJUs88TZ0OObE/MrYD9aFxuaqLNPJrz1neFW0RUONgyHs5EiBfIpHXkvC4EOqRL7cj/a7Li6zAVPdq10VgCaXU3UxtztJ8g/Amfdxi/kZyPqW//CGefat8zhLsiLrevSI8mWxAulFA2zpyM=
X-HE-Tag: 1797608947-617904
X-HE-Meta: U2FsdGVkX1/ZF/UXJ5Hz7qsTd1sYKUWK0q1zNyOXRjtBPiJblOPDOWy/amKnbkUa+vEwtcDwQ5aq3aPFA6VR/RJr6XZtX/wR4npLIgSNbSAILUZ7e6Er5A+HGhhK9vL2efZApPhIBBfjxWBZ9etuWbOt1MFCGnzzcv5O37/QNO6vG8K6ZFCOKi8bxgHuTXdXxgVkMRJ1Tj48360cj5CHCNOFrZih9rU4snYKC1jP/Bgw+a5cY8yBxefDVdZ3OH7a93tvTNtsi+gNE4zdNnroDkJ90uLHa09DND7C+rXxbxyqY2H0H3XkMBKypCHQ0zirNiGe7gyaXhwsg5qE9Ym9HkHxQd39hksqlCr45GuV73/h7KBaexMcAwxhat2w0DzETRoAGAxLT2oj2nRIUg15nA==

On Fri, 18 Dec 2026 12:21:56 +0530
Torra Sowmya <sowmyatorra@gmail.com> wrote:

> Commit c869f77d6abb ("add mt7601u driver") introduced the ee_read
> and mt_tx_status trace events, but no callers were added for them.
> Remove both events.
> 
> With the tested x86-64 configuration and CONFIG_MT7601U=m, size
> reports a reduction of 3588 bytes in trace.o: 2228 bytes in text
> and 1360 bytes in data.
> 
> Fixes: c869f77d6abb ("add mt7601u driver")
> Signed-off-by: Torra Sowmya <sowmyatorra@gmail.com>

Reviewed-by: Steven Rostedt <rostedt@goodmis.org>

-- Steve
