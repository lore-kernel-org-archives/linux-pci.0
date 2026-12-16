Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=80.241.56.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797379542;
	b=OwEN0qDOJ/dinEHHTsg0+hqa/Qzow0StTXja0ln69VgpCsaMCq655CSz1hrQerqgv4BA
	 OmV3Mho1kRF9nvWiTxvWgonzvjBMFH1YlyjdtoWiptfhs+X2qWkxNwaBNMbBH/LQrElDv
	 9WVZJUYFbSq0kzdr6U/NBBFnHtNstTZhrp2IutaJpeZNYVIrQZpzlvYuYy/C0AsWKOkBI
	 Y8JYteXjFSeQYeQQ/kTTz6+NWHpL4c0Y465b9paxWu2QJ5zw7dvlgrW+dOayaPoX3RiLR
	 yaeC+gS1tS5auBdmHAbF46GWIAWac/1bhUtOnG/y7o82sPK5xUQlYRUC4LKEogZcQyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797379542;
	h=DMARC-Filter:Received:DKIM-Signature:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Rspamd-Queue-Id;
	bh=Bu0ObzJuQy+DX+a9agpePpWombt527L3+Zm6Ikidnc0=;
	b=oLhnbdsOQuVCLk9YLdYlPMec50F7YyBpn3ETAPo9P/HY9kRA7MIuOiNis2AByL7F2TMm
	 LSHFbojTE3u09M7kBWwvg+nyYOJK0PFrlXO48kWTE/qp2sBb+u+0ySRcqqfUyYwwbLlEr
	 poEWX6POLSE5caVp3lvFYc/oV1xDmtac01ePoAhfNSr6s3szyDqMAmORTtwGVewocLab5
	 uLcGo7OCAwEKfZuFsJtTPFkE+FavHv76G9Yd3cUI7EWqPoXwynXvbkNxOfUsL/h89iNYI
	 RRQo0Aj7FOKzo7bvQzfg3EYJXWO2TGaYO0W9ZQvI4NjfkIpNkUHQUlIaHLJztsZbVFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bojanowski.me;
	spf=pass smtp.mailfrom=bojanowski.me;
	dkim=pass header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=oiRUOXDv;
	arc=none smtp.remote-ip=80.241.56.172
Received: from mout-p-202.mailbox.org (mout-p-202.mailbox.org [80.241.56.172])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F235D606A321;
	Wed, 16 Dec 2026 00:05:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F235D606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bojanowski.me
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=bojanowski.me header.i=@bojanowski.me header.a=rsa-sha256 header.s=MBO0001 header.b=oiRUOXDv
Received: from smtp1.mailbox.org (smtp1.mailbox.org [IPv6:2001:67c:2050:b231:465::1])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519MLKEM768 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by mout-p-202.mailbox.org (Postfix) with ESMTPS id 4jpvM46QX3zMlw0;
	Wed, 16 Dec 2026 01:05:36 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bojanowski.me;
	s=MBO0001; t=1797379536;
	h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
	 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
	 content-transfer-encoding:content-transfer-encoding:
	 in-reply-to:in-reply-to:references:references;
	bh=Bu0ObzJuQy+DX+a9agpePpWombt527L3+Zm6Ikidnc0=;
	b=oiRUOXDvbBGsblAzLSi05UYvFKv+hAJ9Meg5lS1wxLlAqSlqBb+CdNGqZEMyIgGv9f71IQ
	wNTOvVqXlum+0FI4cbjXBi2n33kqCrG5aLqeA149d+ZR0Vc/gYg7GiZ4XlRYF1Fnn/jtDf
	fJ9OCC+0506CLYb7s6D6vlneYVteWOn1KBT2eA6BPRdBVa1eSST+jwrb64a7vT3zN0cVXb
	sDa5i9D3AuogVmLcp0Tuowr96Lxz64MgirspekLmEiG8rAtvzDIu5X0BhWRkTUCAf5vLV+
	SXaV2CAXG70n7oavx0Pm4XN5IYifs72nhDCMtxXLozpyatevwBWCAqwCNIhqwA==
Authentication-Results: outgoing_mbo_mout;
	dkim=none;
	spf=pass (outgoing_mbo_mout: domain of tomasz@bojanowski.me designates 2001:67c:2050:b231:465::1 as permitted sender) smtp.mailfrom=tomasz@bojanowski.me
From: Tomasz Bojanowski <tomasz@bojanowski.me>
To: Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	linux-pci@vger.kernel.org
Cc: =?UTF-8?Q?Ilpo_J=C3=A4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	Andreas Wild <andiwild@gmail.com>,
	Thorsten Leemhuis <regressions@leemhuis.info>,
	linux-kernel@vger.kernel.org
Subject: Re: PCI: failed link retraining quirk costs 1 s per empty AMD Promontory 21 port
Date: Wed, 16 Dec 2026 01:05:33 +0100
Message-ID: <20261216000533.1536657-1-tomasz@bojanowski.me>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261209154354.9227-1-tomasz@bojanowski.me>
References: <20260923191357.7410-1-tomasz@bojanowski.me> <22e0563e-afcd-44f5-9d87-f0b2a637038e@leemhuis.info> <1140966133.1231391.1791238897910@app.mailbox.org> <20261209154354.9227-1-tomasz@bojanowski.me>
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
X-Rspamd-Queue-Id: 4jpvM46QX3zMlw0

Hi,

A correction to my previous mail: the first option I suggested there,
clearing LBMS and checking whether it is set again, would break the
quirk.  I had missed that Maciej already answered this last year [1]:

  FAOD with the affected link the LBMS bit doesn't ever retrigger once
  cleared while the link is in its broken state.

He also described LBMS set on an unconnected link as an erratum that
had not been reported yet [2].  The empty 16GT/s ports here seem to be
that case: LBMS set, DLLLA and LT clear, PDS clear.

The one difference I can see between the two cases is LT.  With the
ASM2824 setup it is set about 84% of the time.  On the empty ports
here it was clear in the pci=earlydump dump, and in about 8800 reads
of LnkSta per port over 5 s after boot it was never set.

Maciej, I have read your point that polling LT in a tight loop is not
something the kernel can do [3].  Would a few LT reads with sleeps in
between, bounded to about 100 ms and done only for ports that have
LBMS set and DLLLA clear, be equally unacceptable?

I have a draft that does this.  So far it has only been checked in
QEMU with Link Status emulated from your figures, not on hardware.  If
the idea is not a non-starter, I can test it on this board and post it
as an RFC.

[1] https://lore.kernel.org/all/alpine.DEB.2.21.2507091730410.56608@angie.orcam.me.uk/
[2] https://lore.kernel.org/all/alpine.DEB.2.21.2306080224280.36323@angie.orcam.me.uk/
[3] https://lore.kernel.org/all/alpine.DEB.2.21.2408091356190.61955@angie.orcam.me.uk/

Thanks,
Tomasz
