Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.246.84.56
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587268;
	b=Ac8Y/xuMb+7EsUK5suFdwVg7oVYQRx7c5X+8BJ07q1xPU9tLSPMGHsWWiihmgcFzd0r4
	 y1moxZ816WhzqdoKj34qkZaOMljcPUOUqmhJFIAR9h/tpKtbispvox2lahVRkyCSKDjXb
	 KsnK3wEkNAR/5ZmLgCrHymWtoGLnPNblky7pg7w6bKRw4yhUrRCgJZ3ZP3w6YeIpuIrko
	 c7hYYF9JfHUqEXOzXuvyI5yMgAMFakRaFficIe8meAohndaQc3ow65rTC5O2LmeDKXmth
	 y6tOPwmtUo9y0BKxERQWkEwl1cxeVQtQGRgqGat1pldt6OlKLmo569419qqR74xNJPA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587268;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=AkqssByAA4DhhM6I9Kqr4sFv/lvJUqhQHL80gpD2jJ0=;
	b=T2xSaR678IwgMkg7AYkvgantOclYQ2BNkdTy50G03J0o560WCTADaZ9O9sFVd8Ca4J6U
	 ijlseNyy6ue+RzvQKq21LZb21trfnBid9GoS7UGEq4lIQqEU8kxn6M0qiOM1EINoA+Kx7
	 /6oa5X/vclPMfrOK9zgS+Eoy3qmbCnkZwPanaxueyDdUA9ArndpQXwUL19ze1kiqehy/q
	 K8iYWdmoqhU+zjCVR7HuS5QCdr3HxtuvzcnbnXblTkRwbN8y9cjoJX6+kTKac7bbFakpm
	 uGSrTQxtlav5A/5MGYG+ESqgztqchYRkYFmMGlb3BVVTtuzMokgC7Jsixk/fBP0rLBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dgjnRp2a;
	arc=none smtp.remote-ip=185.246.84.56
Received: from smtpout-02.galae.net (smtpout-02.galae.net [185.246.84.56])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03353606A32D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 09:47:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03353606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=dgjnRp2a
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-02.galae.net (Postfix) with ESMTPS id 989A21A1B07;
	Fri, 18 Dec 2026 09:47:46 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 6C0906054E;
	Fri, 18 Dec 2026 09:47:46 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 0F9E3103C1CE2;
	Fri, 18 Dec 2026 10:47:42 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797587265; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=AkqssByAA4DhhM6I9Kqr4sFv/lvJUqhQHL80gpD2jJ0=;
	b=dgjnRp2aewQqkDNMC/IZlbuHMhjTiy6fO+X3kVUm7CSRwu/7NHofJ2cqJQ51U/1T8xkgTb
	098i6XCbfyb3OuJRWls6PdU8P7h794m2fGHaHrpfO0Pn5/PXvpQcTaAMRpU5Yxwyd9PO+Y
	HoCG5Tto2ejQdSFtYpEMqgcPKOhfexG72g6D6sS9IvWlqaJJFmx3U8qsZh5R/RkiKx765n
	8jPX+E2KN0HTCwAbbpzK6mtLRM9pfcYOFhgxUGT5sLb6q48HB1FB4HGmJ3QSn14v09gII0
	IRW1hiZbhNPZW1qwNc2VQQOqVWh6ewA1YkSUDEZGisj02xU81aSR31aV0Ia9lQ==
Message-ID: <53d0ae9980cd6b7fb070d542532cb0ea7915354c.camel@bootlin.com>
Subject: Re: [PATCH 1/4] PCI: pciehp: Handle hotplug ports that are
 temporarily inaccessible
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com
Date: Fri, 18 Dec 2026 10:47:39 +0100
In-Reply-To: <ayLHsgAhslP9q4-G@wunner.de>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
	 <20261216115906.103709-2-paul.cercueil@bootlin.com>
	 <ayLHsgAhslP9q4-G@wunner.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.56.2-0+deb13u1 
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Last-TLS-Session-Version: TLSv1.3

Hi Lukas,

Le mercredi 16 d=C3=A9cembre 2026 =C3=A0 18:17 +0100, Lukas Wunner a =C3=A9=
crit=C2=A0:
> On Wed, Dec 16, 2026 at 12:59:02PM +0100, Paul Cercueil wrote:
> > On some controllers, the Root Port's config space becomes inaccessible
> > (returning 0xffff) while the controller handles a link-down event and
> > resets the port. pciehp_isr() treated this as "no response from device"
> > and returned IRQ_NONE, discarding the DLLSC event. The link-down was
> > never processed and the removed device stayed enumerated.
>=20
> Just wrap the reset of the Root Port in pci_hp_ignore_link_change()
> and pci_hp_unignore_link_change().
>=20
> That should avoid the need for this patch, which seems to invent
> an alternative way to do the same thing.

I don't think that works.

pciehp_reset_slot() already wraps the call to the .reset_root_port callback=
 with
pci_hp_{un}ignore_link_change(), so doing it again inside the callback is n=
ot
needed.

Which also means that I wrote this patch to address the issue I was facing,=
 with
those calls already in place, so they don't prevent it from happening.

Looking at pci_hp_ignore_link_change() it just sets one bit in a mask, whic=
h is
then checked by pciehp_ist(). I guess it works if a spurious pciehp IRQ com=
es
while the root port is in reset, but it does not prevent the case where the=
 root
port is reset while pciehp is active.

Cheers,
-Paul
