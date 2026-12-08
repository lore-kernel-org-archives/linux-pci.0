Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=144.76.133.104
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796753858;
	b=EbtljZ0AzNZNrnI951xGZ+MDYzJcG2SqyraRuzqYBQJ2aMhNN1dvr+9fww33Y7SuJp+k
	 uOV/QecpLIVHQ0cISEOKdh95VisemdVLRAwOflxJn6qxUfMb+9uHEbJeWcpHVV2ucAXiA
	 ObGvl9XpR9ezbXSI+2+4pT4lMXXOa/s2eaiZTDKAFdEw6Np0p23ZbtX6Zqkd0rhmyi0Wb
	 8HArgFsFjuI/vYLTGQgTGNtzmwl5T4avFV5e3oHxA7z+Ip8aVaqdN/QxRNIfDH5c3+05Q
	 E3BmJvlZPLFJHmXpEoZike+D+uyD2GUoDhfKSrqqAA9byb6rX9/u9YWwn9GjBhRZxrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796753858;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=hHMtC0393ccxXO2Tij/NTAFpINfJ2ZPk1fn/U9cckpg=;
	b=Zg9dATgZncFp3GD89z1ycNRl9NIEmvefjW3WP/s/JeCLNgCd7mdYeDdSNBFrJSyTTHK1
	 Xom/QI24Lw7i3L7MrM5OOuYpwgQJs8pe17IBtdDGDGHukqiXWeQL3WAUF12Qpu8erkt0y
	 edrBXQNbWnrQwrgWkatNkrU0H6hTJesLiD31JVoirmwksxnYy5CTO6nPaOr1GZTcwXq2c
	 X5n92hqnBp3oN/VKiQdWmWP1ggSXW/y7FKX3j+LuiHH7Lcb8gOkBbUGdw7dCCZPU6LaKz
	 ewgzdgMdSUVwr08Kkqaj69s1OMTyCjSz3ji6upPVp6GuRsoBUKukcL5JA77dkXMJ26Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=144.76.133.104
Received: from mailout3.hostsharing.net (mailout3.hostsharing.net [144.76.133.104])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14830606A31D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 18:17:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 14830606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout3.hostsharing.net (Postfix) with ESMTPS id DF948E98;
	Tue, 08 Dec 2026 19:17:28 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id 9888060B481A; Tue,  8 Dec 2026 19:17:28 +0100 (CET)
Date: Tue, 8 Dec 2026 19:17:28 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Riana Tauro <riana.tauro@intel.com>
Cc: linux-pci@vger.kernel.org, helgaas@kernel.org, dave.jiang@intel.com,
	anshuman.gupta@intel.com, aravind.iddamsetty@linux.intel.com,
	mattc@purestorage.com, sathyanarayanan.kuppuswamy@linux.intel.com,
	yurypm@arista.com, terry.bowman@amd.com,
	intel-xe@lists.freedesktop.org, raag.jadav@intel.com,
	badal.nilawar@intel.com, soham.purkait@intel.com
Subject: Re: [PATCH] PCI/AER: Make pcie_aer_is_native() a static inline helper
Message-ID: <axhJuHMLe_0HH_1v@wunner.de>
References: <20261207053236.250114-2-riana.tauro@intel.com>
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
In-Reply-To: <20261207053236.250114-2-riana.tauro@intel.com>

On Mon, Dec 07, 2026 at 11:02:37AM +0530, Riana Tauro wrote:
> Commit 49f776724e64 ("PCI/AER: Export pcie_aer_is_native()") exported
> pcie_aer_is_native() to the "CXL" symbol namespace so that the CXL
> driver could check whether the operating system owns AER.
> 
> After the rework in [1], the helper is a trivial wrapper around the
> native_aer flag of the host bridge. There is now a use case outside of
> CXL: Xe driver needs to check whether the OS owns AER before programming
> the AER registers of a device directly [2].  Requiring such drivers to
> import the CXL symbol namespace for a generic PCI check is not
> appropriate.
> 
> As suggested by Lukas Wunner in [1], move the helper to <linux/aer.h> as a
> static inline bool function so that any driver can use it without a
> namespaced export.

Code change itself looks fine to me, but commit message could be
a little more precise:

It refers to a pending series to explain that the xe driver needs to
modify AER registers, but more relevant than the pending series is
upstream commit 7d8c45885481.  So linking to that pending series seems
confusing.  Also, instead of references in square brackets, just
add a Link: tag at the bottom of the commit message.

How about something like the below?

-- >8 --

Commit 7d8c45885481 ("drm/xe/xe_ras: Initialize Uncorrectable AER
Registers") amended the xe driver to unmask Uncorrectable Internal Errors
in the AER Extended Capability and change their severity.

The driver should only do that if the platform has granted AER control to
the operating system (PCI Firmware r3.3 sec 4.5.1 table 4-6 bit 3).  But
the helper to check for AER control, pcie_aer_is_native(), is confined to
the CXL namespace and thus unusable by the xe driver.

Move the helper to <linux/aer.h> and turn it into a static inline.  This
is more appropriate than changing its namespace because its size has
shrunk to a two-liner with commit d1073f5e3fa3 ("PCI/AER: Move AER
capability check out of pcie_aer_is_native()").

Link: https://lore.kernel.org/r/avs1MPhrZtf7u_uB@wunner.de/
Suggested-by: Lukas Wunner <lukas@wunner.de>
Signed-off-by: Riana Tauro <riana.tauro@intel.com>
