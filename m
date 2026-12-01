Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796160425;
	b=xSmFwkKD4Ei8cZmZFDoagDiUSs8d5W7IFJJGJF50n88yAuUmLxl1GZ7msIvPa0vExy/u
	 Xc547d4oRBzqID3vDklI8gJ+3BqiO/wevTghhlWWeFs8RGXbXRmxpm+ZWvXp8J21qTRoT
	 PMIgd+c/WXnxMnAKvG7B2X3JY/er+fxCSlncRuzGpTBfwTfScUFUcfelqd02ndXou31qy
	 l0mOojBdtyzoa6MtODEda0e1wfpOuNZhexBptTfQcncAleIaHS8zrgjtm/2PYPG/JRf7o
	 ieFUkF7iQPJB2sILvB6K0rkH1nWQpHoztHATgjzooR70+xJIgGTQUUMEN+/OYiM9GmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796160425;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Spam-Status:
	 X-Rspamd-Server:X-Stat-Signature:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=DW2V+4FEk6PFXDBGqfiZu8B2BC7+QlRBvTKGYJ8P6eQ=;
	b=Ppze+D1YL5Bu7RBqQvnRUYnxMrhh8M/zhPTjgfn+KV+H9ImzEFpjvZFqsma87wo1iRvA
	 XDNbzYEKLxJUHYS9/6NXgm3vCUSO6tTbHtomj60J/IrAbn0w2/b/H7sXwIwVHW/UfSb4e
	 Jex5+01wHXBvzA04kNlFuEpQVNj+LUyNzlm+ktQkHMsOAFgVPEzl/RotiUaCxjzwHu9y/
	 WpCMzp5Sd91Mn7wo9O33OsBegwyUFaD1E97kdNGQQhwiIuntflvdVPvOF7Pg/u5XIuosC
	 Y7o9UT73Urow719xrFtRtzYPCrW7MGliARSdFm00VnVklP2Fcpi/g1duGpJcGYYY63Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=TPKf1BON;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 541ED606A327;
	Tue,  1 Dec 2026 21:27:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 541ED606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=TPKf1BON
Received: from omf04.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id A7F0912109C;
	Tue,  1 Dec 2026 21:27:02 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf04.hostedemail.com (Postfix) with ESMTPA id DD8B42002B;
	Tue,  1 Dec 2026 21:27:00 +0000 (UTC)
Date: Tue, 1 Dec 2026 16:26:59 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Vincent Donnefort <vdonnefort@google.com>
Cc: mhiramat@kernel.org, linux-trace-kernel@vger.kernel.org,
 mathieu.desnoyers@efficios.com, kernel-team@android.com,
 linux-kernel@vger.kernel.org
Subject: Re: [PATCH v9 00/21] tracing/remotes: Add printk, dump_on_panic and
 boot parameters
Message-ID: <20261201162659.116f2090@gandalf.local.home>
In-Reply-To: <20261201153054.0d4089ff@gandalf.local.home>
References: <20261124152845.2233401-1-vdonnefort@google.com>
	<20261125160106.01c468e2@gandalf.local.home>
	<awiSEPZdfQog3o-k@google.com>
	<aw2VWByW1hJel7MC@google.com>
	<20261201153054.0d4089ff@gandalf.local.home>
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
X-Rspamd-Queue-Id: DD8B42002B
X-Rspamd-Server: rspamout08
X-Stat-Signature: 3xzh1crwg93oyrcic5gyua8u6chey7kw
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1/s2Ab/XJrsjU2nxJmNFP3HypWAq++i34I=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=DW2V+4FEk6PFXDBGqfiZu8B2BC7+QlRBvTKGYJ8P6eQ=; b=TPKf1BONb39yrElFhHA4iSyAvNQw1eYqZCSDkOrIxRCeUbDrWcz3oznMMtwKtIATHov27vyyYlvOXNnWr1pdLkDOsuhjn70eE3a+xeQWxjj/WiUPZ5VeSD1Tzij4hWnHLVaR+V/2QEjlelmzZLPtPx40k37Zc/uuH64/+xNwBA0=
X-HE-Tag: 1796160420-115749
X-HE-Meta: U2FsdGVkX18voKBprVjAILnISsCzBb5yKWZ0PZPeOSbRAoZH0dNj2Vz6L4haIz4qdF4HaEVGdXu2SMV1b98XdUsm5yOWSHhFoAIjbS3Gdf1/vgD8VT0SWRsaTTOa+x19/rsToGr6+MRi2KUC6Kg6iFw9pdl6STzYGK/UqPUywJ3U4ePCPD3LKoxNbW5gQpd7ksCQLDZo4YCyUB1ehna4nCBB+ECEcrALUpS0P9Ze9Bn+zIOflvZxbLzv+680dEAEh+b/zljdUqLGY7No/5icRLK1Xj0JcQP7Hg1ejXPLucbGBtpgAFmKnxVVCa0iiQA7XAl51U3ahp4e9o7kYqVsIcbGFqM/krYmaR7bHfTK8rosFFzCRDJjDQnVSoGMgxoRQRF9eGMgeqjTGEb49CcZMdOqjebxn/QEpiBxK94w/I8=

On Tue, 1 Dec 2026 15:30:54 -0500
Steven Rostedt <rostedt@goodmis.org> wrote:
 
> > [1] lore.kernel.org/all/20261130152335.2304881-1-vdonnefort@google.com/  
> 
> Thanks, but after looking at the entire series, I changed my mind ;-)

I changed my mind again. I'm going to add these to my urgent branch and
push it now for the -rc release along with all my other tracing patches.

You can remove these two from your series.

-- Steve
