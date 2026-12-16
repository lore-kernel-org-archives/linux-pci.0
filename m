Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.78.233
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417662;
	b=qlsc/0Dqu/Cstk65Sijz5nJPi7poL0pNp6H+nZZbjF7w4k4sK1VupPjUvZ8Q8BiaRTcJ
	 gd8/LJDzwOctLVxFxe5daye64/hv2H9BmSxueLbB9jv+cIaUuPsmWQctTpJgST5sLdNiS
	 EA5lwhBkLfyuquwUP3NHHCaixbQJZQuRdCR72G3uSfDIwrD/Nzv89l9oLgWKn2nO2E+xG
	 9cgstfMjB0YVHWKIZ2YMLaQeCsBgTX4pwixeNUNL1oy+CAYix2e2crtpEtaBQPaVxm98a
	 ZfjvCrsvZr6qud4YcRDLyYE3JVRQFx5gaz1zTpx8x6isDjTjK4RM9oiKYKq97MWi+qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417662;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Ie9gqjhyhjXouUUzLouu/ujpBJh42u1SBQ5qAlD3/EI=;
	b=uaWlLpVqBIQlFGqdO29Ioy8kyoJ5Mw7lxYS+veGlMJetGJqFNbLZp6wZQT5s+SoIiKJK
	 Hq9Q+B0k+C0QuRvv+OOMsBQnpIWqH6ghyMcMIxGUX1Cl/I8LTbvNjNIZto405Up7yZoHc
	 Ow6Ev4D3DUZjpjpmUktgxM3TF9/FonNCNwd2PT6wl6V5kAKKbCizqWsoTPGEbHZkp/EFJ
	 88huAD2IW5o8uCPrD5VVnkFUwVnvfUEdnH9OVUXjAB8x9cPLHCUUTpT/xTACM/QtWE9Pi
	 s0yKuEL48x/HGf+Dqgxp8eb2L0ph9IKAgb8oJozS75W9JjSYP+zPfS/OgbfKQ4OGM2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.78.233
Received: from mailout2.hostsharing.net (mailout2.hostsharing.net [83.223.78.233])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCA27606A32D;
	Wed, 16 Dec 2026 10:41:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DCA27606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [83.223.95.28])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout2.hostsharing.net (Postfix) with ESMTPS id CBC9210E4F;
	Wed, 16 Dec 2026 11:40:59 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id B6E46603E03F; Wed, 16 Dec 2026 11:40:59 +0100 (CET)
Date: Wed, 16 Dec 2026 11:40:59 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/EDR: Don't take all-ones DPC Status for a DPC trigger
Message-ID: <ayJqu5Ig2vGwvASz@wunner.de>
References: <20261216040920.1059964-2-rathodpriyank@google.com>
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
In-Reply-To: <20261216040920.1059964-2-rathodpriyank@google.com>

On Wed, Dec 16, 2026 at 04:09:21AM +0000, Priyank Rathod wrote:
> edr_handle_event() checks DPC Trigger Status of the Port that firmware
> located, but a config read returning all ones, e.g. because a Port
> above is contained or the Port is gone, has that bit set as well.  EDR
> then runs error recovery for a Port it cannot access: dpc_reset_link()
> cannot release it, and the devices below are marked permanently failed
> even if the containment above is released later.

PCIe r7.1 sec 7.9.14.4 says that the DPC Trigger Status bit is sticky.
So after containment above is released later, it seems necessary to
release the port in question as well.  Which means we'd need to wait
for the port above to be released before proceeding.  A mere check
for an "all ones" response would be insufficient.

Are you actually observing this situation in practice and did this
patch help (how?) or did you simply notice that it *could* happen
and felt that checking for "all ones" might be useful?

Thanks,

Lukas
