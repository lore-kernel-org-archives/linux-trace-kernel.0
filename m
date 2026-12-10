Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=216.40.44.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939159;
	b=uXQEDulE3SHMhmgDRoSDXQlMQ0m5m6wFLhXVfIuQeBjlvTW8VnGmEUXA0z2dpusavU8g
	 NF2MzPMl9LxcgGBuiyJo4PDqEpi8agRgSmbtxE/XE7/MWwwnh3abbFFH7mHrLbeGI2f8Z
	 VUelUKVqp7lo6oSMUOMTeYkPbtBxIdUqcAvaCB8Q0BXGAUBXCF23Dm5tuSZBmKRfqdsta
	 rjE+xv0tjry/lLfxKP9RXn160ZHopIbItsRZOHg12bnaZlt5JNSAmUcdjv8bxYHl8dVaW
	 QN0elwvkbKqIxhPeCDZ3jq8G9x5lwmEO8SslwzChjYwNtTKSQjNEEgnGpJUSQQfpRdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939159;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 In-Reply-To:References:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Server:X-Rspamd-Queue-Id:
	 X-Stat-Signature:X-Spam-Status:X-Session-Marker:X-Session-ID:
	 DKIM-Signature:X-HE-Tag:X-HE-Meta;
	bh=8BSurJzMVuxqRuk2hm05w8tLnGnn+MMMEPW7QPe9n9Y=;
	b=V34qCbocCjVbtASvuXA8IOnfF6z8KL8ahE3pSDXhPluxhE3LtikySZKDHRr7xOoEZOso
	 X8ieVQC6bErxnQKycfEl0mZbwuF9GLVC4g99OI0Ty1vsNjeqLC5tGd2syz3dbP8E2LMQL
	 GgKWrX6Yq7XT5wyFV0lSd43Dp/Gu7jDTzzxjswtDZDOVoqf9BpTOfuDkhEc1ujGi2df4/
	 7new0DG6FmhCwJ9Q0QyaYGLJsBw7AnK/86vb+ywBNRrgb+hU9Fhep6JNRu/c+UwvCaGVN
	 TMLDwH4kx++Rh+IaQLqQghwTqCZghVbDDWMMFALcuaSue2y/yInc6r+NnaGkhazJPZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=goodmis.org;
	spf=pass smtp.mailfrom=goodmis.org;
	dkim=pass header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=rGadl+KE;
	arc=none smtp.remote-ip=216.40.44.11
Received: from relay.hostedemail.com (smtprelay0011.hostedemail.com [216.40.44.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C08A606A32F;
	Thu, 10 Dec 2026 21:45:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C08A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=goodmis.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=goodmis.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=goodmis.org header.i=@goodmis.org header.a=rsa-sha256 header.s=dkim1 header.b=rGadl+KE
Received: from omf14.hostedemail.com (lb01a-stub [10.200.18.249])
	by unirelay02.hostedemail.com (Postfix) with ESMTP id CA3471201C3;
	Thu, 10 Dec 2026 21:45:56 +0000 (UTC)
Received: from [HIDDEN] (Authenticated sender: rostedt@goodmis.org) by omf14.hostedemail.com (Postfix) with ESMTPA id D9A492F;
	Thu, 10 Dec 2026 21:45:54 +0000 (UTC)
Date: Thu, 10 Dec 2026 16:45:53 -0500
From: Steven Rostedt <rostedt@goodmis.org>
To: "Masami Hiramatsu (Google)" <mhiramat@kernel.org>
Cc: oe-lkp@lists.linux.dev, lkp@intel.com, linux-kernel@vger.kernel.org,
 Shuah Khan <skhan@linuxfoundation.org>, linux-trace-kernel@vger.kernel.org,
 oliver.sang@intel.com
Subject: Re: [PATCH] selftests/tracing: Fix flakiness in
 trigger-hist-poll.tc by waiting for task exit
Message-ID: <20261210164553.2eae82dd@gandalf.local.home>
In-Reply-To: <undine-1793321554749991836-eb67f28b1c374d03@undined.local>
References: <178459323652.354837.10711230683477156733.stgit@devnote2>
	<20261029163452.00d0980c@gandalf.local.home>
	<undine-1793321554749991836-eb67f28b1c374d03@undined.local>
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
X-Rspamd-Queue-Id: D9A492F
X-Stat-Signature: spif149uftmqmzmf984tqjom7e4hbpww
X-Session-Marker: 726F737465647440676F6F646D69732E6F7267
X-Session-ID: U2FsdGVkX1+HLBqv1tnS6DEpNJgf3Lciy8L1F6xVBbA=
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=goodmis.org; h=date:from:to:cc:subject:message-id:in-reply-to:references:mime-version:content-type:content-transfer-encoding; s=dkim1; bh=8BSurJzMVuxqRuk2hm05w8tLnGnn+MMMEPW7QPe9n9Y=; b=rGadl+KEgeqOxKErtkWRdR46p1ataTJ7qKOIInJYvubqmHjNvOAC8LEVeOIjSRLpZBB/ZnGcI8AgRZhzsMdI6Ry7+opeIbkxTYEkAlnkGXIL7ueg5JFTaAVECQoZ0ihZedbDsDaHUmLJxtF/9ZjyhKNvxZoNvTzzaJwwoGM+BL0=
X-HE-Tag: 1796939154-746836
X-HE-Meta: U2FsdGVkX193KEL0gaLfAzwKNXRpUNYcMLR8NKZnbh3oHvu7Nsv/E50iCWpQbMtTqkkq6TpbrUQIQnVNDbUhi4snCeG0Mozwg6u8HO4MwS4Ldf1xb2WuGSj6FD8qtbZf+wZX9JJGE0+InvXqJFgKNAH7RQiUiJ6eMIIsdODsYASN1rdVhtS5/TQVxFWAkrtW+DY8LBswCDXrh2ixgjLhJqB1+SJSqaNSCWQiurQgkbSsnxKs7Pod7Cuh6/M7nH5VGdQfoEozKIzgeZ3thIV1dgSAk3bfmr8AnzgbP/IxIR13R2pZfd3AEtTL7E7k88cFyKtog0InncSQttdclgm0t26zG3K6Wif+

On Fri, 30 Oct 2026 09:52:34 +0900
"Masami Hiramatsu (Google)" <mhiramat@kernel.org> wrote:

> > > @@ -72,3 +64,5 @@ if ! grep -qw "sleep" trace; then
> > >  fi
> > >  
> > >  exit_pass
> > > +
> > > +  
> > 
> > Hmm, any reason for the two added newlines here?  
> 
> Oops, no reason. Maybe typo on the editor...

Hi Masami,

Were you planning on sending a v2?

-- Steve
