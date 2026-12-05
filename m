Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796505788;
	b=RMpckFrfK+tASpH0y/wikx7EXsd1zsxvVOsNL5fS2sRxgs3ORATtB9DR7xBTh7xpHGQD
	 EEkmhF4I5wcZkqZ8g7KBDB2GzVGGugPj53FBviTNxCn8hhl+WkCuV5zs604OEbv6YF52a
	 meXylbCjULS0c2z20j3bHgKL/zQagT18QJ6XvZwPg/Rev+SLCRWCMg5sQSGL2+AyhxNpE
	 TRZ0idYxU1CbVzlg18RlDZigGsmz30cbRyif2ps9IemH9mxWnFmb2Gk/vxiqSLOcm+9ep
	 A2dfWlOI3havHMGGeDQkLyulX83y/Hyv5ZT0A+afcT1kWdY1TVNLZVYbKya0MxvSzbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796505788;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qDo+XyOX7XeNlBnkIuGp67YTov2fCVcIaVArAHDHB38=;
	b=k805mhBzRNw38qWb4mO69BBTWn7oyQFkp9cdtLBXSTWYphIXZwIHXlvEo7OnyM9SLL8l
	 OWZ1yPoyE/AouXLt1G9p5xxKBKJ/r3VE9bcycMZCJabgs3VXIsjhemD59MHiRcCTJsZPu
	 oG0AT+khise3J2KvWA5AifuhNfx1zJ6cXR2ihvPZDu2qqf2O4FoPdE9hxUfcDGqxswRB4
	 tHvfZhe+sEYyviXFQuW5HQkvnzWybc8HuohicnaM+d57yG/kFOHWUuWWphygcyOI2G30I
	 XHxXQhMEM0XO67iVODQhXKiDeKVW4B8cg51l++sD+4hKShHegJYKcq3Fk1wlb9sasaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17D8D606A31F;
	Sat,  5 Dec 2026 21:23:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17D8D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id 1ACD434E;
	Sat, 05 Dec 2026 22:22:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id EB8DC606FACF; Sat,  5 Dec 2026 22:22:58 +0100 (CET)
Date: Sat, 5 Dec 2026 22:22:58 +0100
From: Lukas Wunner <lukas@wunner.de>
To: David Matlack <dmatlack@google.com>
Cc: kexec@lists.infradead.org, linux-doc@vger.kernel.org,
	linux-kernel@vger.kernel.org, linux-mm@kvack.org,
	linux-pci@vger.kernel.org, linuxppc-dev@lists.ozlabs.org,
	Alexander Graf <graf@amazon.com>,
	Alex Williamson <alex@shazbot.org>,
	Bjorn Helgaas <bhelgaas@google.com>,
	Jason Gunthorpe <jgg@nvidia.com>, Jonathan Corbet <corbet@lwn.net>,
	Josh Hilke <jrhilke@google.com>,
	Mahesh J Salgaonkar <mahesh@linux.ibm.com>,
	Mike Rapoport <rppt@kernel.org>,
	Oliver O'Halloran <oohall@gmail.com>,
	Pasha Tatashin <pasha.tatashin@soleen.com>,
	Pratyush Yadav <pratyush@kernel.org>,
	Randy Dunlap <rdunlap@infradead.org>,
	Samiullah Khawaja <skhawaja@google.com>,
	Shuah Khan <skhan@linuxfoundation.org>,
	Vipin Sharma <vipinsh@google.com>
Subject: Re: [PATCH v2 04/17] PCI: Save PCIe state in the saved capability
 store
Message-ID: <axSAst7RrbhjpzKg@wunner.de>
References: <20261106004218.604799-1-dmatlack@google.com>
 <20261106004218.604799-5-dmatlack@google.com>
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
In-Reply-To: <20261106004218.604799-5-dmatlack@google.com>

On Fri, Nov 06, 2026 at 12:42:05AM +0000, David Matlack wrote:
> +static void pci_reserve_pcie_state(struct pci_dev *dev)
> +{
> +	unsigned int i;
> +	int rc;
> +
> +	if (!pci_is_pcie(dev))
> +		return;
> +
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		unsigned int off = dev->pcie_cap + pcie_saved_regs[i];
> +
> +		rc = pci_reserve_saved_cap(dev, off, sizeof(u16));
> +		if (rc) {
> +			pci_err(dev, "unable to reserve PCI Express save state (%pe)\n",
> +				ERR_PTR(rc));
> +			return;
> +		}
> +	}
>  }

The code comment in pci_reserve_saved_cap() says that in the
"off + len > PCI_CFG_SPACE_EXP_SIZE" case, the function fails
"silently", but here it fails with an error message?

The other two error cases in pci_reserve_saved_cap() are both
caused by programming errors which result in a WARN splat.
An additional error message probably doesn't add much value.

So maybe get rid of the error message?

> @@ -1873,14 +1891,13 @@ static void pci_restore_pcie_state(struct pci_dev *dev)
>  	 */
>  	pci_bridge_reconfigure_ltr(dev);
>  
> -	cap = (u16 *)&save_state->cap.data[0];
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_RTCTL, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_DEVCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_LNKCTL2, cap[i++]);
> -	pcie_capability_write_word(dev, PCI_EXP_SLTCTL2, cap[i++]);
> +	for (i = 0; i < ARRAY_SIZE(pcie_saved_regs); i++) {
> +		u16 reg = pcie_saved_regs[i];
> +		u16 val;
> +
> +		if (pci_read_saved_cap_word(dev, dev->pcie_cap + reg, &val))
> +			pcie_capability_write_word(dev, reg, val);
> +	}
>  }

The API would be more fun to use if the return value wouldn't have
to be checked, e.g. if the following was possible:

	pcie_capability_write_word(dev, reg,
				   pci_read_saved_cap_word(dev,
							   dev->pcie_cap + reg);

Or alternatively:

	val = pci_read_saved_cap_word(dev, dev->pcie_cap + reg);
	pcie_capability_write_word(dev, reg, val);

Naively, one would assume that the purpose of the if-condition is to
check whether the word has actually been saved before.  But that's
not what the if-condition does.  It once again checks for programming
errors or a nonsensical location of the PCIe Capability.  Perhaps
it's okay to just return 0 in that case and emit a WARN splat
(or fail silently for the nonsensical location).

> +++ b/drivers/pci/quirks.c
> @@ -5561,27 +5556,6 @@ static void quirk_intel_qat_vf_cap(struct pci_dev *pdev)
>  		ret = pci_read_config_dword(pdev, PCI_CFG_SPACE_SIZE, &status);
>  		if ((ret != PCIBIOS_SUCCESSFUL) || (PCI_POSSIBLE_ERROR(status)))
>  			pdev->cfg_size = PCI_CFG_SPACE_SIZE;
> -
> -		if (pci_find_saved_cap(pdev, PCI_CAP_ID_EXP))
> -			return;
> -
> -		/* Save PCIe cap */
> -		state = kzalloc(sizeof(*state) + size, GFP_KERNEL);
> -		if (!state)
> -			return;
> -
> -		state->cap.cap_nr = PCI_CAP_ID_EXP;
> -		state->cap.cap_extended = 0;
> -		state->cap.size = size;
> -		cap = (u16 *)&state->cap.data[0];
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_RTCTL,  &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_DEVCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_LNKCTL2, &cap[i++]);
> -		pcie_capability_read_word(pdev, PCI_EXP_SLTCTL2, &cap[i++]);
> -		hlist_add_head(&state->next, &pdev->saved_cap_space);
>  	}
>  }

Took me a while to understand why these lines are no longer needed
(the explanation is buried in the commit message) but this is a neat
simplification.  Same for the ASPM changes.

Thanks,

Lukas
