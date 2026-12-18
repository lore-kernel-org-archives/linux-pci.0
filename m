Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.171.202.116
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797590657;
	b=d4b0cP+els4qZ9rm5BTcQFRBO9MRS4KAgTJvM6wvekQ/q8i+CSv60jXKsye5b2MBHuli
	 BTkefDcc7FVMAkhfw0zoH/kEwgqDivOMu+uEEDUeJUCC8RJAnqozlj8VcACFETEeFDCkx
	 vukyQGnE/beJZWyA+YdDgXjolDXpDAH3IQH+vfF6wFxA0wKr2X7vRq8V77ki4NTRMsVCm
	 1VO1XX4mE9aDQzOvT1TPiig24aKCheIygAyyMXVpz92FZmIvEnJR0re+PseuzIZmQ5Xn+
	 pmXX1WAmRv8aL5PJK2hsNPmmgNsNlmh2kDhe6UyTK8yfTjyI7cmXxeOnrajUR2dRwcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797590657;
	h=DMARC-Filter:Received:Received:Received:DKIM-Signature:Message-ID:
	 Subject:From:To:Cc:Date:In-Reply-To:References:Content-Type:
	 Content-Transfer-Encoding:User-Agent:MIME-Version:
	 X-Last-TLS-Session-Version;
	bh=pzS0eYYaO95/0p059EOKhLk5brDL0MTPZjWwZ7xnB0Q=;
	b=p7Adcw2FWwKYGHKRUmhmvQx3oH46GEX/3x0GajWrGG1Km7EDT+xqRzVCYXQCNaze2kkn
	 NCrr+YzgOqddDNG2YoKEb5jReaKrBCPvQUZXI5sKzhuWG4SWauG7hdxkEUnlgCS9zvc/S
	 qqYgfIIirx7hxGfTf2nWjOs3brFqWgPSGVKRI/cm8zBxxsOqk4VXD6opuJHw8j8UN4MwK
	 6S2Z8t5u4DdaqexbvANPDz/4ce1561P25OFssg/unDAuwwMB4++lPxyB26SRNjSiGsmvF
	 QWJOunYGERU9l2GNG8cZ8ZVZBWlgd7sZ1yUp1h8DFfegW5BbHu9C6ogk3LoMeS9j2tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bootlin.com;
	spf=pass smtp.mailfrom=bootlin.com;
	dkim=pass header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Tug3nnyW;
	arc=none smtp.remote-ip=185.171.202.116
Received: from smtpout-04.galae.net (smtpout-04.galae.net [185.171.202.116])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5735A606A68D
	for <linux-pci@vger.kernel.org>; Fri, 18 Dec 2026 10:44:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5735A606A68D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=bootlin.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bootlin.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bootlin.com header.i=@bootlin.com header.a=rsa-sha256 header.s=dkim header.b=Tug3nnyW
Received: from smtpout-01.galae.net (smtpout-01.galae.net [212.83.139.233])
	by smtpout-04.galae.net (Postfix) with ESMTPS id 4BCF9C072B9;
	Fri, 18 Dec 2026 10:44:32 +0000 (UTC)
Received: from mail.galae.net (mail.galae.net [212.83.136.155])
	by smtpout-01.galae.net (Postfix) with ESMTPS id 589FA6054E;
	Fri, 18 Dec 2026 10:44:14 +0000 (UTC)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id 1C3F2103C1EA0;
	Fri, 18 Dec 2026 11:44:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=bootlin.com; s=dkim;
	t=1797590649; h=from:subject:date:message-id:to:cc:mime-version:content-type:
	 content-transfer-encoding:in-reply-to:references;
	bh=pzS0eYYaO95/0p059EOKhLk5brDL0MTPZjWwZ7xnB0Q=;
	b=Tug3nnyW6Qnok+kwr+Jfv+O/L6Jf31HSIf+Bqwgs0Zbg4XNB55TOzVyRGcoSCCqIdeteRT
	Zkj3OBBGVDFn4/+Uf0q6m9VHIyx3Cdc8G96dcc1tfqev+Ix8qJM2CsU43QD8rA4CDbqrMU
	g1a9rxYn4WIT6Juk1EBeB/86A8ThAnHYkWTqrtLv9wtk6vXEegd/BOK/f0FXvhxyxhHXcD
	7vrIQxJBNVsRumpiNM8qeUrYoppJeLoAjiqhWxPav5xByMz6BZnin2a5zTsUmoGtZ1iCOX
	hXAu2ln86fJh1thPAfIvOn+0qfXOH/wgZHcU/c1TBsleH4qq7sZ8CLPypehWdw==
Message-ID: <8399cfc26ef64300fca462fce0f2a6587406dcbf.camel@bootlin.com>
Subject: Re: [PATCH 2/4] PCI: pciehp: Re-enable notifications after slot
 reset
From: Paul Cercueil <paul.cercueil@bootlin.com>
To: Lukas Wunner <lukas@wunner.de>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Ilpo =?ISO-8859-1?Q?J=E4rvinen?=	
 <ilpo.jarvinen@linux.intel.com>, linux-pci@vger.kernel.org, Thomas
 Petazzoni	 <thomas.petazzoni@bootlin.com>, gregory.clement@bootlin.com, 
	maxime.chevallier@bootlin.com, thomas.richard@bootlin.com, Rosen Penev	
 <rosenp@gmail.com>
Date: Fri, 18 Dec 2026 11:44:03 +0100
In-Reply-To: <ayLMYRfudi3j_iwN@wunner.de>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
	 <20261216115906.103709-3-paul.cercueil@bootlin.com>
	 <ayLMYRfudi3j_iwN@wunner.de>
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

[+Cc: Rosen]

Hi Lukas,

Le mercredi 16 d=C3=A9cembre 2026 =C3=A0 18:37 +0100, Lukas Wunner a =C3=A9=
crit=C2=A0:
> On Wed, Dec 16, 2026 at 12:59:03PM +0100, Paul Cercueil wrote:
> > pci_restore_state() after a Root Port reset can restore a stale Slot
> > Control value captured while hotplug interrupts were disabled, for
> > example during runtime suspend.=C2=A0 Unlike pciehp_resume(), the slot =
reset
> > path did not re-apply the notification enables, so subsequent hotplug
> > events such as card insertion were never signaled.
> >=20
> > Re-apply the notification enables after the secondary bus reset, before
> > unignoring link changes.
>=20
> There is a patch pending which calls pci_save_state() prior to
> invocation of ->reset_root_port():
>=20
> https://lore.kernel.org/r/20261210234128.373447-2-rosenp@gmail.com/
>=20
> Does it fix the issue you're seeing?=C2=A0 If it does, could you work
> together with the patch submitter to get it upstream?

I tested it fully expecting that it would, however it does not fix my issue=
:
with my own patch reverted and Rosen's patch in place, doing a unplug + hot=
plug,
the PCIe card goes away but does not appear again (dmesg stays silent) when
plugging it back on.

Cheers,
-Paul
