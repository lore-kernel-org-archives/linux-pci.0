Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796148099;
	b=hh/RwksksCVAeuJDEa5aDkPY0YIldjAMRJnQDQ188dQI9Kha3mDHzbDrG+KveN8AQczk
	 XbVldcZ1aUL/NtlsqbeZ3G4SkYJSSNfP3qsL84Jd6PAIeei4X5nou/ebqnX0J3OPFT8vZ
	 UAHezY20I6zrqKawUd5p7UBRxVQF9hguxm6VxGdxLxJ0ezIUgO26P88PNmm/fpeyDLB4C
	 /XmOhMlKQ1IYkhsxZX+JpJDgKXrC/oEyVIX4s/evw3YB5h2oDC4b1iy1Y6yT5O51UXm+v
	 Ez+JTREOhYTfE96/L1gE4nrvYU2NzNDjADqGqVSHgLRIn630y1Ch8Y48vhycHyeGWgw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796148099;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=dTahpA8c6QuEP5GNFjcj5OYtLs2XhRr5Pmp9mTtn5h0=;
	b=LnVOzfBMqzEJmSBfCcOG6jwyMjyde8hDLJi5EsmoKm0Br1L+9Ridfvz19iBrBJspcu9z
	 4Y8qCOiHCO1u1Xi3CXy5jGMuogPvKc19G4C2QzKm1Cp2oaqLHQb1E34ZB+SP7JfVqaPD2
	 IW1QQ//Jdv/vM7jbt6ckDnyE8htpyIZm2Aq642PqonEEcPh60gYQU8Mt1AAyRxPYp7HHU
	 bcsXDyXkbFKXyc/0oRIVW00rmu0Gx6AJGNH/s0BQ+91IzPPhJUMlWKCkO69QsWhZx01yw
	 2maV9S/WMfdV2RkdDoLo26u3j5qLW6+i926XCVvg33PxyhXVEyH1tQ2wy9EvOJf/M3Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE97606A320
	for <linux-pci@vger.kernel.org>; Tue,  1 Dec 2026 18:01:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CAE97606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id AFAA0C25;
	Tue, 01 Dec 2026 19:01:29 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 83092602178B; Tue,  1 Dec 2026 19:01:29 +0100 (CET)
Date: Tue, 1 Dec 2026 19:01:29 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Thomas Belway <thomas@belway.ca>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	regressions@lists.linux.dev
Subject: Re: [REGRESSION] v7.3: boot hang in PCI enumeration on AMD EPYC
 Rome, with pcie_ports=native (ANFE unmask on 1022:148a?)
Message-ID: <aw8LeULYb4w3CXzd@wunner.de>
References: <a138596b-9ff2-4484-abd1-9c4784f0a106@belway.ca>
 <aw6pM41ZRPDSqHfi@wunner.de>
 <d3y8iYKLUkXhUZOqYU6TSo8cGFQ16giDP20qvY9kiaCMRyknFpTm35qLO6nPQxkdKgY2wOYBV3N4rjNxyg9j22imqmDTFrYoBnNrVoZQBPY=@belway.ca>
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
In-Reply-To: <d3y8iYKLUkXhUZOqYU6TSo8cGFQ16giDP20qvY9kiaCMRyknFpTm35qLO6nPQxkdKgY2wOYBV3N4rjNxyg9j22imqmDTFrYoBnNrVoZQBPY=@belway.ca>

On Tue, Dec 01, 2026 at 05:45:42PM +0000, Thomas Belway wrote:
> Wow, thanks for the reply! Not only did I test the patch to prove it
> doesn't solve the problem, proving your theory becaues it went past
> c9:00.0 but hangs at the next function c9:00.2... But I found that the
> AER reporting option was under the NBIO tree - so I missed it when I
> configured this bios. Setting this, the issue no longer occurs.

Thanks a lot, good to hear that the problem is resolved!
Let us know if you do come across other issues.

#regzbot invalid: Resolved by enabling native AER in BIOS
