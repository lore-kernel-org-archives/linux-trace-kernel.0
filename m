Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797609354;
	b=vXWt5DcAygLZj/ZXHy4TDEcq1cBql8N5NQzUXL47FaKVKe5DMApFGW9No8B8MpQc8z0Q
	 5RODPWKxA5wcXti9ZdRDqsEo5vvOLk6dHnhxAlwIdcHIYXD418KMRWOjfDNhFQgNR3xh1
	 o0DQb8YHR5hBMwLRpY856N3Gsbi8RG/Y/JJ9bqSE/a2od1Trvc9SZTtPVXU92mSXAToSN
	 +7vLkwKVka23g5httIBEJr8QCb8U5E3t2Fc7bgHaPKd3thEpLAZKXqWoN1Buc9p/8EM2Q
	 qphajhzl9iZKGIZlg1koRSb/ZuEqiUF6jAtIGTFe+oCLvT4NYPO3ET9zlNXavokCFQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797609354;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id:X-Stat-Signature:
	 X-Spam-Status:X-Rspamd-Server:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=BNr9Zs39v7MykjttJozyDZ5g9LPgS33JrGNbMU5enew=;
	b=5cwZy4qTaFyE6ahCLIr7RS84+TFYnWsH3XcOpvZoudbc1d9cw0QLnCmqoXMaiVfpW0bE
	 rI1m0nPUNQDJPZmHobue0jiibcL0KM2zAecHJIeprdVQBULQhD+OnDhgdtrLMZhatAWga
	 z3WEGh6gZDq/sEUph7ZyB6W5TWRYZnh49a7LA1FuV7PVvhWLfwEe7Mcjd2yU4YiKdebbO
	 EKsSPrFSs73evbOQLme4tFOmisEGW7QT0t//v1X8CvZ9sZrg6+IxXFp4zouHDgHd8cud4
	 eQ1tpUikgrME2feV00+X6QTxICu5Z4Gp11V5FS+9PSn5IjdABGDuGlPsk2ZMQ5arWCw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BsIcEdTf;
	arc=none smtp.remote-ip=216.40.44.15
Received: from relay.hostedemail.com (smtprelay0015.hostedemail.com [216.40.44.15])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 891F4606A32E;
	Fri, 18 Dec 2026 15:55:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 891F4606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=BsIcEdTf
Received: from omf20.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay01.hostedemail.com (Postfix) with ESMTP id D5CDF1C4213;
	Fri, 18 Dec 2026 15:55:51 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf20.hostedemail.com (Postfix) with ESMTPA id 70F9B2002D;
	Fri, 18 Dec 2026 15:55:49 +0000 (UTC)
Date: Fri, 18 Dec 2026 10:55:48 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: sashiko-bot@kernel.org
Cc: sashiko-reviews@lists.linux.dev, "Torra Sowmya" <sowmyatorra@gmail.com>,
 linux-trace-kernel@vger.kernel.org, kuba@kernel.org,
 matthias.bgg@gmail.com, angelogioacchino.delregno@collabora.com,
 linux-wireless@vger.kernel.org, linux-kernel@vger.kernel.org,
 linux-arm-kernel@lists.infradead.org, linux-mediatek@lists.infradead.org
Subject: Re: [PATCH] wifi: mt7601u: remove unused trace events
Message-ID: <20261218105548.20ea5256@gandalf.local.home>
In-Reply-To: <sashiko-outbox-276864@kernel.org>
References: <20261218065156.5637-1-sowmyatorra@gmail.com>
	<sashiko-outbox-276864@kernel.org>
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
X-Rspamd-Queue-Id: 70F9B2002D
X-Stat-Signature: 5pe91u6jumgywpjw1px4u81oujrw1xir
X-Rspamd-Server: rspamout03
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+xKPk72FCrs8H0KpIH5JMmzNgkWnrPnX0=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=BNr9Zs39v7MykjttJozyDZ5g9LPgS33JrGNbMU5enew=; b=BsIcEdTfuEmlu6vdBuZKMNk+kbfDVllMkoUiy6rnxOgsyrnE/D3UYRz+eyDmdwsFRCJdXq/Cj6zvLktyoAo4187BGUkSggy/iRkcxw0bZtntViQzdYPjjTiP5IR5XmYNlE2oAghdbyVnSVlKTceeRndVND1VCd42EWfJiicrBk0=
X-HE-Tag: 1797609349-975018
X-HE-Meta: U2FsdGVkX1++95LN8s3VQ0g7Eb8L1gqSTwMmNP/fMk0k8g7lOWN4bQcobJEhXlKg7PCS2M1zBGsMIJAHVKFBfnN3tfmpdHwQEsYajIqrw58XlkT8ERNswaibBv7j66ZH2BrS/QfNet0a1kkIns8v638TIPjhLG2oNrq8NIkLvDVRn3tvdpZ8OlI7bLOAeVh2mGpfR+5czksXiYbvrk0j49JJK3aogCzrQRY+AA2whLoxe1sMJqAw0s5kSUAmET0pdkWT6nJu3EkFdToUK5lIa9tVO3cQwlUZfQ9m/emLegANGcLyjkXNKa/LoKu84AnDIkoMcfx6jsVhkdPQ2JqR3KjLY8RQzZMO

On Fri, 18 Dec 2026 07:02:42 +0000
sashiko-bot@kernel.org wrote:

> [Severity: Low]
> Should the Fixes: tag be dropped here?  Removing unused trace events is a
> cleanup rather than a bug fix, and carrying a Fixes: tag in wireless
> queues the patch for automated -stable backporting.  Commit c869f77d6abb
> ("add mt7601u driver") is already referenced in the commit message body.

Sashiko needs to be updated because tracepoints take up memory when
compiled in and never used. On small memory systems, this makes a
difference. Individually they may not take up much, but as a whole they do.

I personally recommend adding the Fixes tag for removing of unused
tracepoints because it tells you where they started wasting memory. If a
subsystem doesn't want the Fixes tag then they are free to remove it. But
as the tracing maintainer, I strongly suggest keeping it.

Soon I'll be removing the UT=1 make option which triggers a warning when
there are unused tracepoints and make it warn on all builds.

-- Steve
