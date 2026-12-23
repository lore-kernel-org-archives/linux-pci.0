Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798023255;
	b=y5VMjcYkT3TJWcrc9t2LxOnZIToaAxEUA9HZgD4iiE0OIutCauD94eWNNW7JuScnrAjE
	 PqvZ2qEDbm++Pj1ii45jTARf+FO6ip3gCt6OTu4PWuQd2JfY0St5+uPDzO576LRzXrLH0
	 SCeKHfXJ0MgKPRwpRW+d5eHLRBPReUc0Bs5P2AFYDgn8N0KInpx1dCCHmix5UUve19Ijx
	 h1R3qwCpQlWVWQOtT8h68eGEolgdwN9tcFpCsY5c3qkbaWzxGaxe2Q9AlpfbL13wgy+K5
	 r5jpQLu8H9V6jOE3kMkU/Wli1ZCp2Xfr4w9E7eQ7eaPgjv3MlTBCV862KDacjhsLbWQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798023255;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=rN4w20NG5vC2n/zaD8/MajNBPbIVve6eHUENPVX3DnE=;
	b=hqY2SMwV15b8oPIF+S3eS3crIbKhTT+cGr9SI5Qzkkb2BX7d/dewjhSmYrUuk3G0Wulg
	 /v7oQdX00KSkvZ6YzA5Ap2aDWuHSpJHeM7moYMEwwRsHUcfEUrLqScMzYJeqGQqyCEil3
	 Ond/YIRS7CkBb8/B0CNrxY7YmXCtKmNnRki7K8mUr3SEPbdrsbDIXp/je++kvaosTygYD
	 cmRQnIvjblhhU9/u9E1EIb90+bfxbN10EUHNsBbPQEwwku8GdrFCDM+1fIBvZQ97SWB6p
	 u/wGxCdjQqKXo7nx0JPJNsFcQ/sOeLWY4TKPkcB3q43eeP8y/a63vKhOD0oZcjhHR+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 668D7606A31A;
	Wed, 23 Dec 2026 10:54:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 668D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id 44BD910EE8;
	Wed, 23 Dec 2026 11:54:06 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 33A0F600B00C; Wed, 23 Dec 2026 11:54:06 +0100 (CET)
Date: Wed, 23 Dec 2026 11:54:06 +0100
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
	"Mario Limonciello (AMD)" <superm1@kernel.org>,
	Freeman Z <SHD-ISAC@outlook.com>
Subject: Re: [PATCH 3/3] x86/PCI: Disable native PME on AMD USB4 tunneled
 Root Ports
Message-ID: <ayuoTvkr_eaYyPqg@wunner.de>
References: <20261222-amd-usb4-rp-no-msi-v1-0-2edac94e0a1d@amd.com>
 <20261222-amd-usb4-rp-no-msi-v1-3-2edac94e0a1d@amd.com>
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
In-Reply-To: <20261222-amd-usb4-rp-no-msi-v1-3-2edac94e0a1d@amd.com>

On Tue, Dec 22, 2026 at 11:06:47AM -0600, Mario Limonciello wrote:
> +	nhi = to_pci_dev(nhi_dev);
> +	if (nhi->vendor != PCI_VENDOR_ID_AMD ||
> +	    nhi->class != PCI_CLASS_SERIAL_USB_USB4)
> +		return;
> +
> +	pdev->no_native_pme = 1;
> +	pci_info(pdev, "Disabling native PME for AMD USB4 tunneled root port\n");
> +}
> +DECLARE_PCI_FIXUP_CLASS_FINAL(PCI_VENDOR_ID_AMD, PCI_ANY_ID,
> +			      PCI_CLASS_BRIDGE_PCI, 8,
> +			      quirk_amd_usb4_rp_no_native_pme);

Instead of applying the quirk to any bridge, why not apply it to the NHI?
Also, can this be #ifdef'ed to CONFIG_ACPI?

Thanks,

Lukas
