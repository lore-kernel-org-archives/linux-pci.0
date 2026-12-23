Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023149;
	b=DeWphUHJa5f9QlAK54Ws7ay9TdVQ1X/oJripUmFGcRtp06dUC4+9pq0UbyLV1co37uem
	 WL9O7g25NdRwGT/ZEw/AJhxbEkeWqvthBKamo6nT6C2kzqwVxCNI3J6jyEzmLI6WnBr0p
	 HWrC6vaFE2NympbBwO7uR0s303lK/k6ZWi2aKB1/Md+jVnxpBV9uU4R/WW57Zq0OAiH9H
	 lYCD1R6TvCwtPN42abF8jHH/oWWJ8jAdh3fHkPn9YWPeuWe+WanvAeNxUGsRtRH4CPh2m
	 4ht/A3lZb7ut3ONx4FCOT9w+rht5zwRbhoIHHfcdxA8XnZovjr2ZDbYdv9FfsRQJYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023149;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=lzxvu7mwlEP4XHCib/a7wcXSnKlMZFSrRdtSeo3q+8w=;
	b=06dfRCK/YP0Gc3ojkSbdk2OsPukmS1d52nt3WJdVgYCTSax3IjlAmvZ/9aJA7ShSMyHJ
	 6tnwg631T8MkrZu90AwVrTivhkg6r01v/VeMNXwq3QeQUhmwAtEPxuzQEGF95c36krhfB
	 QkWg+XHPcYvDtj0cjuTI9h+HOlwhSopDQDXpohixNOLgKeHVV8+z3AEGm+bGQxeWry5GJ
	 7tOG4pGlz7e4t9l53qaKX5KTemlYgAiOdD77N6lHe95nOQOBb6Jf+S2yGcmZ6Amsdx2d6
	 nGGAXIw+ocy7OI0FrAv7HVDqm1V1JEijBEfmVQuhT4sG3NQASuLgkxz4FkGvqammg1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0728606A31A;
	Wed, 23 Dec 2026 10:52:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B0728606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id 9EF82B90;
	Wed, 23 Dec 2026 11:52:18 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 7848F600B00C; Wed, 23 Dec 2026 11:52:18 +0100 (CET)
Date: Wed, 23 Dec 2026 11:52:18 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Mario Limonciello <mario.limonciello@amd.com>
Cc: Mika Westerberg <westeri@kernel.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Andreas Noever <andreas.noever@gmail.com>,
	Yehezkel Bernat <YehezkelShB@gmail.com>,
	Thomas Gleixner <tglx@kernel.org>, Ingo Molnar <mingo@redhat.com>,
	Borislav Petkov <bp@alien8.de>,
	Dave Hansen <dave.hansen@linux.intel.com>, x86@kernel.org,
	"H. Peter Anvin" <hpa@zytor.com>, linux-usb@vger.kernel.org,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org,
	"S, Sanath" <Sanath.S@amd.com>,
	"Natikar, Basavaraj" <Basavaraj.Natikar@amd.com>,
	"Mario Limonciello (AMD)" <superm1@kernel.org>
Subject: Re: [PATCH 2/3] PCI/portdrv: Allow quirks to disable native PME per
 device
Message-ID: <ayun4pfhXMcZKZ7c@wunner.de>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
 <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>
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
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-2-2edac94e0a1d@amd.com>

On Tue, Dec 22, 2026 at 11:06:46AM -0600, Mario Limonciello wrote:
> Add pci_dev.no_native_pme so a quirk can keep portdrv from binding the PME
> service to a Root Port or RCEC even though the platform granted native PME
> control.

Could this be solved by just clearing the D3hot/D3cold bits in
struct pci_dev's pme_support field from a final fixup?

There's some precedent for that, see pci_fixup_amd_ehci_pme(),
amd_rp_pme_suspend() / amd_rp_pme_resume().

It would avoid the need for yet another flag in struct pci_dev.

Thanks,

Lukas
