Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796057389;
	b=DI3wNdVTc0rGIXjXtwrzLOERCHoUhWmYRIr+Z42ykpLkV7V4kpPuPbqW9OuC4Ak+wXRY
	 wkuPapHbdTWpQuTYrI4dIydf1z4FPTuAvMf/3khE9gfLA2KILf3SN1/PfmIrJp2qz7iiN
	 RnhKGOagqawksyCZj89WpMuzO/AY3fSkkpiRLEbe01xy8xkTYFlY7OnRCRyI14vQulKTE
	 O2njZCgIcHea548olVJijmsV5IpqRfSeWqjbhLIvZdZ+ZWjQIU3FOe9FRxC6vXiin6gJ4
	 5K5Eb57ZOfrPR9SoEUo1i3JmiKTaPneNHdPWrDhxLGFiAEeeHCG8t8Pe3wa2tnnupDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796057389;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Stat-Signature:X-Spam-Status:
	 X-Rspamd-Server:X-Rspamd-Queue-Id:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=pA4Rv+mVMigeSJbWw5o3ge6cpCzS7hNhnD86ljTKrpk=;
	b=01KXrgEDTkBA9/iuUAFp5d9I37tXHJ3qPLovhj9yfhdkdBSWC+MztFeT7fdleo8QzngN
	 MwtPTIjiAoVTg5gMsHRP/vcqzbrA6jjbntzgP0lt5XwYSj5kHyywUPUyHKyo/LldSYScC
	 8WawKcFH0VEFOjmYQFMX8J+2CN1owe+5x8GTPnebh0+l3tGRpqqpaudVSuQwZPEjlRzsh
	 Vvh4Bsp8/9UBzAXqESQb9khuk+8tOyq7liiFN1X8Mh/I1VRcck2djM0wy9LhX2HeTdSvj
	 flDzzNAYrpYwJ38mtAjL6Aoqyf8NJDtIgVeGK2Hla+DHRw4ctScqIOhf2HJdu4GG7GA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Wn65deuT;
	arc=none smtp.remote-ip=216.40.44.16
Received: from relay.hostedemail.com (smtprelay0016.hostedemail.com [216.40.44.16])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 337DB606A325;
	Mon, 30 Nov 2026 16:49:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 337DB606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=Wn65deuT
Received: from omf02.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay10.hostedemail.com (Postfix) with ESMTP id E8B6DC0B51;
	Mon, 30 Nov 2026 16:49:40 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf02.hostedemail.com (Postfix) with ESMTPA id EE1B98000E;
	Mon, 30 Nov 2026 16:49:38 +0000 (UTC)
Date: Mon, 30 Nov 2026 11:49:37 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: Wenwu Hou <hwenwur@gmail.com>
Cc: Frederic Weisbecker <frederic@kernel.org>, mhiramat@kernel.org,
 mathieu.desnoyers@efficios.com, linux-trace-kernel@vger.kernel.org,
 linux-kernel@vger.kernel.org, stable@vger.kernel.org
Subject: Re: [PATCH v2] tracing/hwlat: Bind the sampler kthread instead of
 setting its affinity
Message-ID: <20261130114937.3e19c325@gandalf.local.home>
In-Reply-To: <awzbcmIfEDN9843p@gmail.com>
References: <20261125084600.2306377-1-hwenwur@gmail.com>
	<awbklFE66PIMKFop@localhost.localdomain>
	<20261125103822.2129a7ec@gandalf.local.home>
	<awcLwio_qyE3d1bL@localhost.localdomain>
	<awf4-hjPFkBxPUev@gmail.com>
	<20261127110037.6ab35dae@gandalf.local.home>
	<awzbcmIfEDN9843p@gmail.com>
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
X-Stat-Signature: tetmsu6fp8bkpi7bc99q13j6h3nmj51s
X-Rspamd-Server: rspamout01
X-Rspamd-Queue-Id: EE1B98000E
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+lPMonyAJenk1RPbEDk8d+217+OaUnqWI=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=pA4Rv+mVMigeSJbWw5o3ge6cpCzS7hNhnD86ljTKrpk=; b=Wn65deuTjnHI3/DUa3Q/spN/rE3D/fBpdg/Jk3bJc1R1gKaRdZ5jth/pIGZ/hFKs9Hai52jII2S3/iOMiYTxO30B1hhEvNaJX72g8R5+GPUel4cYTUkKlXyt7v6ZY57NL4JccoisbQQEMiJK4lBg083rwK7vw6JC3eqLBUMKjgI=
X-HE-Tag: 1796057378-572896
X-HE-Meta: U2FsdGVkX1+jmhicKPGaorgR1ik+A0+6rFwQj6cIWrhmIDu46EOo3BsKUENj0bAP2JlEEMbIhNbx5yY6cksI5fsFR4wdzOtDIZt5u0XMf7KEI/jb746Wa4AZmM1bilOvQAuVYevNb1r0kbTCEmgjX8OxVhHJjE2N9lT3N5TaUfG3zwU8f945a+QV3fUnjtxalHtvRCxXHYZ3vZXebclChVPTi6te343w/F4lsmc0rrwDu8SGJ2pGF58DlbVyNDQt/UJ1TZSi7MKHvwucqZoEMYZaFs8QR6USHO+w+4jQFUyqeHh/6EyX1KeKrhQ2nTlXMoyzkaGuKgqLpaXxVLtYsRynLKOFxTIo

On Mon, 30 Nov 2026 10:12:02 +0800
Wenwu Hou <hwenwur@gmail.com> wrote:

> On Fri, Nov 27, 2026 at 11:00:37AM -0500, Steven Rostedt wrote:
> > On Thu, 26 Nov 2026 17:16:42 +0800
> > Wenwu Hou <hwenwur@gmail.com> wrote:
> >   
> > > > 
> > > > Right, the affinity should only be changed by the kernel if tracing_cpumask is
> > > > written. Otherwise it doesn't seem to make sense to let the user play with the
> > > > affinity.    
> > > 
> > > I agree. Perhaps v1 is better.  
> > 
> > A version of it. It needs to remove and prevent user space from modifying
> > the tasks affinity.  
> 
> v1 already leaves PF_NO_SETAFFINITY set for hwlatd via
> kthread_bind_mask(), which prevents userspace from changing the task's
> affinity. Is there anything else you would like removed or changed?
> 

Yes, remove the code that Sashiko mentioned is useless with this change.

-- Steve
