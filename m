Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796831046;
	b=QnwbU+utuTaOBAT9P0ut/klnzgvYQW4DUVKzXk7Vz8BfepcWyy5LR0lASFf2AuYOrTlG
	 D404JlBUxrwwGZFzsf9wyGsOhk+0id94gkWXIsOZqdP6OXYRE/828Pw3YJdhdCIHdz7gt
	 btRlWjmSxmbhooSCHuO7FX28eKiIA3/lnMzBCDUGc1q8s0In1cyBGvIHgpwSoKBpnmfL9
	 HzuhUbceoAw1YRtYLYPw7QstZ3Q8lDzYt3IdcdqReKJ2VnjGLuMJ7+oW69bDL7Q7gOnbb
	 XZQ5YjEBjnLZUwOmN3gl6KTMAGLqbADvLuZyoB4NhvmJH8At7PLiZE6Z1uThC5XMbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796831046;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=35UOJE4WEorkvy9UrPMiJfDGyNxlaZFSH9Db2Zk4MB8=;
	b=u8sxTw9r8MHJgBKSdnjQs3AW2lbvphEE+CQK1PF0R5iSlRuevT09J8mKEuNl3J8IA8jL
	 VQ+G0KgDkhQH/rBl86UdaOLGrbBfOZ28QCUev37Czdda9z9jzfpN3LIc8jLucRm8nN+pU
	 oMg1kMRHbweRy8HuQL6uwaba3lakA5eG0SNgkKZ1/hyploXOL4xOu9nY/TmmRYypE4LTF
	 hGobzk9xIfKci53X3VsFJXXZ1WjcOJqcC+KaCJReANMoP0K4G0EgyoZg3dVHVSH7KgRRU
	 sOaj8nc1fcXkoVJWcp3gBHUStlYYqbTTQ1JqP3Xrckzsf5iSyXiJlPHwK881So5LmDQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=GTJvN0q2;
	arc=none smtp.remote-ip=80.241.56.152
Received: from mout-p-102.mailbox.org (mout-p-102.mailbox.org [80.241.56.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88D5C606A31D;
	Wed,  9 Dec 2026 15:44:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88D5C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=GTJvN0q2
Received: from smtp202.mailbox.org (smtp202.mailbox.org [IPv6:2001:67c:2050:b231:465::202])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-102.mailbox.org (Postfix) with ESMTPS id 4jl0Vz5xNjzKs67;
	Wed, 09 Dec 2026 16:43:55 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1796831035;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=35UOJE4WEorkvy9UrPMiJfDGyNxlaZFSH9Db2Zk4MB8=;
	b=GTJvN0q2YlsknoTe8O2S3m2CzLbQz9I0VMZTLzbN8GpmX+7BSMUL7mWWXl193apJlYkerg
	WWPuxPPE3M4L/UF8iOg6mpnF/3n4t40G2/XKzw9BtXxm1SPjodpiyuWsZc1TCTYBSRu6Vg
	esK/h4KRoY6jHQH6yWyh7ukq0czCyqqyPYSLs178HmwDjoCtxFW2WnhVeRhiPlp8ZTcTo/
	C/zwcnsoVA9LO9Vf0RrwDEQ9eBcyK5veaGMDW8KNL5jrxUru/P9vaMwd3eyPuHs0o+vqSI
	FX9sBucYVWzUSteZw942tHNHYkrA55BOWdm4Xc3Ew/gqL10wzBL/6JNzt55ueg==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::202 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-pci@vger.kernel.org
Cc: =?UTF-8?q?Ilpo=20J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andreas Wild <andiwild@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: Re: PCI: failed link retraining quirk costs 1 s per empty AMD Promontory 21 port
Date: Wed,  9 Dec 2026 16:43:54 +0100
Message-ID: <20261209154354.9227-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <1140966133.1231391.1791238897910@app.mailbox.org>
References: <20260923191357.7410-1-tomasz@bojanowski.me> <22e0563e-afcd-44f5-9d87-f0b2a637038e@leemhuis.info> <1140966133.1231391.1791238897910@app.mailbox.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 8bit
X-Rspamd-Queue-Id: 4jl0Vz5xNjzKs67

[-cc regressions list, this is not a regression]

Hi Bjorn, Maciej, Ilpo,

A follow-up with data I did not have in the original report.  In short:
on the two affected ports LBMS is already set, with DLLLA and LT clear,
when the kernel first reads them (pci=earlydump), and it has not been
set again after the kernel cleared it.

For reference: MSI MAG B850M MORTAR WIFI (MS-7E61), AMD Promontory 21
switch, downstream ports [1022:43f5].  06:00.0 and 06:08.0 are empty
and each takes the "broken device" branch of
pcie_failed_link_retrain().

The delay is still there on Fedora's 7.3.8-300.fc45, which includes
ff8a969f7dc8 ("PCI: Skip Target Speed quirk on clamped ports with no
link"), and as far as I can tell the function is the same in mainline,
pci/next and next-20261208.  I have not booted an unmodified 7.4-rc
yet.  A BIOS update (1.A68 -> 1.A6A) made no difference.  Each of the
two ports costs about 1 s (0.999-1.000 s) in every boot I checked.

1. pci=earlydump

            LnkCap    LnkSta  LnkCtl2  SltSta
  06:00.0   007ae844  5011    0004     0000   empty, 16GT/s x4, quirk runs
  06:04.0   007ae813  1011    0004     0000   empty,  8GT/s x1, no quirk
  06:08.0   007ae824  5011    0004     0000   empty, 16GT/s x2, quirk runs

5011 is LBMS set, DLLLA and LT clear, 2.5GT/s x1; 1011 is the same with
LBMS clear.  LnkCtl2 0004 is Target Link Speed 16GT/s.

06:05.0-06:07.0 are the same as 06:04.0 apart from the port number.
All six empty ports have Slot Implemented set and PDS clear.  The dump
of 06:08.0 was taken after the quirk had already run on 06:00.0, but
before any write to 06:08.0 itself.

So in LnkSta, LnkCtl2 and SltSta the only difference between the
affected and unaffected empty ports is LBMS, and it coincides with the
ports being 16GT/s capable.  I do not know why.

2. After boot

The failed retrain clears LBMS (pcie_reset_lbms() in
pcie_retrain_link()), and bwctrl clears it again when it binds.
Several minutes into the boot LnkSta on 06:00.0 still reads 1011 and
the bwctrl interrupt counts for both ports are 0.

To me this looks like LBMS being set once before the kernel takes
over, rather than by a link that keeps retraining.  I cannot tell
whether firmware leaves it or the port sets it itself when it comes
out of reset.

Would it be acceptable for the quirk not to rely on LBMS alone when
DLLLA is clear at enumeration, for example by clearing LBMS with
pcie_reset_lbms() and going ahead only if it is set again shortly
afterwards?  I cannot tell whether the ASM2824/PI7C9X2G304 case would
still be caught that way.  The kernel-doc says the link keeps
switching speeds there, but not how soon LBMS would be set again after
being cleared.  Maciej, do you know?  The other option I can see is to
skip ports that have Slot Implemented set and PDS clear, though I do
not know how PDS behaves on the original setup.

If either direction seems reasonable, I can write the patch and test
it on this board.  The full dumps of all eleven ports are available if
they are useful.

Thanks,
Tomasz
