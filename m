Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=83.223.95.204
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728224;
	b=vhCreB31NNWHrfjZak+UR3ApwE1kALg6XVPDjWfmTHs7mChg9F8sUPBTM6Wm5oDVtJRM
	 e/aonkhJi4g57GVw0sSNKEsm5eloZLIa7zo/RThzJwtry4PJ2hQi1qrcAIsRWqKUoeLgm
	 PSddyHg5URESjuqrCEOArdqkkjcy5ru2K76IE03RhP1oWw0HJFMrwnecmc+T30paB6jHZ
	 5ozbIfBimdMQyZ58WosreCAIGEPGpk3pcOHi3R9ZwrAwfhE90Mx6yvMQTs3yqfn9ZglMf
	 AW37fMAMDvvj59h7o8wk4INdABLK8xDLXo9J9q9CIyjqcZQWjw127LT1xNFw584+2qQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728224;
	h=DMARC-Filter:Received:Received:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=qXL5YqU27G7F/riijlECGRvXeYiRnPwPdQoHOUqYBwI=;
	b=uV4UQNHvnsKO1mhd8LyOlFpILRiIhjzSWvTSCWAzT8yyo/nI8pZPP8mmn5v16RVrRLvA
	 BEWEHVz0FBRZjRFAg2v10vysBzkwdhGlrLgj/aga+/9h7kw2uNcyvYjwLuTS6c2pZ6ECT
	 0/69bsO/Oxg1AGJrF5c/VP3he8sI4OtfmjZK+2YhoNO5YNorca1WqCn4cTfKX4VJ2Ev/t
	 93I1UXji3aV02o0Lpwt7xTdYi18hibbMyjrK9I+ZKpqXZXTCfAuXviM59g3ldOe+0fvtd
	 ckgwe1wP2JCJJckZ0tF8PB19KyowWsIlvmO4sUgXuoGlw/9Ii0g2vfi2RfpinqqBESg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=wunner.de;
	spf=pass smtp.mailfrom=wunner.de;
	arc=none smtp.remote-ip=83.223.95.204
Received: from mailout1.hostsharing.net (mailout1.hostsharing.net [83.223.95.204])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 971DA606A32D
	for <linux-pci@vger.kernel.org>; Tue,  8 Dec 2026 11:10:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 971DA606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=wunner.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wunner.de
Received: from h08.hostsharing.net (h08.hostsharing.net [IPv6:2a01:37:1000::53df:5f1c:0])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange x25519 server-signature ECDSA (secp384r1) server-digest SHA384
	 client-signature ECDSA (secp384r1) client-digest SHA384)
	(Client CN "*.hostsharing.net", Issuer "GlobalSign GCC R6 AlphaSSL CA 2025" (verified OK))
	by mailout1.hostsharing.net (Postfix) with ESMTPS id DDC67259E;
	Tue, 08 Dec 2026 12:10:21 +0100 (CET)
Received: by h08.hostsharing.net (Postfix, from userid 100393)
	id D84D36029BF1; Tue,  8 Dec 2026 12:10:21 +0100 (CET)
Date: Tue, 8 Dec 2026 12:10:21 +0100
From: Lukas Wunner <lukas@wunner.de>
To: Aristeu Rozanski <aris@redhat.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	"Maciej W. Rozycki" <macro@orcam.me.uk>,
	Michal Tesar <mtesar@redhat.com>
Subject: Re: [PATCH] pcie: increase link retraining timeout
Message-ID: <axflnSEttA6qDJRm@wunner.de>
References: <69d2946e-3821-4729-98fa-28cca3012763@work>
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
In-Reply-To: <69d2946e-3821-4729-98fa-28cca3012763@work>

On Mon, Dec 07, 2026 at 02:56:25PM -0500, Aristeu Rozanski wrote:
> When DLLLA polling was added to pcie_retrain_link() in 680e9c47a2293,
> the algorithm was similar but not exactly the same: in the
> pcie_wait_for_link_delay(), the loop would run exactly a hundred times
> with a 10ms delay. That effectively took longer than 1000ms because it
> didn't account for everything else in the loop. The pcie_retrain_link()
> on the other hand uses time_after() to determine when to stop, which
> will take in account everything, along with faster polling (less chance
> to get a ~10ms round up).
> 
> This slight reduction of time retraining the link affects Broadcom
> BCM57414 (OCP 3.0) cards after hotplug. On our tests, it uses ~1150ms
> average total to initialize, which isn't enough anymore with exact
> 1000ms.
[...]
> +++ b/drivers/pci/pci.h	2026-12-07 13:49:08.407101011 -0500
> @@ -20,7 +20,7 @@ /* Number of possible devfns: 0.0 to 1f.
>  
>  #define PCI_VSEC_ID_INTEL_TBT	0x1234	/* Thunderbolt */
>  
> -#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1000
> +#define PCIE_LINK_RETRAIN_TIMEOUT_MS	1200

I think this macro is supposed to reflect what the spec prescribes in
PCIe r7.1 sec 6.6.1:

   "Following exit from a Conventional Reset of a device, within 1.0 s
    the device must be able to receive a Configuration Request and
    return a Successful Completion if the Request is valid. This period
    is independent of how quickly Link training completes."

After your change, it's no longer obvious that the macro refers to
a spec-defined value.

There is a pending series to allow incompliant products which require
more time for link training, perhaps you can piggyback on that?

https://lore.kernel.org/r/20261202-b4-pci-link-up-timeout-v1-0-04fba0824d63@amd.com/

Thanks,

Lukas
