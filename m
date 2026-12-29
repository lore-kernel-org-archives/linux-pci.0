Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798546620;
	b=B8w+h7E/V7fx0fefltfg0oImkQ+DKNHN33i+aBjqH9YWFKeXi9TPc+LAx/NKUif/DHOd
	 JRbpagF8dZT70bB/92IP5rbCIw5GtmXZe/bbiUg3P9+seQWBMhY0UW6Ogvj9FLV7hwBcK
	 V1rOwlXxvtyH0jBpNVj/m07FEu31At/V/I94eubmXeaKSnVkVrXJTWgaSw4RwDH8zf7LO
	 sMncr19WQZZOYpFQCXvkooWhX9lze9WO0DBY5zjZLVCGQM35hI6PcRYuFGzzhvLC7G9hO
	 vn8WOfC2g+HfYzU/81cB9pW8Yp4Uz8qqdJw2RqUXWwCTtvhT3uUgT1qHumADyQh7+Bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798546620;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding:In-Reply-To;
	bh=+vPA7a0bGmqgNOGERd9PL89M2Mdf5+KIs+V2Cd0OuUY=;
	b=zaGRmjYIX6tgPYoF8jsKNfpwq90pQByiCj0Pqpq2lBo+qHxiJfz8ov2jb7ZOGfDv0TPa
	 NDSEQQhDoJNC3Fj9o+z/VeY0Ctk9FN2UtmSexLDbn9ifKSlDnjnTcIz9scCezbaK3iUYK
	 fDTohSmAgQj01roBG0mUwFJtTIrcokGtiB17a+JhSX/B7IuGJEilB5gSsPxDkH8ReQStm
	 delJSW1goR6zBKllySuHb2B+Q9WoiuIJJFu2J2S25cNNQgeD6wFc7pr1pSEPeLyifC24F
	 sn0xhLSzC4KzMCf/1VQL0kipJZrB1gHP4NYlAE8fWYkWrCkBD3UnuCeZSdpBE8QkYyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJysx4W4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD379606A31F;
	Tue, 29 Dec 2026 12:17:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=jJysx4W4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E1B471F000DA;
	Tue, 29 Dec 2026 12:16:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798546620;
	bh=+vPA7a0bGmqgNOGERd9PL89M2Mdf5+KIs+V2Cd0OuUY=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=jJysx4W4foae7inDfZ1lcclP4mIlygi0uL3gETk5aoHnClOQLzm8YsxYJoxfauscG
	 NkE9MZnf8LIPtcwKYeKPXAcQLXZbNjr85RPKTJcA+GA1mozs54IsbuEjQKAWnQS7/J
	 e3iNtismkRUSh83n4JYvYj6ZVvL07EmLLcIyqIlHYB6zHsYQjZ2qHRiOwlbTtMNvU+
	 Vt7czirkt4YmZqVnwDOrey0QBioyDtfxhPyFpy5t6EA++qQGi6WCK5Cpg2v+Jgr3n3
	 O5wJOqFudw+wj6w6rMr6bDr0k7CQeWJ5b9D6kEqtmcdQ+up8HTrUQLbn/wgs2uHQxx
	 uJ/g17j7YqXPA==
Date: Tue, 29 Dec 2026 17:46:54 +0530
From: Manivannan Sadhasivam <mani@kernel.org>
To: sashiko-reviews@lists.linux.dev
Cc: Aviv Bakal <avivb@amazon.com>, linux-pci@vger.kernel.org
Subject: Re: [PATCH v4 2/2] PCI: Add quirk to ignore PME from D3 on Amazon
 PCIe switch ports
Message-ID: <azOg_UTTa7oVJhfB@debian>
References: <20261216120436.3025160-1-avivb@amazon.com>
 <20261229072854.2096869-1-avivb@amazon.com>
 <20261229072854.2096869-3-avivb@amazon.com>
 <sashiko-outbox-291256@kernel.org>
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
In-Reply-To: <sashiko-outbox-291256@kernel.org>

On Tue, Dec 29, 2026 at 07:41:54AM +0000, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 4 potential
> issues to consider:
> - [High] PCI: quirk_no_pme_d3() clobbers bridge_d3 false state in final
>   fixup
> - [Medium] PCI: quirk_no_pme_d3() fails to propagate bridge_d3 change
>   upstream
> - [Medium] PCI: quirk_no_pme_d3() runs after pci_acpi_setup() enables
>   wakeup
> - [Medium] PCI: unlocked bitfield and TOCTOU races in quirk_no_pme_d3()

All these issues could be fixed by simply following what we do currently for
handling broken ACS capabilities (see pci_disable_broken_acs_cap()). Call the
quirk directly after reading PME capabilities in pci_pm_init() and let it clear
the broken capabilities:

pci.c
	void pci_pm_init(struct pci_dev *dev)
	{
		...
		pci_read_config_word(dev, pm + PCI_PM_PMC, &pmc);
		pci_disable_broken_pme(dev, &pmc);
		...
	}

quirks.c
	static void pci_disable_broken_pme(struct pci_dev *pdev, u16 *pmc)
	{
		if (dev->vendor != PCI_VENDOR_ID_AMAZON || !pci_is_bridge(dev))
			return;

		*pmc &= ~(PCI_PM_CAP_PME_D3hot | PCI_PM_CAP_PME_D3cold);
	}

- Mani

-- 
மணிவண்ணன் சதாசிவம்
