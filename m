Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798288923;
	b=SX02dOfDKhcZvMwfxvdY9H2rHxIDanIsJjnOthie8j5/GK73zT7NeX53V+27s7xFV3Bf
	 b4JBmVp2Ih8q0VxvIfmelS16qP8XIxtKusBOnW2t2jlwArvcTy+vv5RYuIKRKJp88YEIa
	 e2/6SrsyMmaUaM/DuKvQGEFsyG9THz6KFlNme3d1SwBqa75UhWl1NBhX0oqjqUwisJnPD
	 nqVrxnJarNF2kc7Ftxryl0hvVA4QtJzcuJi73+vZsQt4ID66u+/zal2cojRQ9V2b0n+4/
	 RxLYLlQVHjHyBAuZlfWaCuOJWBbZ1tklF01yamOpiiNeXpIANdIOPOJCX0J0K+fWZlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798288923;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=/jkIKbgx2qpZtMw4Y3DiKc0azwz+M3XUHyUrpdu1ZAs=;
	b=vCJ7RDsEIKj0/O5bt7gzFwTh932vFElju09dbY7ItGw4u57zhI+FTXPMFhQh3UHXCP6V
	 yqrfL/CP6h44DaXReUwx9qKFuLkvbwQpWzMLfaXSqhi+xMe0OmpJjZRQMHPoItMo2NvdW
	 nhnmgnamxygdSWULcSLvuC2Cwf9ThBG+DBYQrYHaLYxC48A/J6qbGOMtcBeWFnlJzJKHe
	 utkTYbVaGNhUwvnjkGneJYaLd2Pg+JvOF/V9yER3eLE01kPKg9+TF5kdNY6rZpM4ufjiu
	 T8om1qZnF8FYfA2Hs4t2Gr/5A21UKzKcBKlrll1puNyOTpYP2jQHZ1nBMAgK0GGtUyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59EE2606A31A;
	Sat, 26 Dec 2026 12:42:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59EE2606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id D4805365;
	Sat, 26 Dec 2026 13:41:52 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id BBF2F6033ECA; Sat, 26 Dec 2026 13:41:52 +0100 (CET)
Date: Sat, 26 Dec 2026 13:41:52 +0100
From: Lukas Wunner <lukas@wunner.de>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org,
	Freeman Z <SHD-ISAC@outlook.com>, Aico <igotmysoul@gmail.com>,
	Marco Sousa <marcomsousa@gmail.com>,
	Joe Curzone <jcurzone@gmail.com>
Subject: Re: [PATCH 0/2] PCI: Disable PME IRQ in D3 on AMD USB4 tunneled Root
 Ports
Message-ID: <ay-2EMZER3XrMPGh@wunner.de>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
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
In-Reply-To: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>

On Wed, Dec 23, 2026 at 07:53:02AM -0600, Mario Limonciello (AMD) wrote:
> On some AMD platforms, a runtime-suspended Root Port used for USB4 PCIe
> tunneling cannot deliver its own PME as an MSI: the platform returns
> Unsupported Request for the MSI write while the Root Port is in D3hot.  The
> UR triggers DPC, which disables the tunneled link, so a device hot-plugged
> in this state never enumerates.

Huh?  Why does the UR trigger DPC?

Unsupported Request Error Severity defaults to 0 (Non-Fatal) per PCIe r7.1
sec 7.8.4.4.  The DPC port service driver configures DPC to trigger only
on Fatal Errors, see dpc_enable():

	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
	ctl &= ~PCI_EXP_DPC_CTL_EN_MASK;
	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;   <---
	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);

So the narrative above doesn't look right, DPC should not trigger
in this situation.

Thanks,

Lukas
