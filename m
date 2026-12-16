Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797417787;
	b=sL5oS++78pl5j2rSH10Y88sy/E0ji6Q+2unmVFmTRN5P12j+YPqlw+KT0RgrGQ6M6ZbN
	 1tQoqFAkWpyLAnDM7eRrYASBB5gcoQwUyuZZBN51fMdQV/BTNvztd0ocPWqbhHph8/2Oe
	 z4dHudKPHQpBa0iGReF0Kk7zPETIzADSbRmN9TNnhUWfE/BVFVeZJkaoyUsk3GoaFjMXd
	 3bdE8VC0ejvPQ+IZ+/2xjTccfZbM93cIJxyLLq3ocOgN5SH2hWyYMh3jcQsQQ6HUnWMac
	 9sIN/mNAg9EKUzEhHyy8oSaX+Wkrxn1zEi85J6BylejWBon065A5BDXYRxx+IwXgRTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797417787;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=wq/SGelfR91tH6yHBx6VuX2uj4AuhXYbZJrehX7cYYg=;
	b=XwxNu4hI9JLcHrBHBirhMfR8h0QlrnLN+pGYx6XkPVO1YYqhcN74txhle/P4le9GIeg5
	 fNwJlMxCMSJ+eH0/UH2yptmT1my5AUdgYN+xbWTTRLYmkj54jTte65HMOy+r8phfJH37g
	 Lmz2syGn5wzIWIQOAMQqzKpawYYLNwfI2Xc2IdO8gr6ri3b4VkHEm3ow+GrETi+8GVJW/
	 Q4Z5UmiK00ZyrWRZIKIncdHLGS+k6+cjsC4Ylo6E+QbHUSpO9PoL8GR8Nyr+wr5TvGYyT
	 wltvilGaJPIKJM/IYuyFFDcVsOzPvhB9u1kG2OVPFhWatboreMqmOhBTtOY9Iraw7zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C47A8606A31F;
	Wed, 16 Dec 2026 10:43:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C47A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "Thawte G5 TLS ECC P-384 SHA384 2022 CA2" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id A26BB393;
	Wed, 16 Dec 2026 11:43:04 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 8D935603E03F; Wed, 16 Dec 2026 11:43:04 +0100 (CET)
Date: Wed, 16 Dec 2026 11:43:04 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>,
	Kuppuswamy Sathyanarayanan <sathyanarayanan.kuppuswamy@linux.intel.com>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/EDR: Don't read integer value of a non-integer _DSM
 result
Message-ID: <ayJrOPdi_mfD7BwK@wunner.de>
References: <20261216041542.1073392-2-rathodpriyank@google.com>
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
In-Reply-To: <20261216041542.1073392-2-rathodpriyank@google.com>

On Wed, Dec 16, 2026 at 04:15:43AM +0000, Priyank Rathod wrote:
> acpi_enable_dpc() logs a firmware bug when the Enable DPC _DSM does not
> return an Integer, but then still reads obj->integer.value.  For other
> object types that reads an unrelated union member and may log a second,
> misleading error.
> 
> Check the value only if the object is an Integer.
> 
> Fixes: ac1c8e35a326 ("PCI/DPC: Add Error Disconnect Recover (EDR) support")
> Signed-off-by: Priyank Rathod <rathodpriyank@google.com>

Reviewed-by: Lukas Wunner <lukas@wunner.de>
