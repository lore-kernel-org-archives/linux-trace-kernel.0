Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.77.101.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217913;
	b=HrrvwwTIfBB9ZfCPsCRQZ2fYK8B4kNlBUNll6zZHBFSOC+F3QeXvcELCeBGdlzeqAsvV
	 LQvQ+rRZnuLnGNQ2Ni6PQLqcXufOgjVR2noRi15yA+owbDwc4IxBgdLUSdrjLVN1kIyiS
	 Cl4iW9VfCPbcS/dJbbfNOylat0s7/UdVq+A6EoNj38D67Eyhbmh/zMSHOsAQ5lHCwgBIx
	 KrH2napOLOsM8+zf9l86UDWJdGC0Twf67GhzchyEFvAs3Fu+GRzTlnSg5EETEloBhmsoA
	 S8KCIB1mizigLfg443gxrs9G8bgDrN+y8vr0tPz/wTvySJRNf8euWZv8pKRiY4x7LNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217913;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Date:From:To:Cc:
	 Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To:X-WP-MailID:X-WP-AV:X-WP-SPAM;
	bh=ix3SsslDNfKXUJs0ifwpBVxkR/hgebF1mqfVBTA8oZY=;
	b=bs5qA4J15K0PpfhK1n2ObYXoZ/J6MxGAKASMX47zUXdKKW43wDifhKHOMp/i2+Crv9hx
	 V66TodUCsI3GuZG96XTA1vflt0MuhRtcDvMLk7Cr/xJwWw+mqmdH33KLCDNiJSQkII/xB
	 aP0bWBotE91OhqUZu2KCKh2GUO6YP1iruwr8HKV+Jlk/hNexo3KzdYwgTVU57zH2g5SDT
	 wgEg7wmJqrWASnqGjPrlCBElBqrczaACngs5gNX9qymEEc5Sspv7DN9hX+qwR2/uofj3i
	 X/aXHmINe8Ubws4iTxXS6QskzuDdqKoPHkKYEagUKr0AVgq3U9aKx6kIx+oepphfKPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wp.pl;
	spf=pass smtp.mailfrom=wp.pl;
	dkim=pass header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=EG3iCei1;
	arc=none smtp.remote-ip=212.77.101.11
Received: from mx4.wp.pl (mx4.wp.pl [212.77.101.11])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF684606A32D
	for <linux-trace-kernel@vger.kernel.org>; Wed,  2 Dec 2026 13:25:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AF684606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wp.pl
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wp.pl
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wp.pl header.i=@wp.pl header.a=rsa-sha256 header.s=s20261130 header.b=EG3iCei1
Received: (wp-smtpd smtp.wp.pl 20712 invoked from network); 2 Dec 2026 14:25:08 +0100
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=wp.pl; s=s20261130;
          t=1796217908; bh=ix3SsslDNfKXUJs0ifwpBVxkR/hgebF1mqfVBTA8oZY=;
          h=From:To:Cc:Subject;
          b=EG3iCei1lVaOZvzMckrqae+iTItMLl4zHVHL2d/EkuXBd8pu2dxrAdEFZToN3i5+7
           UoOpwSRZ28hzEK8EPMS27Bk38+oJL+8WXNbjT3yEzoPiz/au6eAV1R0FmMMMNUBeeN
           e1yUaR2SnPDkTNdGNIXPW2ihlLenpT+SQ8JcE8/u/Xn8j1M4As/mjx2PjwLPSyd7zs
           8jgZKFSbUfJn9561Lk5NgrduQRME7E7uboTmevvoNY2gJhu4qlr/9pFcvMMczrjJRE
           EJzlOnBQvytgcL6hBFYsFcauuUmvSxHvapiSGBlSko9rNZz+qIug5Kd1n9VR+snvfu
           tF5MpG548+VQw==
Received: from localhost (77-236-5-223.static.play.pl [77.236.5.223])
          (envelope-sender <stf_xl@wp.pl>)
          by smtp.wp.pl (WP-SMTPD) with TLS_AES_256_GCM_SHA384 encrypted SMTP
          for <sashiko-reviews@lists.linux.dev>; 2 Dec 2026 14:25:08 +0100
Date: Wed, 2 Dec 2026 14:25:07 +0100
From: Stanislaw Gruszka <stf_xl@wp.pl>
To: sashiko-reviews@lists.linux.dev
Cc: linux-modules@vger.kernel.org, Sami Tolvanen <samitolvanen@google.com>,
	Luis Chamberlain <mcgrof@kernel.org>,
	Petr Pavlu <petr.pavlu@suse.com>,
	linux-trace-kernel@vger.kernel.org, live-patching@vger.kernel.org,
	Daniel Gomez <da.gomez@kernel.org>,
	Aaron Tomlin <atomlin@atomlin.com>,
	Steven Rostedt <rostedt@goodmis.org>,
	Masami Hiramatsu <mhiramat@kernel.org>,
	Jordan Rome <linux@jordanrome.com>,
	Viktor Malik <vmalik@redhat.com>, Petr Mladek <pmladek@suse.com>
Subject: Re: [PATCH v3 2/3] module/kallsyms: sort text symbol indices and use
 binary search
Message-ID: <axAcMx5yKtQwMOK0@wp.pl>
References: <20261118145125.29399-1-stf_xl@wp.pl>
 <20261118145125.29399-3-stf_xl@wp.pl>
 <sashiko-outbox-221282@kernel.org>
 <av75gob9XzeqglD7@wp.pl>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <av75gob9XzeqglD7@wp.pl>
X-WP-MailID: 85464b2cb64fabcdaa7cb5ba14ae6464
X-WP-AV: skaner antywirusowy Poczty Wirtualnej Polski
X-WP-SPAM: NO 000000A [UeO0]                               

On Thu, Nov 19, 2026 at 02:28:34PM +0100, Stanislaw Gruszka wrote:
> On Wed, Nov 18, 2026 at 03:02:42PM +0000, sashiko-bot@kernel.org wrote:
> > > +// static void pr_tab(unsigned int *tab, unsigned int n, Elf_Sym *syms)
> > > +// {
> > > +// 	int i;
> > > +// 	// printk("\n");
> > > +// 	for (i = 0; i < n; i++) {
> > > +// 		printk(KERN_CONT "%d,", tab[i]);
> > > +// 	}
> > > +// 	printk("VALUES \n");
> > > +// 	for (i = 0; i < n; i++) {
> > > +// 		printk(KERN_CONT "0x%08llx,",
> > > +// 		       (unsigned long long)syms[tab[i]].st_value);
> > > +// 	}
> > > +// 	printk("\n");
> > > +// }
> > > +//
> > 
> > [Severity: Low]
> > Was this commented-out pr_tab() debug helper left in by mistake?

Any other feedback regarding the set?
I would like to post v4 soon. 

Regards
Stanislaw
