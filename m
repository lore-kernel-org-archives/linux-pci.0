Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797441462;
	b=19s5fnZ9nAemV+8cHuDrbb8hdJ00N8atJPm7ej17ToudiyU7Y0gm3/R/DlMFEhBx1yr3
	 hsTSfYZJ9bgmooYKO3kcTvylt5vNnxIo/zZpRcQL8mn3h5SQaBp2Qxlk7zYczlUGbDOUj
	 D/VQD1TBq88GZUAzba7uFe/J+leDfpQ9/viNGL2EXseWowV3qQsDHRom4BSiIGAEdKbup
	 TbWYAdur8YKLGMlyI8iUh878KxSdtiuBgdQ/ljkDVIZ7h5lAtYXvcluJ+ZTLXWWpZGFBD
	 ikiUchMa3w48T+NlOCZovXg5QP3RUhp9JSna35SmQ4+q0WQYMHmZ0PM6q15gAIVXJUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797441462;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=E83E86UvqVv9C32gPmkr0SuFBaELR9uRCytQjdMEEoM=;
	b=PWtqYUwADk6wnTVk3rhnKHXJjTRsb8+kVfnepgZRzOiNMbu1rlZh8VORhaDUtiv7DcVC
	 YoEFKdLvTvEbrVmqrYDjpDhXFCD5jP/L2WGDdbzveJtV1rkH6RZArE19zFgrLfHrDYtHY
	 Ha5hS1K8Ml2SCkmlEzzVUJWTPvq/OFRB/pu6hacazyBaEefmDhkQaGmIfugzgr8gAgF+w
	 KdfpRWTPLXPdCpDL12Bwf0iJQalePskf0QYWU33AJhZTpN9czvRAzIQaK41zMj4YUs5pp
	 jBPVWRVgikZdg9TgmdWHZyCi+GWTpZjvd3IJCuG9Ix7v+w1Kj14NiEqdRULS7qgKasw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5586606A33B
	for <linux-pci@vger.kernel.org>; Wed, 16 Dec 2026 17:17:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5586606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 60C6B10605;
	Wed, 16 Dec 2026 18:17:38 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 490AC603E03F; Wed, 16 Dec 2026 18:17:38 +0100 (CET)
Date: Wed, 16 Dec 2026 18:17:38 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Paul Cercueil <paul.cercueil@bootlin.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Ilpo =?iso-8859-1?Q?J=E4rvinen?= <ilpo.jarvinen@linux.intel.com>,
	linux-pci@vger.kernel.org,
	Thomas Petazzoni <thomas.petazzoni@bootlin.com>,
	gregory.clement@bootlin.com, maxime.chevallier@bootlin.com,
	thomas.richard@bootlin.com
Subject: Re: [PATCH 1/4] PCI: pciehp: Handle hotplug ports that are
 temporarily inaccessible
Message-ID: <ayLHsgAhslP9q4-G@wunner.de>
References: <20261216115906.103709-1-paul.cercueil@bootlin.com>
 <20261216115906.103709-2-paul.cercueil@bootlin.com>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261216115906.103709-2-paul.cercueil@bootlin.com>

On Wed, Dec 16, 2026 at 12:59:02PM +0100, Paul Cercueil wrote:
> On some controllers, the Root Port's config space becomes inaccessible
> (returning 0xffff) while the controller handles a link-down event and
> resets the port. pciehp_isr() treated this as "no response from device"
> and returned IRQ_NONE, discarding the DLLSC event. The link-down was
> never processed and the removed device stayed enumerated.

Just wrap the reset of the Root Port in pci_hp_ignore_link_change()
and pci_hp_unignore_link_change().

That should avoid the need for this patch, which seems to invent
an alternative way to do the same thing.

Thanks,

Lukas
