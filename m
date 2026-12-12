Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=115.124.30.132
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797035719;
	b=INiwRt652ezUE9IJ81bXXatbjIBtoNTxHQ8zEm/6g0lJv1c5XqFNdSIPBiig77WCfWTr
	 gVwRlBOsnoBfy7BID31kev2zpSEi5jTWLJ3D0tCFXjeRePRLJ+PiXEhxurnk+fVcjvfCe
	 oP7reaomyyz7hapcw8Lciq7wYn/XD2XcRDi8fTyU8I1oTAdwVJY1sq9LdG7rysDkbrqaH
	 1RhB6mBlh9DZUoi0/jSLJqS7rwdA4elnlkBEPaMWwXl/7lSdCn+6epnGwmHYDK6t88rca
	 SjIlGc+r/H9tExN4Nz8QQLfeL2aRbfe1e/Qc6p043RZSLPtPT0BLrTmVypLse9H0I7A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797035719;
	h=DMARC-Filter:DKIM-Signature:X-Alimail-AntiSpam:Received:Date:From:To:
	 Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=6ewDkn36+9gX19eXt/9UURrsZ4ACL+92TiINIyZlhec=;
	b=D0fcuzTCZB4IMToFvqMkwu+Ab3R6shWCxuZ+JvBjXaJK8kMmsOIDkgBmtEBPW6J+lYYX
	 dQKmuAoLuNb9xsbhn05Tjb4jEegzgubpYRIbbajz5a9bw1BAftZGOzJbtMNaNQOR3BP7Z
	 AK1JjiAkBrbu20hd2GKo/C1rrZb6HMn5JVGxMIfKpgQo5e7S/9WlTjhz0MtOdZIMrBpOP
	 hp9nxaHXPTmdEF7wkTJjjjFlFsIB70bcOD4Wnq/4oKQ//uNruZRCEwJ0vosYm5i57rHtt
	 SoDAP2YSdc6yj9lQyrm57MJKwIbvxDJVG0VhrnvX3dPiI7PrJI5YFeTVFIGFC3rlyDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.alibaba.com;
	spf=pass smtp.mailfrom=linux.alibaba.com;
	dkim=pass header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d6nKhA4H;
	arc=none smtp.remote-ip=115.124.30.132
Received: from out30-132.freemail.mail.aliyun.com (out30-132.freemail.mail.aliyun.com [115.124.30.132])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8D9A606A31A;
	Sat, 12 Dec 2026 00:35:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8D9A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.alibaba.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.alibaba.com header.i=@linux.alibaba.com header.a=rsa-sha256 header.s=default header.b=d6nKhA4H
DKIM-Signature:v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=linux.alibaba.com; s=default;
	t=1797035715; h=Date:From:To:Subject:Message-ID:MIME-Version:Content-Type;
	bh=6ewDkn36+9gX19eXt/9UURrsZ4ACL+92TiINIyZlhec=;
	b=d6nKhA4Hp7r05Am1utiSxJjvR/KmH9RB8+odjhhP/1KZ2mjUJ+hPYnE8/2hNfF+dMfOCElQCadhqJFaucqDYXHajFZy70qbSVaVOfZpXIhUIFWvm6swNABCr9izIGNYey45EWlXGg0BzWXcNflH8mpVu7MzZCfmJbr6+6qhRREE=
X-Alimail-AntiSpam:AC=PASS;BC=-1|-1;BR=01201311R861e4;CH=green;DM=||false|;DS=||;FP=0|-1|-1|-1|0|-1|-1|-1;HT=maildocker-contentspam033071064103;MF=feng.tang@linux.alibaba.com;NM=1;PH=DS;RN=6;SR=0;TI=SMTPD_---0XH-jwY-_1797035714;
Received: from localhost(mailfrom:feng.tang@linux.alibaba.com fp:SMTPD_---0XH-jwY-_1797035714 cluster:ay36)
          by smtp.aliyun-inc.com;
          Sat, 12 Dec 2026 08:35:15 +0800
Date: Sat, 12 Dec 2026 08:35:14 +0800
From: Feng Tang <feng.tang@linux.alibaba.com>
To: Priyank Rathod <rathodpriyank@google.com>
Cc: Bjorn Helgaas <bhelgaas@google.com>, Niklas Cassel <cassel@kernel.org>,
	linux-pci@vger.kernel.org, linux-kernel@vger.kernel.org
Subject: Re: [PATCH] PCI: Skip MPS/MRRS bus walk for PCIE_BUS_TUNE_OFF mode
Message-ID: <axyWwjkl2LKOZTFS@U-2FWC9VHC-2323.local>
References: <20261210053419.85778-1-feng.tang@linux.alibaba.com>
 <20261211224352.638659-1-rathodpriyank@google.com>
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
In-Reply-To: <20261211224352.638659-1-rathodpriyank@google.com>

On Fri, Dec 11, 2026 at 10:43:52PM +0000, Priyank Rathod wrote:
> On Thu, 10 Dec 2026 13:34:19 +0800, Feng Tang wrote:
> > When pcie_bus_config is PCIE_BUS_TUNE_OFF, pcie_bus_configure_settings()
> > still walks the bus and calls pcie_bus_configure_set() on every device,
> > but each callback immediately returns 0 without configuring anything.
> >
> > As TUNE_OFF doesn't touch MPS at all, and pcie_bus_configure_set() is
> > only called by pcie_bus_configure_settings(),  make it bail out early
> > in pcie_bus_configure_settings(), skipping the unnecessary bus walk.
> >
> > As commit 07558df913a0 ("PCI:  Configure Root Port MPS after scanning its
> > hierarchy") handles DEFAULT mode inside pcie_bus_configure_settings()
> > already, so remove  the check for it too.
> 
> Hi Feng,
> 
> Skipping the walk for PCIE_BUS_TUNE_OFF looks like a clean improvement.
> I checked pci/enumeration (and compile-tested drivers/pci/probe.c with
> W=1 C=2) to confirm pcie_bus_configure_set() has no other callers and
> pcie_bus_config isn't changed after early_param().
> 
> Just a small commit-log cleanup: checkpatch.pl --strict flags an error
> on the extra space inside ("PCI:  Configure..."), and there are a couple
> of extra spaces in the paragraph above ("make", "the").  Also, since
> Bjorn moved the mps branch to pci/enumeration, that commit is now
> 0fda29334ade ("PCI: Configure Root Port MPS after scanning its hierarchy").

Good catch! Will change.

> With the commit description tidied up, feel free to add:
> 
> Reviewed-by: Priyank Rathod <rathodpriyank@google.com>
 
Thank you for the review and detailed explaination!

- Feng
