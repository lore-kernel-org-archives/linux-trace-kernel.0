Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798650686;
	b=Im4TW0UqnjmY789w5sSrNWuiDLpGC6OBbrVc7ypvdIB0xnscn0ZithaduFV5ySc93RDr
	 igxajr/mz92KjZwDxSrDMGQ8gbH5j9KWjtdPMNeORaxkTPiWy6bsmfGay++WNAB7eXTt8
	 uoYfavQci4cj4x8MJwDg0zE8Znuxo/13ZqBiorSDcY2FYsFg1xA8ZmYaWycmFiFeuwtiL
	 1f/4kQw6XS5fAQTIMqUTqQzHJrUFQ+8SIVwezQcLGh4IuRPXpKUX+47nnlLN3gRcMOq7V
	 QuZXqg8+4ega/PUsvWmfDcuw8u9CGXwemyUNdt4ePomTXv1DybCX1mAdf3H8fiwuCzg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798650686;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
	b=RFLBvhaoVkLGYg0LfRAdPKLiVv6cT/OjBsjU8jTJQl0N+e41wnp+jigrGvAcRiJRzxhX
	 6wfNWLjBULx40yS9W9xaFblZU//zeO4JjAk3SOaIM1INOdL1K/uiZAFkYpG6Y4XPNI6B2
	 wmFcTDonRLM+2lXm1EN0upHK+A2/8AXsOcPHN0O15yX6caVZR72p6NLZWu/HNrF+eVXXr
	 jbChxo0yvz+H34Vsap3XMzwv8COTtco7K86uhzLy+mFWctBSxd5Y3eb9oCE5X8PpAzniQ
	 3tdqJed2fpJqvpyo3yG/c36YNeB9t+rEKPfEvdS3bZtX2Xg4iZPQMKCBHJbrNxk9FEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAMTS4ez;
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 48C72606A31F
	for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 17:11:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 48C72606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BAMTS4ez
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bce42696e3so67033265e9.0
        for <linux-trace-kernel@vger.kernel.org>; Wed, 30 Dec 2026 09:11:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798650685; x=1799255485; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
        b=BAMTS4ezULcKvcoC4IqZg9m1IxtWYzNVbBt8xMAFtKKOaIS3UkpKRM3DjPHNyhRrWh
         e/oDh1S0/N0tS22lOPWMHt0nGYWbCMLsClwSfitU8dINR0U12M74eeSozfVIbhTzlCZK
         Po+4eR6vh4Fjetvrc0XcUkl9Goz4g5qbHekS81DK038gUZTI8v5UKHJL599bTQfRZYET
         3x58AJrPmGsE5WAK1S37SGxTVl48BoUdSaqdjEF91+CAM4/BNhsXSWBcjYStB8Ds4xwi
         DOA/+rvJlpL/N4IY1aVkmdulET+HBWycpfiQFWOZXnTnswdTpVM+n3Qvo9JLQzbX6dzE
         le1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798650685; x=1799255485;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yQYLw/bCzM3hPlXVGACCQJtJjUJibv45nw+X/XMuJcU=;
        b=d6CadMhBsP7uNOtbsKnpO+WUzS11DWWcN1FypeN8RhdylliDzjNB2/9IaEQymslZ44
         jblsK0sv3WjMYQVidkUCzo/j+FRD5D7C7FRklnyRyd7ZMZWCuCVIrF7bZawUdf7zkU8w
         po01Tfjl+NG5giYFkiWHAdPvBECtrFFH1xYipjJu6i8006pTt/Qyz9TIToRsNJCtXdDB
         WuRcFn9uc+cI1Ef5PCZXnlu9EGRx6LbdPuY42pyAut+wOzWtRbWpnR6jtcYPT3xcPhbt
         UQ2TTx2FnfQSx8XLZbKMdIaE+Lrus7E558oFTXkc9emsUu13DYecaF7CZHXoUys+P61q
         rUGg==
X-Gm-Message-State: AB4q+uFCH4ciOuF/OZMV3WwhrTqrCh+mer5iEUuHf/bQymCRl3WNAD7s
	l/UgCdJKTIC3AajX1VNDPRvzoJ7GAHLpMqA7OGUzhFvTTEJFwcjgxE9jtqp/UQ==
X-Gm-Gg: AZFdTZdJ4EBRh1IDYKrvd5XG9h+QSomQMaFdGV5tqdTQN9FCtKwywpa7PwC89uhIvlS
	Jw70gEMczho+yxqMrzd7ZWGZrlGwZU+dF/87e4pV8PL5m/rC7EuVBgfZylXnFpcNgfOx7/7eWQg
	iPVu44kixMaWIiY9EJcdkoQT7D9w1GmnLYJO3Ep8r/MeZiieozBy7A5vhXjS1TuKzuaz02a7Nks
	+f7DpdMMS+RvhAy6F7ysefD2yLWjL9xMDg1H9rSXo1jhphP59FO5BDkX72FJ2gqwbo8Mt5gHZ86
	+InR6ihGFsn8u+HjGLke2xy4R4YYeW8qp/+Ls9PAXUCvrf2F5ntG6lsmDx3uxMJU5MJ0TASmY9e
	2t5g6BA3VtR+FT3n3+dLkz+C4EAKDpz4fOMZr4Uq61bALzNrNvre+g4jgyzIi9LvOIcL8BW2cUs
	5GbJPLYAbNR3OMSTsCJqBRtIuFNfu0+NVTseE/BEo8OOUCpbnZQgoVwAJPgMFKN+eLz02/xaQ9J
	welyIgarro/AI+pf/v+JU+YwXaPIt3v+PyiRGeuO3nuDlwv8YJznN787lkaDP+1JUHOaZjbHpcA
	Wj/kgiInoVfskT7+dwjWeFWp4fyDzrMU2XgDQAgRvDAhSoThYYhkxVM2/QPh4+GZZaqXdKc4PgH
	n6x5dVp3+bxPhMyZFKOrR6j8FD6gAwl/4dRRATWp6KqzYrkQWaf5vzpgxsiwtY4HnqvKuX+jj50
	bOKOzUdLbn7X9UMnIfo7NJClAUe7kYfiiBs4lbyvsIJHfMAUftGmcWQpBh3C4tVI1KpPbroOc0T
	JZjgMF37d3KYIkCsTHipX9wd587cXudRF3NddQpTZc7FCZ084r5c7cscm0=
X-Received: by 2002:a05:600c:8b6e:b0:4bf:47a0:a121 with SMTP id 5b1f17b1804b1-4bf47a0a3e0mr2655565e9.26.1798650684773;
        Wed, 30 Dec 2026 09:11:24 -0800 (PST)
Received: from longitude (2a02-8434-fda5-4201-5e05-01f1-fc31-fa3e.rev.sfr.net. [2a02:8434:fda5:4201:5e05:1f1:fc31:fa3e])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4eff4c22bf5sm61230822f8f.54.2026.12.30.09.11.24
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 30 Dec 2026 09:11:24 -0800 (PST)
From: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
To: mhiramat@kernel.org
Cc: linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH 2/3] tools/bootconfig: Skip unequal per-CPU buffer sizes on export
Date: Wed, 30 Dec 2026 18:10:34 +0100
Message-ID: <524be3cd2e29e8a26c55ccd989f39d6fd59e6e7a.1798650634.git.edumucelli@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <cover.1798650634.git.edumucelli@gmail.com>
References: <cover.1798650634.git.edumucelli@gmail.com>
X-Mailing-List: linux-trace-kernel@vger.kernel.org
List-Id: <linux-trace-kernel.vger.kernel.org>
List-Post: <mailto:linux-trace-kernel@vger.kernel.org>
List-Help: <mailto:linux-trace-kernel+help@vger.kernel.org>
List-Subscribe: <mailto:linux-trace-kernel+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-trace-kernel+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-trace-kernel+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

When per-CPU trace buffer sizes differ, tracefs reports X in the
instance-wide buffer_size_kb file. ftrace2bconf.sh exports XKB as
the buffer size. bconf2ftrace.sh then produces an invalid write to
buffer_size_kb when replaying the configuration.

A bootconfig can set one buffer size per trace instance. Warn and
omit the unsupported setting so the other trace settings can
still be replayed.

Fixes: 2b86062a34a8 ("tools/bootconfig: Add a script to generates bootconfig from ftrace")
Signed-off-by: Eduardo Mucelli Rezende Oliveira <edumucelli@gmail.com>
---
 tools/bootconfig/scripts/ftrace2bconf.sh | 12 ++++++++----
 1 file changed, 8 insertions(+), 4 deletions(-)

diff --git a/tools/bootconfig/scripts/ftrace2bconf.sh b/tools/bootconfig/scripts/ftrace2bconf.sh
index 72a4e7e..3ed9a80 100755
--- a/tools/bootconfig/scripts/ftrace2bconf.sh
+++ b/tools/bootconfig/scripts/ftrace2bconf.sh
@@ -281,10 +281,14 @@ instance_options() { # [instance-name]
 		i=${i%]}; val=${i#[}
 	done
 	[ $val != "local" ] && emit_kv $PREFIX.trace_clock = $val
-	val=`cat $INSTANCE/buffer_size_kb`
-	if echo $val | grep -vq "expanded" ; then
-		emit_kv $PREFIX.buffer_size = $val"KB"
-	fi
+	val=$(cat "$INSTANCE/buffer_size_kb")
+	case "$val" in
+	X)
+		echo "# WARN: $PREFIX.buffer_size needs equal per-CPU buffer sizes." >&2;;
+	*"expanded"*) ;;
+	*)
+		emit_kv $PREFIX.buffer_size = "${val}KB";;
+	esac
 	if grep -q "is allocated" $INSTANCE/snapshot ; then
 		emit_kv $PREFIX.alloc_snapshot
 	fi
-- 
2.53.0

