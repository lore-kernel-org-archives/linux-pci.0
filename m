Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798316232;
	b=OiO6bERKhQfoAiteFzq1KhOxLzq1/wHyB4JNul5Z495GO0uynpFHQbNuQheEA/EgyzRx
	 LYMqY4lzaD7KrR3Jq2BS9C30eoM9ing3exrPvCUqORc+MS/KKveUm1d2ics5tklk50ekP
	 q+UU100IVsKorze3PSKAdKafkw6deu51Bbq+XSMjxhRytigqI/KYngBhRii7FJuN1mEHH
	 BEOP10ZNyezkXHVqGIo+W12JE/arygIFIqr7tJAMVYGuaXqCE8+jRiudkRcebFYKu7rD4
	 hTk8IopWIQ0ANroKhj+MGh3+WlaFyQTDO56cIKZ86nZPnS2D0WM9YzEUv2PRyhU7HtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798316232;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=QCW7l4xTrwnIpiPvYOwhCeuW8rWSw+lPYZ4326l5RZU=;
	b=RBygBaaH2rtzpUGhEaBbBF6PjrAh92fNeRXn+GR4VRMcK7n60Jp+5TDvteuZyc7hjYZR
	 J+WnvLHGqKXKkBJs27Vd0m1QbR0ue9W9ltJSLGRigzZGNDDt4kanYKciMlgwMm26kvsDy
	 GtWqkixQRjaZprgY3RTuHjs9ybnrPMdYj/zZ62TPNot6WaUiqddXP1gN2x/twbNRO7IMH
	 Anwf7pFsQM/uQQcq5khBj1yPYn20bej8LTvPK/jmnkVzwsUaJN1GkdVF3zcwj6EEtl4ha
	 0OiijvwLwwk14MlA0DkwOM3cBICx8T+Nq7FMjjmNwayCgJXmY7wavLzsbabeLGgaVaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1F62606A31A;
	Sat, 26 Dec 2026 20:17:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1F62606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 8A9A310DCF;
	Sat, 26 Dec 2026 21:17:02 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 765546078B58; Sat, 26 Dec 2026 21:17:02 +0100 (CET)
Date: Sat, 26 Dec 2026 21:17:02 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Mario Limonciello <superm1@kernel.org>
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
Message-ID: <azAgvgYnbhkSU4O6@wunner.de>
References: <20261223-amd-usb4-rp-no-msi-v1-0-edf94f443358@kernel.org>
 <ay-2EMZER3XrMPGh@wunner.de>
 <112a154e-413e-4797-ad95-4a924f9f7cd6@kernel.org>
X-Mailing-List: linux-pci@vger.kernel.org
List-Id: <linux-pci.vger.kernel.org>
List-Post: <mailto:linux-pci@vger.kernel.org>
List-Help: <mailto:linux-pci+help@vger.kernel.org>
List-Subscribe: <mailto:linux-pci+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-pci+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-pci+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <112a154e-413e-4797-ad95-4a924f9f7cd6@kernel.org>

On Sat, Dec 26, 2026 at 01:23:03PM -0600, Mario Limonciello wrote:
> On 12/26/26 6:41 AM, Lukas Wunner wrote:
> > dpc_enable():
> > 
> > 	pci_read_config_word(pdev, dpc + PCI_EXP_DPC_CTL, &ctl);
> > 	ctl &= ~PCI_EXP_DPC_CTL_EN_MASK;
> > 	ctl |= PCI_EXP_DPC_CTL_EN_FATAL | PCI_EXP_DPC_CTL_INT_EN;   <---
> > 	pci_write_config_word(pdev, dpc + PCI_EXP_DPC_CTL, ctl);
> 
> On enable fatal and non-fatal are both cleared and then fatal is set. On
> disable it never sets non-fatal, but it also never clears it - it only
> clears EN_FATAL | INT_EN. So the non-fatal bit is left in whatever state it
> was in before the call.

dpc_disable() is called on suspend and remove.  The driver core guarantees
that dpc_enable() was called beforehand by resume or probe.  So the
Non-Fatal bit can safely be assumed to be clear.

> I don't have evidence to prove it at the moment this is the cause, but a
> guess could be an interplay with pci_save_dpc_state() and
> pci_restore_dpc_state().
> 
> Suspend sequence:
> 
> pci_save_state() → pci_save_dpc_state() snapshots the entire DPC CTL word —
> including whatever EN_NONFATAL value firmware left behind.
> dpc_suspend() → dpc_disable() clears only EN_FATAL | INT_EN.

That should never happen:  "after control is transferred to the operating
system, firmware must not modify any registers in the Downstream Port
Containment Extended Capability Structure" (PCI Firmware r3.3 sec 4.5.1
table 4-6 bit 7).

If this is indeed what happens, you need to complain to the vendor
to provide a rectified BIOS.  A kernel patch isn't the right approach.

Thanks,

Lukas
