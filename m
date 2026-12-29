Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798543087;
	b=T9FCSeIw8JBdlidKNXR5GQGL0RoB4coVqKsqAJpiWZ4JwX39A/wq9XDcL3KwNlIamyvm
	 M8T2fwZXQ96sQEmdzTfU4HIle4sA3nco7p1ZAIbLe3+ZAnIg1R56JX7tQmKQvpvM/Gz6t
	 DhvZdzvqyuAKE8JtkpmaMKVyQGAB5l5oaBRaSb0V/fg+Yu0ieVswLvadbGNtxdTkxnNc9
	 GJAHQIFUu+Ww/cYDnpkW+CQGxYtWZg9/7Yl8LvGGTsgYJUYaeaNL2Ifl1BDDIj7n1b1YC
	 xlIaaupSgBm1wwNrHu1hT6JvQuRyhHbM8PY/6ieqwZwzduRCJtx75CNVLSapH37VGbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798543087;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=4BLJO9Y7FhIChb89mcgCF7z/mpn+t6yqhYzU50fowco=;
	b=AB1HdalasOSpvQ4beGz2smaSfJFyVPw6zkG0VQcAtFEA5PgbL3BUFnhjvu5AYW/qMTQo
	 STSLZGeZoS073xipwI6GNGwq5XJTR3ZzhAQcULDdFD9U7cmJLjLUlUeusrkSXa7aBKKR3
	 +gx1myA1Y7Ct/JeUe/oqcQwksa3CBNWmXPeZ4tTSC/pUBZYH8yedv3JHWBS6AKkp5ucwc
	 C8pIGJVM7R1C/nsloxMyfnutbBgEkQn0vB/Y45AiVMg7jtvjd0nJBBkEsFW8LrxL/aptA
	 nSa7OQKxaTTv+i2kYaO/oFZf2Tn8i5jDxD/yW2dpEZXk9wQfhHqUOt6p9nKA5dMQL7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E1A6D606A31F;
	Tue, 29 Dec 2026 11:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E1A6D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id B50D6F61;
	Tue, 29 Dec 2026 12:17:56 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 947B16047DFD; Tue, 29 Dec 2026 12:17:56 +0100 (CET)
Date: Tue, 29 Dec 2026 12:17:56 +0100
From: Lukas Wunner <lukas@wunner.de>
To: "Mario Limonciello (AMD)" <superm1@kernel.org>
Cc: Bjorn Helgaas <bhelgaas@google.com>, westeri@kernel.org,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-pci@vger.kernel.org,
	linux-usb@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH v3 2/3] PCI/PME: Allow quirks to disable PME interrupts
 while suspended
Message-ID: <azOW5OYA3l3Qord1@wunner.de>
References: <20261228-amd-usb4-rp-no-msi-v3-0-d97ed5239f2a@kernel.org>
 <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>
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
In-Reply-To: <20261228-amd-usb4-rp-no-msi-v3-2-d97ed5239f2a@kernel.org>

On Mon, Dec 28, 2026 at 03:44:34PM -0600, Mario Limonciello (AMD) wrote:
> Add a per-device no_d3_pme_irq flag to struct pci_dev and runtime PM
> callbacks to pcie_pme_driver so PCI quirks can keep native PCIe PME
> enabled while a Root Port is in D0 (preserving in-band PM_PME handling
> from downstream devices) while disabling PMEIE and clearing
> PCI_EXP_RTSTA_PME across runtime suspend and system suspend.
[...]
>  drivers/pci/pci-driver.c   |   8 +-
>  drivers/pci/pci.c          |   2 +-
>  drivers/pci/pci.h          |   1 +
>  drivers/pci/pcie/pme.c     | 198 ++++++++++++++++++++++++++++++++++++++++-----
>  drivers/pci/pcie/portdrv.c |   9 +++
>  drivers/pci/pcie/portdrv.h |   3 +
>  include/linux/pci.h        |   1 +
>  7 files changed, 202 insertions(+), 20 deletions(-)

192 additional LoC?  This looks extremely intrusive for a quirk.
If you have the need to change registers on suspend and resume,
you can always use a suspend_late / resume_early fixup.  Have you
considered that as an alternative to adding another flag to struct
pci_dev?

Thanks,

Lukas
