Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511793;
	b=M3USgVPlRfie0xlVOrhpD5mIWECMrOvq0Sayp/efoltw0DmL7d4rvxtkDZFEb2hh1RAf
	 rHFc6BrXQ9tOjz+Bun3Et8rT3NBqtZ1w1DSCsjAwFjHgWyksh7z+RM1b/Y+I4Asa+JSJY
	 N9Bs6SaYjZTm7zsfRB7CrCFu78/xPRy2yYwrdWAkvQ6DoXKAYEOT/fqFaJqu5nhNEaXNR
	 i8JnvVrD4OxQ+045zAmaJ+W2AyArwANwxjM3aTqDweb25+3MD+0ttXdfxzbwyH79A5LU9
	 sv3CMwj5Zgm5QwC1H2K94gjOww9VbXLbolPVseu3ZyjeIjx2C02dwsjwLpr4awgEXIQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511793;
	h=Received:DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:
	 References:MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=Z7d23dWyCYU/QEGVe572ZvMlS0D0/qc2zZWCRsQDIhs=;
	b=nGLUnBdq/AtIprPjKIj/nVQ0chvblA+G5v9MqKXKnOzNFPw4s5Yjg+JxxDPKR2/Nx2Ci
	 1UdggJjqFe2qMpTB4KgW6VnJoqst5ITSUir5r97+0gVrpSOHUraK4EY5ocE3Mpuh4KM+0
	 9DA3zXIHEla1+HfYN7ZPTKMLZgIG4W62PfgV5pD8lQiT2+1w2F8Gz4+Hf8XOfhs6xhFm5
	 l1Qri6Y0Iz3dshfSzRcBrKqJoeF7N9t/HelZgWFVjQ4R2QZ2KC26goSMph10e+9UJP3fs
	 /BbSRhfX4hANtE+gYxUEj/ESn1+q5OBEKEgepjc126RcBg8Scb1fGuCFTFIs87wsGAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHe1TcH;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9549606A329;
	Thu, 17 Dec 2026 12:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VoHe1TcH
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DA6481F01564;
	Thu, 17 Dec 2026 12:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797511793;
	bh=Z7d23dWyCYU/QEGVe572ZvMlS0D0/qc2zZWCRsQDIhs=;
	h=Date:From:To:Cc:Subject:References:In-Reply-To;
	b=VoHe1TcHU3gWrAIuqutRJ+SjWd/TlEaI33RSR3AFE5O2vMP0GLkYEc+2YwTPzpUrZ
	 lllNnkSzL+2Y/wM8sElcC7nOBMkQcf3IhyiP8Dzk7fMpr4c5RrDHGbvVYFjqEX1gnY
	 tHzY5MhiubUYcqUmPHt/6qb5s23wBmVqi2NZvyAFX7C8/P973S0zPznR+MQzJ6UL+A
	 JVITgi2h9DNPrZHwt3nve2gyzN4liId9qEjPR6Bqlxj4KMo+JGVFL4/JEy+QRhBEHg
	 6fpLkVSaW7j2FVqLsfsLWYw+EIFRMX1NvZaemKhJlQkZ51fjyhQfjiZ+EpD2PmjfgT
	 ZVz8K4zawv2Dw==
Date: Thu, 17 Dec 2026 14:49:49 +0200
From: Leon Romanovsky <leon@kernel.org>
To: Emily Deng <Emily.Deng@amd.com>
Cc: linux-pci@vger.kernel.org, Bjorn Helgaas <bhelgaas@google.com>,
	Alex Deucher <alexander.deucher@amd.com>,
	Christian =?iso-8859-1?Q?K=F6nig?= <christian.koenig@amd.com>,
	HaiJun Chang <hachang@amd.com>, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI/IOV: export pci_vf_drivers_autoprobe()
Message-ID: <20261217124949.GV32164@unreal>
References: <20261211085901.1051266-1-Emily.Deng@amd.com>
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
In-Reply-To: <20261211085901.1051266-1-Emily.Deng@amd.com>

On Fri, Dec 11, 2026 at 04:59:01PM +0800, Emily Deng wrote:
> Modular PF drivers that call pci_enable_sriov() need to clear the
> per-PF VF drivers_autoprobe flag first so newly created VFs are not
> bound by the host driver. 

This is a strange claim. Users control drivers_autoprobe through sysfs, so it is
certainly not the driver's business to override their decision.

We already discussed something similar here,
https://lore.kernel.org/linux-pci/20260513184749.GI15586@unreal/

Thanks
